import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../../models/ocr_profile.dart';
import '../../models/ocr_reading.dart';
import '../measurement_input.dart';
import 'gray_image.dart';
import 'ocr_engine.dart';
import 'ocr_parser.dart';
import 'ocr_stability.dart';
import 'ocr_units.dart';

/// Van-e ezen a platformon kamerás leolvasás.
bool get isOcrSupported => Platform.isAndroid || Platform.isIOS;

/// A leolvasás állapota a felületen.
enum OcrStatus {
  starting,
  searching,

  /// Jó leolvasás, de még nincs elég egyező egymás után.
  confirming,
  stable,
  uncertain,
  unknownUnit,
  invalid,
  paused,
  cameraError,
  engineError,
}

/// Egy profil szerinti folyamatos kamerás leolvasás.
///
/// A mérés felé ugyanazt a [MeasurementInputSession] felületet adja, mint a
/// Modbus-kapcsolat, a képernyőknek pedig a kameraképet és az állapotot. Csak
/// stabil, elfogadott érték jut tovább.
class OcrCameraSession extends ChangeNotifier
    with WidgetsBindingObserver
    implements MeasurementInputSession {
  /// [holdOnStable]: az első stabil értéknél megáll, és azt tartja, amíg a
  /// [resumeReading] újra nem indítja (egyszeri leolvasáshoz).
  OcrCameraSession(this._profile, this._loc, {this.holdOnStable = false})
      : _filter = OcrStabilityFilter(_profile.stableFrames),
        _changes = OcrChangeDetector(
          threshold: _profile.changeThreshold,
          isPercent: _profile.changeIsPercent,
        ) {
    _configure();
    WidgetsBinding.instance.addObserver(this);
    _openSessions++;
    // Az álló rögzítés miatt a kijelölt terület és a kép mindig egyezik.
    unawaited(SystemChrome.setPreferredOrientations(
        const [DeviceOrientation.portraitUp]));
  }

  final bool holdOnStable;
  bool _held = false;

  static int _openSessions = 0;

  /// Egyszerre egy munkamenet használhatja a kamerát.
  static OcrCameraSession? _active;

  final AppLocalizations _loc;
  OcrProfile _profile;
  final OcrStabilityFilter _filter;
  final OcrChangeDetector _changes;
  final OcrUnitMemory _unitMemory = OcrUnitMemory();
  late OcrUnitMatcher _matcher;
  late List<OcrEngine> _engines;
  static const OcrEngine _unitEngine = PlatformTextEngine();

  CameraController? _controller;
  int _turns = 0;
  Future<void>? _syncing;
  bool _foreground = true;
  bool _closed = false;

  /// Megtagadott kameraengedély: magától nem kéri újra.
  bool _denied = false;
  bool _paused = false;
  bool _busy = false;
  bool _torch = false;
  int _generation = 0;
  DateTime _lastStart = DateTime.fromMillisecondsSinceEpoch(0);

  OcrStatus _status = OcrStatus.starting;
  OcrCandidate? _candidate;
  OcrNumber? _reference;
  OcrReading? _valid;
  double? _validValue;
  GrayImage? _seenValue;
  GrayImage? _seenUnit;

  final _forwarded = StreamController<MeasurementReadResult>.broadcast();

  OcrProfile get profile => _profile;
  CameraController? get controller => _controller;
  OcrStatus get status => _status;

  /// A legutóbbi felismerési kör, akkor is, ha bizonytalan.
  OcrCandidate? get candidate => _candidate;

  /// Az utolsó elfogadott leolvasás.
  OcrReading? get validReading => _valid;

  /// A felismerő által látott, előfeldolgozott kivágások.
  GrayImage? get seenValue => _seenValue;
  GrayImage? get seenUnit => _seenUnit;
  bool get torchOn => _torch;

  /// Ennyi eredménytelen próbálkozás után érdemes másik felismerőt ajánlani.
  static const _struggleAfter = Duration(seconds: 5);
  DateTime? _tryingSince;
  bool _struggling = false;

  /// Egy ideje nem jön össze érték, és a másik felismerő segíthet.
  bool get isStruggling => _struggling;

  void _noteFailure(OcrCandidate c) {
    final since = _tryingSince ??= c.at;
    // Ezeknél a szám megvan, a felismerő cseréje nem segít.
    final helps = switch (c.issue) {
      OcrIssue.unitMissing ||
      OcrIssue.unitUnknown ||
      OcrIssue.unitConflict ||
      OcrIssue.unitDiffers ||
      OcrIssue.unitUnsupported ||
      OcrIssue.outOfRange ||
      OcrIssue.overRange =>
        false,
      _ => true,
    };
    if (helps && c.at.difference(since) >= _struggleAfter) _struggling = true;
  }

  /// Megvan az érték, a felismerés áll; a kamera szabadon mozgatható.
  bool get isHeld => _held;

  // A feliratok ritkított állapota: az új értékek közti pillanatnyi
  // bizonytalanság ne villogjon. A mérés mindig a valódi állapotot használja.
  static const _shownFor = Duration(seconds: 1);
  OcrStatus _shownStatus = OcrStatus.starting;
  OcrCandidate? _shownCandidate;
  DateTime _shownAt = DateTime.fromMillisecondsSinceEpoch(0);

  OcrStatus get shownStatus => _shownStatus;
  OcrCandidate? get shownCandidate => _shownCandidate;

  void _refreshShown() {
    final now = DateTime.now();
    final passing = switch (_status) {
      OcrStatus.searching ||
      OcrStatus.confirming ||
      OcrStatus.uncertain ||
      OcrStatus.unknownUnit ||
      OcrStatus.invalid =>
        true,
      _ => false,
    };
    if (passing && now.difference(_shownAt) < _shownFor) return;
    _shownStatus = _status;
    _shownCandidate = _candidate;
    _shownAt = now;
  }

  /// Új leolvasás indítása a tartott érték elengedésével.
  void resumeReading() {
    if (!_held) return;
    _restart();
    // Itt azonnal látszódjon, hogy a régi érték már nem él.
    _shownAt = DateTime.fromMillisecondsSinceEpoch(0);
    _notify();
  }

  /// Azonnal továbbadandó leolvasások: jelentős változás vagy kézi érték.
  Stream<MeasurementReadResult> get changes => _forwarded.stream;

  @override
  bool get isPaused => _paused;

  // ------------------------------------------------------------- beállítás

  void _configure() {
    _matcher = OcrUnitMatcher(
        _profile.type, _profile.quantity, _profile.unitAliases);
    _engines = ocrEnginesFor(_profile);
    _filter.frames = _profile.stableFrames;
    _changes
      ..threshold = _profile.changeThreshold
      ..isPercent = _profile.changeIsPercent;
  }

  /// Az előző felismerő, ha ennél a profilnál menet közben váltottak.
  OcrMethod? get switchedFrom => _switchedFrom;
  OcrMethod? _switchedFrom;

  /// Ugyanezek a beállítások más néven elmentve: a megtalált érték marad.
  void adoptSaved(OcrProfile value) {
    _profile = value;
    _notify();
  }

  /// Módosított profil menet közben: a leolvasás elölről indul.
  void updateProfile(OcrProfile value) {
    if (value.id != _profile.id) {
      _switchedFrom = null;
    } else if (value.method != _profile.method) {
      _switchedFrom = _profile.method;
    }
    _profile = value;
    _configure();
    _restart();
    _notify();
  }

  void _restart() {
    _generation++;
    _held = false;
    _tryingSince = null;
    _struggling = false;
    _filter.reset();
    _changes.reset();
    _unitMemory.clear();
    _reference = null;
    _valid = null;
    _validValue = null;
    _candidate = null;
    if (_status != OcrStatus.cameraError) _status = OcrStatus.searching;
  }

  // ---------------------------------------------------------------- kamera

  /// Elindítja a kamerát. Hiba esetén [OcrStatus.cameraError] az állapot, és
  /// a visszatérés hamis.
  Future<bool> start() async {
    await _sync();
    return _controller != null;
  }

  Future<void> retryCamera() async {
    if (_closed) return;
    _denied = false;
    _status = OcrStatus.starting;
    _notify();
    await _sync();
  }

  /// A kamera tényleges állapotát a kívánthoz igazítja. Egyszerre egy fut; a
  /// közben érkező életciklus-váltást a ciklus végén újra megnézi.
  Future<void> _sync() =>
      _syncing ??= _syncLoop().whenComplete(() => _syncing = null);

  Future<void> _syncLoop() async {
    while (true) {
      final want = _foreground && !_closed && !_denied;
      if (want == (_controller != null)) return;
      if (!want) {
        await _stopCamera();
        continue;
      }
      try {
        await _startCamera();
      } catch (e) {
        debugPrint('OCR kamera: $e');
        _denied = e is CameraException && e.code.startsWith('CameraAccess');
        _status = OcrStatus.cameraError;
        _notify();
        // Engedélykérés közben az app rövid időre háttérbe kerülhet.
        if (_foreground || _closed) return;
      }
    }
  }

  Future<void> _startCamera() async {
    // Az előző képernyő kamerája a lapváltás végéig nyitva lehet.
    final other = _active;
    if (other != null && !identical(other, this)) await other.close();
    _active = this;
    final cameras = await availableCameras();
    if (cameras.isEmpty) throw StateError('no camera');
    final camera = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );
    final controller = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );
    try {
      await controller.initialize();
      await controller.lockCaptureOrientation(DeviceOrientation.portraitUp);
      // Androidon a képkocka a szenzor állásában jön, iOS-en már felállítva.
      _turns = Platform.isAndroid ? (camera.sensorOrientation ~/ 90) % 4 : 0;
      await controller.startImageStream(_onFrame);
    } catch (_) {
      await controller.dispose();
      rethrow;
    }
    _controller = controller;
    controller.addListener(_onControllerChanged);
    _torch = false;
    _status = _held
        ? OcrStatus.stable
        : _paused
            ? OcrStatus.paused
            : OcrStatus.searching;
    _notify();
  }

  Future<void> _stopCamera() async {
    final controller = _controller;
    _controller = null;
    _torch = false;
    _generation++;
    if (!_held) {
      _valid = null;
      _validValue = null;
    }
    if (controller == null) return;
    controller.removeListener(_onControllerChanged);
    // Előbb a felület engedi el a képet, csak utána szűnik meg.
    if (!_closed && !_held) _status = OcrStatus.starting;
    _notify();
    try {
      if (controller.value.isStreamingImages) {
        await controller.stopImageStream();
      }
    } catch (_) {}
    try {
      await controller.dispose();
    } catch (_) {}
  }

  void _onControllerChanged() {
    final c = _controller;
    if (c == null || !c.value.hasError) return;
    debugPrint('OCR kamera: ${c.value.errorDescription}');
    _valid = null;
    _validValue = null;
    _status = OcrStatus.cameraError;
    _notify();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    unawaited(_sync());
  }

  Future<void> toggleTorch() async {
    final c = _controller;
    if (c == null) return;
    try {
      await c.setFlashMode(_torch ? FlashMode.off : FlashMode.torch);
      _torch = !_torch;
      _notify();
    } catch (_) {
      // Nincs lámpa a készüléken.
    }
  }

  /// Élesség és fényerő a megadott (0..1) pontra.
  Future<void> focusAt(Offset point) async {
    final c = _controller;
    if (c == null) return;
    try {
      await c.setFocusPoint(point);
      await c.setExposurePoint(point);
    } catch (_) {}
  }

  // ------------------------------------------------------------ felismerés

  void setPaused(bool value) {
    if (_paused == value) return;
    _paused = value;
    _restart();
    if (_status != OcrStatus.cameraError) {
      _status = value ? OcrStatus.paused : OcrStatus.searching;
    }
    _notify();
  }

  void _onFrame(CameraImage image) {
    if (_closed || _paused || _held || _busy || !_foreground) return;
    final now = DateTime.now();
    if (now.difference(_lastStart) < _profile.interval) return;
    if (image.planes.isEmpty) return;
    _lastStart = now;
    _busy = true;
    unawaited(_process(image, now));
  }

  Future<void> _process(CameraImage image, DateTime now) async {
    final generation = _generation;
    try {
      final p = _profile;
      // A képkocka puffere csak itt, szinkron módon biztosan érvényes.
      final value = _crop(image, p.valueRoi, p.rotation);
      final unit = p.unitMode == OcrUnitMode.separate
          ? _crop(image, p.unitRoi, p.rotation)
          : null;
      final prepared = await compute(
        _prepare,
        _PrepareJob(value, unit, p.brightness, p.contrast, p.denoise),
      );
      final engines = _engines;
      final texts = await Future.wait([
        for (final e in engines)
          e is SevenSegmentEngine
              ? compute(_runSevenSegment, (e, prepared.value))
              : e.recognize(prepared.value),
      ]);
      final unitImage = prepared.unit;
      final unitText = unitImage == null
          ? await _visibleLetters(p, prepared.value)
          : await _unitEngine.recognize(unitImage);
      if (_closed || _paused || generation != _generation) return;
      _seenValue = prepared.value;
      _seenUnit = unitImage;
      _accept(interpretOcr(
        profile: p,
        values: texts,
        unitText: unitText,
        matcher: _matcher,
        memory: _unitMemory,
        previous: _reference,
        now: now,
      ));
    } catch (e) {
      if (_closed || _paused || generation != _generation) return;
      debugPrint('OCR: $e');
      _filter.reset();
      _status = OcrStatus.engineError;
      _notify();
    } finally {
      _busy = false;
    }
  }

  /// A hétszegmenses felismerő betűt nem olvas, ezért csak szám módban az
  /// általános nézi meg, nem látszik-e a beállítottól eltérő egység.
  Future<OcrTextResult> _visibleLetters(OcrProfile p, GrayImage image) async {
    if (p.method != OcrMethod.sevenSegment || !p.unitMode.isNumberOnly) {
      return OcrTextResult.empty;
    }
    try {
      return await _unitEngine.recognize(image);
    } catch (e) {
      // Kiegészítő ellenőrzés: a szám nélküle is leolvasható.
      debugPrint('OCR egység: $e');
      return OcrTextResult.empty;
    }
  }

  GrayImage _crop(CameraImage image, OcrRoi roi, int rotation) {
    final plane = image.planes.first;
    final bgra = image.format.group == ImageFormatGroup.bgra8888;
    var turns = _turns;
    // Ha az iOS mégis fekvő képet adna, azt is felállítja.
    if (!Platform.isAndroid && image.width > image.height) turns = 1;
    return cropLuma(
      bytes: plane.bytes,
      bytesPerRow: plane.bytesPerRow,
      bytesPerPixel: bgra ? 4 : 1,
      width: image.width,
      height: image.height,
      turns: turns,
      roi: roi,
    ).rotated(rotation);
  }

  void _accept(OcrCandidate c) {
    _candidate = c;
    if (!_filter.add(c)) {
      _noteFailure(c);
      _status = switch (c.issue) {
        OcrIssue.none => OcrStatus.confirming,
        OcrIssue.noText => OcrStatus.searching,
        OcrIssue.unitMissing ||
        OcrIssue.unitUnknown ||
        OcrIssue.unitUnsupported ||
        OcrIssue.unitConflict ||
        OcrIssue.unitDiffers =>
          OcrStatus.unknownUnit,
        OcrIssue.noNumber ||
        OcrIssue.incomplete ||
        OcrIssue.overRange =>
          OcrStatus.invalid,
        _ => OcrStatus.uncertain,
      };
      _notify();
      return;
    }
    final reading = c.toReading();
    final value = _inProfileUnit(reading.value, reading.unit);
    if (value == null) return;
    _reference = c.number;
    _valid = reading;
    _validValue = value;
    _status = OcrStatus.stable;
    _tryingSince = null;
    _struggling = false;
    if (holdOnStable) {
      _held = true;
      unawaited(HapticFeedback.mediumImpact());
    }
    if (_changes.shouldForward(value)) {
      _forwarded.add(MeasurementReadResult.ok(value, ocr: reading));
    }
    _notify();
  }

  double? _inProfileUnit(double value, String unit) => convertOcrValue(
      _profile.type, _profile.quantity, unit, _profile.unit, value);

  /// Kézzel javított vagy megerősített érték. Az eredeti OCR-adat megmarad
  /// mellette. Null, ha az egység nem váltható át a profil egységére.
  MeasurementReadResult? correct(
      double value, String unit, OcrCandidate? original) {
    final converted = _inProfileUnit(value, unit);
    if (converted == null) return null;
    final reading = OcrReading(
      at: DateTime.now(),
      rawText: original?.rawText ?? '',
      recognizedText: original?.number.text,
      recognizedValue: original?.number.value,
      unitText: original?.unitText,
      value: value,
      unit: unit,
      unitSource: OcrUnitSource.manual,
      confidence: original?.confidence,
      method: original?.method ?? '',
      corrected: true,
    );
    // Ha a felismert szám volt a jó, a következő leolvasás ehhez viszonyít.
    final number = original?.number;
    _reference = number != null && number.value == value ? number : null;
    _changes.noteForwarded(converted);
    return MeasurementReadResult.ok(converted, ocr: reading);
  }

  /// Kézi érték továbbítása a futó mérésnek.
  bool submit(double value, String unit, OcrCandidate? original) {
    final result = correct(value, unit, original);
    if (result == null || _closed) return false;
    _forwarded.add(result);
    return true;
  }

  /// Az elfogadott érték legfeljebb ennyi ideig számít aktuálisnak.
  Duration get _maxAge {
    final ms = _profile.interval.inMilliseconds * _profile.stableFrames * 3;
    return Duration(milliseconds: ms < 3000 ? 3000 : ms);
  }

  /// A legutóbbi elfogadott érték, ha még friss. Régi értéket nem ad vissza.
  @override
  Future<MeasurementReadResult> read({bool withGps = true}) async {
    if (_status == OcrStatus.cameraError) {
      return MeasurementReadResult.error(_loc.cameraUnavailableError);
    }
    final reading = _valid;
    final value = _validValue;
    if (reading == null ||
        value == null ||
        (!_held && DateTime.now().difference(reading.at) > _maxAge)) {
      return MeasurementReadResult.error(_loc.ocrNoValidReading);
    }
    return MeasurementReadResult.ok(value, ocr: reading);
  }

  // ----------------------------------------------------------------- lezárás

  void _notify() {
    if (_closed) return;
    _refreshShown();
    notifyListeners();
  }

  @override
  Future<void> close() => _closing ??= _close();

  Future<void>? _closing;

  Future<void> _close() async {
    _closed = true;
    WidgetsBinding.instance.removeObserver(this);
    if (--_openSessions == 0) {
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
    unawaited(_forwarded.close());
    // Ha épp indul a kamera, megvárja és utána állítja le.
    await _sync();
    if (identical(_active, this)) _active = null;
    super.dispose();
  }

  /// A [close] szabadít fel mindent; a `dispose` ugyanazt teszi.
  @override
  // ignore: must_call_super
  void dispose() {
    unawaited(close());
  }
}

class _PrepareJob {
  const _PrepareJob(
      this.value, this.unit, this.brightness, this.contrast, this.denoise);

  final GrayImage value;
  final GrayImage? unit;
  final double brightness;
  final double contrast;
  final bool denoise;
}

class _Prepared {
  const _Prepared(this.value, this.unit);

  final GrayImage value;
  final GrayImage? unit;
}

_Prepared _prepare(_PrepareJob job) {
  GrayImage run(GrayImage image) => enhanceImage(
        image,
        brightness: job.brightness,
        contrast: job.contrast,
        denoise: job.denoise,
      );
  final unit = job.unit;
  return _Prepared(run(job.value), unit == null ? null : run(unit));
}

Future<OcrTextResult> _runSevenSegment((SevenSegmentEngine, GrayImage) job) =>
    job.$1.recognize(job.$2);
