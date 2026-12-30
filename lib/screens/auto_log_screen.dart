import 'dart:async';
import 'dart:math' as math;
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show Clipboard, ClipboardData, HapticFeedback, SystemChrome, SystemUiMode;
import 'package:geolocator/geolocator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';
import '../l10n/modbus_quantity_labels.dart';
import '../l10n/ocr_labels.dart';
import '../models/concentration_unit.dart';
import '../models/decimal_separator.dart';
import '../models/distance_unit.dart';
import '../models/gas_reading.dart';
import '../models/hardware_button.dart';
import '../models/auto_log_position.dart';
import '../models/instrument.dart';
import '../models/measurement_point.dart';
import '../models/measurement_type.dart';
import '../models/meteorology.dart';
import '../models/modbus_reading.dart';
import '../models/ocr_profile.dart';
import '../models/ocr_reading.dart';
import '../services/dose_integrator.dart';
import '../services/dose_unit_controller.dart';
import '../services/dose_unit_converter.dart';
import '../services/hardware_buttons.dart';
import '../services/measurement_input.dart';
import '../services/modbus_reader_service.dart';
import '../services/ocr/ocr_camera_session.dart';
import '../services/ocr/ocr_generic_profile.dart';
import '../services/network_hold.dart';
import '../services/number_input.dart';
import '../services/display/measurement_display_service.dart';
import '../services/settings_service.dart';
import '../services/value_averager.dart';
import '../widgets/dose_widgets.dart';
import '../widgets/quantity_field.dart';
import '../widgets/instrument_display.dart';
import '../widgets/ocr_camera_panel.dart';
import '../widgets/time_series_chart.dart';
import '../services/auto_log_chart_controller.dart';
import '../services/background_mode.dart';
import 'instrument_list_screen.dart';
import 'external_display_screen.dart';
import 'map_point_picker_screen.dart';
import 'ocr_aim_screen.dart';
import 'ocr_profile_edit_screen.dart';
import 'ocr_profile_list_screen.dart';
import 'package:intl/intl.dart';
import '../widgets/bottom_action_bar.dart';

enum _TriggerMode { time, distance }

/// Átlagolt mentésnél mikor zárul egy átlag: fix idő után, vagy ha a
/// bizonytalanság elérte a célt (legfeljebb a megadott ideig mér).
enum _AvgEnd { fixedTime, precision }

/// Mérési érték nagy kijelzőre: a műszer-kijelzőhöz hasonló, kevés tizedessel,
/// a helyi tizedesjellel.
String _formatReading(BuildContext context, double v) {
  final locale = Localizations.localeOf(context).toString();
  final a = v.abs();
  if (a == 0) return '0';
  if (a >= 1e5 || a < 1e-3) {
    return NumberFormat('0.00E0', locale).format(v);
  }
  final pattern = a >= 100 ? '#,##0' : a >= 10 ? '0.0' : a >= 1 ? '0.00' : '0.0000';
  return NumberFormat(pattern, locale).format(v);
}

/// Egy kiválasztható csatorna: melyik műszer, melyik regiszter. Kamerás
/// leolvasásnál az [ocr] profil írja le a kijelzőt.
class _Source {
  _Source(this.instrument, this.channel, {this.ocr});

  final Instrument instrument;
  final ModbusChannel channel;
  OcrProfile? ocr;
  bool selected = false;
}

/// Egy csatorna, amelyhez futás közben nyitott kapcsolat tartozik.
/// Egy műszer pozíció-beállítása az automatikus méréshez.
class _InstrumentPosition {
  const _InstrumentPosition(this.source, {this.latitude, this.longitude});

  final AutoLogPositionSource source;
  final double? latitude;
  final double? longitude;

  bool get hasFixed => latitude != null && longitude != null;
}

/// Egy pont helyzete.
class _Fix {
  const _Fix(this.latitude, this.longitude, this.accuracy);

  final double latitude;
  final double longitude;
  final double? accuracy;
}

/// Az eseménylista egy sora.
enum _EventKind { start, stop, alarm, warning, normal, error, recovered, network, average }

class _LogEvent {
  _LogEvent(this.kind, this.text) : at = DateTime.now();

  final DateTime at;
  final _EventKind kind;
  final String text;
}

class _ActiveSource {
  _ActiveSource(this.source, this.session);

  final _Source source;
  final MeasurementInputSession session;
}

/// A kamera nem indult el (nincs engedély vagy nincs kamera).
class _CameraStartException implements Exception {
  const _CameraStartException();
}

bool _isRadiation(MeasurementType t) =>
    t == MeasurementType.doseRate ||
    t == MeasurementType.countRate ||
    t == MeasurementType.surfaceContamination;

_Source? _firstOf(List<_Source> list, bool Function(_Source) test) {
  for (final s in list) {
    if (test(s)) return s;
  }
  return null;
}

/// Automatikus mintavételezés: időközönként (pl. 1 mp) vagy megtett
/// távolságonként (pl. 5 m) magától rögzít pontokat. A kijelölt Modbus-
/// csatornákat egyszerre olvassa: több műszer több csatornája egyidejűleg
/// rögzíthető. A sugárzási értékek pontonként, a meteorológia és a gázok
/// tickenként egy-egy összevont pontban mentődnek, közös időponttal és
/// helyzettel. A pozíciót műszerenként a beállítás adja: telefon GPS, fix
/// koordináta vagy a műszer Modbus GPS-e.
///
/// FONTOS KORLÁT: a rögzítés csak addig fut, amíg ez a képernyő nyitva /
/// előtérben van — háttérbe kerülve (kikapcsolt kijelző, másik app) a
/// Flutter időzítő és a helyzet-figyelő szüneteltethető az operációs
/// rendszer által, tehát a mérés is szünetel.
class AutoLogScreen extends StatefulWidget {
  final int surveySessionId;

  /// Ha igaz, a megnyitás után azonnal indul a rögzítés (Bluetooth-gombról).
  final bool autoStart;

  const AutoLogScreen({
    super.key,
    required this.surveySessionId,
    this.autoStart = false,
  });

  @override
  State<AutoLogScreen> createState() => _AutoLogScreenState();
}

class _AutoLogScreenState extends State<AutoLogScreen>
    with WidgetsBindingObserver {
  List<_Source> _sources = [];
  List<_ActiveSource> _active = [];

  /// Műszerenként a pozíció-beállítás (forrás, fix koordináta).
  final Map<int, _InstrumentPosition> _positions = {};

  /// Távolság módban a mozgást adó Modbus-GPS-es műszer, ha nincs telefonos.
  Instrument? _triggerInstrument;

  /// Dózisteljesítmény-csatornánként egy integrátor (futás közben).
  final Map<_Source, DoseIntegrator> _doses = {};

  /// A személyekhez mentett dózis forrása (a futás elején rögzül).
  _Source? _doseSrc;

  /// A felhasználó által választott mentési forrás.
  _Source? _doseChoice;

  /// Idődiagram és küszöb: az első kijelölt sugárzási csatorna.
  _Source? _chartSrc;

  _TriggerMode _mode = _TriggerMode.time;

  final _intervalCtrl = TextEditingController(text: '1');
  DistanceUnit _distanceUnit = DistanceUnitController.current;
  late final _distanceCtrl = TextEditingController(
    text: QuantityField.formatNumber(_distanceUnit.fromMeters(5)),
  );

  bool _isRunning = false;
  late final ButtonCommandHandler _buttonHandler = _onButtonCommand;
  bool _starting = false;
  bool _busy = false; // egy tick fut-e éppen (átfedés elkerülése)

  Timer? _timer;

  /// Távolság-módban telefon-GPS-szel a mérés csak megtett útra triggerel, a
  /// dózis integrálásához ettől függetlenül másodpercenként olvasunk.
  Timer? _doseTimer;
  StreamSubscription<Position>? _positionSub;
  Position? _currentPosition;
  (double, double)? _lastTriggerPosition;

  /// A kijelölt dózisteljesítmény-csatornák.
  List<_Source> get _doseSources => [
        for (final s in _selectedSources)
          if (s.channel.type == MeasurementType.doseRate) s,
      ];

  /// A személyekhez mentésre kerülő integrátor, ha van.
  DoseIntegrator? get _savedDose => _doseSrc == null ? null : _doses[_doseSrc];

  _InstrumentPosition _positionOf(Instrument i) {
    const fallback = _InstrumentPosition(AutoLogPositionSource.phone);
    final id = i.id;
    if (id == null) return fallback;
    final p = _positions[id] ?? fallback;
    // Kamerás leolvasáshoz a műszer nem ad Modbus-GPS-t: a telefoné számít.
    return p.source == AutoLogPositionSource.modbus && !i.isModbusGpsEnabled
        ? fallback
        : p;
  }

  /// Legalább egy kijelölt műszer a telefon GPS-ét használja.
  bool _anyPhoneSource(List<_Source> list) => list.any(
        (s) => _positionOf(s.instrument).source == AutoLogPositionSource.phone,
      );

  /// A futás alatt olvasott értékek csatornánként, alapegységben (az
  /// idődiagramhoz). Minden kijelölt csatorna a saját pufferébe ír.
  final Map<_Source, List<TimeSample>> _series = {};
  static const _maxSamples = 7200;
  double? _threshold;
  String get _chartUnit => _chartSrc?.channel.type.defaultUnit ?? '';
  List<TimeSample> get _chartSamples => _series[_chartSrc] ?? const [];


  /// Szintek típusonként a Beállításokból: riasztás (piros) és
  /// figyelmeztetés (sárga). A futás indításakor töltődnek be.
  Map<MeasurementType, double?> _alarmLevels = const {};
  Map<MeasurementType, double?> _warningLevels = const {};

  Future<void> _loadLevels() async {
    final service = SettingsService();
    final alarms = await service.getAllThresholds();
    final warnings = await service.getAllWarningLevels();
    if (!mounted) return;
    setState(() {
      _alarmLevels = alarms;
      _warningLevels = warnings;
    });
  }

  double? get _warning =>
      _chartSrc == null ? null : _warningLevels[_chartSrc!.channel.type];

  /// A csatorna legutóbbi értékének szintje.
  LevelState _stateOf(_Source s) {
    final list = _series[s];
    if (list == null || list.isEmpty) return LevelState.normal;
    return levelOf(
      list.last.value,
      warning: _warningLevels[s.channel.type],
      alarm: _alarmLevels[s.channel.type],
    );
  }

  /// A kijelző fejléce: a megjelenített csatorna, mellette a többi kijelölt
  /// csatorna közül legfeljebb kettő (például a beütésszám), ha van értékük.
  List<_Source> get _readoutSources {
    final main = _chartSrc;
    if (main == null) return const [];
    return [
      main,
      ..._selectedSources
          .where((s) => s != main && (_series[s]?.isNotEmpty ?? false))
          .take(2),
    ];
  }

  /// A teljes kijelző állapota: a legrosszabb a fejlécben látható értékek közül.
  LevelState get _displayState {
    var worst = LevelState.normal;
    for (final s in _readoutSources) {
      final st = _stateOf(s);
      if (st.index > worst.index) worst = st;
    }
    return worst;
  }

  /// A csatorna neve a kijelzőn és a legördülőben: műszer · csatorna.
  String _chartChannelLabel(
      BuildContext context, AppLocalizations loc, _Source s) =>
      '${s.ocr?.name ?? s.instrument.name} · ${modbusChannelLabel(loc, s.channel, s.channel.type.label(context))}';

  int _capturedCount = 0;
  int _errorCount = 0;
  String? _lastError;

  /// Események (újabb elöl): indítás, leállítás, szintváltás, olvasási hiba,
  /// helyreállás. Csak a képernyő nyitva tartása alatt él.
  final List<_LogEvent> _events = [];
  bool _gotFirstValue = false;

  /// A pozíció hiánya külön sor (nem olvasási hiba: az érték megjött).
  String? _positionIssue;

  // ------------------------------------------------------ átlagolt mentés
  // Idő alapú mérésnél nem minden leolvasás lesz pont, hanem egy-egy
  // átlagolási ablak átlaga, az A típusú (GUM 4.2) bizonytalansággal.

  bool _avgOn = false;
  _AvgEnd _avgEnd = _AvgEnd.fixedTime;
  final _avgSecondsCtrl = TextEditingController(text: '60');
  final _avgTargetCtrl = TextEditingController(text: '10');
  final _avgMaxCtrl = TextEditingController(text: '600');

  /// Ebben a futásban átlagol-e (az indításkor rögzül).
  bool _averaging = false;
  int _avgSeconds = 60;
  double _avgTarget = 0.10; // relatív, k = 2
  int _avgMax = 600;
  DateTime? _avgStart;
  final Map<_Source, List<double>> _avgValues = {};
  final Map<_Source, List<OcrReading>> _avgOcr = {};
  final Map<int?, _Fix> _avgStartFix = {};
  final Map<int?, double> _avgMoved = {};

  void _resetAverage() {
    _avgStart = null;
    _avgValues.clear();
    _avgOcr.clear();
    _avgStartFix.clear();
    _avgMoved.clear();
  }

  /// Egy leolvasási kör az átlagba. Igaz, ha az ablak lezárult.
  bool _averageStep(
    AppLocalizations loc,
    List<(_ActiveSource, ModbusReadResult)> readings,
    _Fix? Function(Instrument) fixFor,
    DateTime now,
  ) {
    final start = _avgStart ??= now;
    for (final (a, r) in readings) {
      final c = a.source.channel;
      if (!_isRadiation(c.type)) continue;
      _avgValues.putIfAbsent(a.source, () => []).add(channelReadingInAppUnit(c, r.value!));
      final ocr = r.ocr;
      if (ocr != null) _avgOcr.putIfAbsent(a.source, () => []).add(ocr);
      final inst = a.source.instrument;
      final fix = fixFor(inst);
      if (fix == null) continue;
      final first = _avgStartFix[inst.id];
      if (first == null) {
        _avgStartFix[inst.id] = fix;
        continue;
      }
      // Elmozdulás: a GPS pontatlanságánál (legalább 10 m) nagyobb eltérés.
      final d = Geolocator.distanceBetween(
          first.latitude, first.longitude, fix.latitude, fix.longitude);
      final limit = math.max(10.0, 2 * (fix.accuracy ?? 5));
      if (d > limit) {
        if (!_avgMoved.containsKey(inst.id)) {
          _event(_EventKind.warning, loc.autoLogAvgMoved(inst.name, d.round()));
        }
        _avgMoved[inst.id] = math.max(_avgMoved[inst.id] ?? 0, d);
      }
    }
    final elapsed = now.difference(start).inMilliseconds / 1000;
    if (_avgEnd == _AvgEnd.fixedTime) return elapsed >= _avgSeconds;
    final reached = _avgValues.isNotEmpty &&
        _avgValues.values.every((v) {
          final rel = averageReadings(v)?.relativeExpanded();
          return rel != null && rel <= _avgTarget;
        });
    if (reached) return true;
    if (elapsed >= _avgMax) {
      _event(_EventKind.warning, loc.autoLogAvgTargetMissed(_avgMax));
      return true;
    }
    return false;
  }

  /// Az ablak átlagai pontként (sugárzási csatornánként egy). A pozíció az
  /// ablak elejéé, ahol a mérést kezdte. A beírt pontok számát adja.
  Future<int> _flushAverage(AppLocalizations loc, _Fix? Function(Instrument)? fixFor,
      {bool partial = false}) async {
    final start = _avgStart;
    if (start == null) return 0;
    final now = DateTime.now();
    final seconds = now.difference(start).inSeconds;
    var saved = 0;
    // A feliratok a mentések (await) előtt, amíg a context biztosan él.
    final labels = {
      for (final src in _avgValues.keys) src: _chartChannelLabel(context, loc, src),
    };
    for (final e in _avgValues.entries) {
      final src = e.key;
      final a = averageReadings(e.value);
      if (a == null || (partial && a.n < averagingMinSamples)) continue;
      final inst = src.instrument;
      final fix = _avgStartFix[inst.id] ?? fixFor?.call(inst);
      if (fix == null) {
        _noPosition(loc, inst.name);
        continue;
      }
      final moved = _avgMoved[inst.id];
      final unit = src.channel.type.defaultUnit;
      await DatabaseHelper.instance.insertMeasurementPoint(MeasurementPoint(
        surveySessionId: widget.surveySessionId,
        latitude: fix.latitude,
        longitude: fix.longitude,
        gpsAccuracyMeters: fix.accuracy,
        type: src.channel.type,
        value: a.mean,
        valueError: a.standardUncertainty,
        averagingSamples: a.n,
        averagingSeconds: seconds,
        unit: unit,
        instrumentId: inst.id,
        notes: moved == null ? null : loc.autoLogAvgMovedNote(moved.round()),
        ocrJson: _ocrJson(src, _avgOcr[src] ?? const []),
        timestamp: now,
        createdAt: now,
        updatedAt: now,
      ));
      saved++;
      _event(
        _EventKind.average,
        loc.autoLogAvgSaved(
          labels[src] ?? '',
          '${formatValueWithError(a.mean, a.standardUncertainty)} $unit',
          a.n,
          seconds,
        ),
      );
    }
    if (saved > 0) _positionIssue = null;
    _resetAverage();
    return saved;
  }

  /// Rezgés a figyelmeztetési és riasztási szint felett.
  Future<void> _haptics(List<(_ActiveSource, ModbusReadResult)> readings) async {
    for (final (a, r) in readings) {
      final c = a.source.channel;
      if (!_isRadiation(c.type)) continue;
      final threshold = await SettingsService().getThreshold(c.type);
      final warning = await SettingsService().getWarningLevel(c.type);
      final value = channelReadingInAppUnit(c, r.value!);
      if (threshold != null && value >= threshold) {
        HapticFeedback.heavyImpact();
      } else if (warning != null && value >= warning) {
        HapticFeedback.lightImpact();
      }
    }
  }

  void _noPosition(AppLocalizations loc, String name) {
    final text = loc.autoLogNoPosition(name);
    if (_positionIssue == null) _event(_EventKind.warning, text);
    _positionIssue = text;
  }

  // ---------------------------------------------- az utoljára indított mérés

  static const _lastKey = 'auto_log_last_v1';

  /// A csatorna azonosítója a mentéshez: műszer és regiszter.
  static String _sourceKey(_Source s) {
    final ocr = s.ocr;
    return ocr == null
        ? '${s.instrument.id}:${s.channel.address}'
        : 'ocr:${ocr.id ?? 'generic'}';
  }

  Future<void> _saveLast(List<_Source> selected, int interval, double distanceM) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_lastKey, jsonEncode({
        'mode': _mode.name,
        'interval': interval,
        'distanceM': distanceM,
        'unit': _distanceUnit.name,
        'sources': [for (final s in selected) _sourceKey(s)],
        'avgOn': _avgOn,
        'avgEnd': _avgEnd.name,
        'avgSeconds': _avgSecondsCtrl.text.trim(),
        'avgTarget': _avgTargetCtrl.text.trim(),
        'avgMax': _avgMaxCtrl.text.trim(),
      }));
    } catch (_) {}
  }

  Future<Map<String, dynamic>?> _readLast() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_lastKey);
      if (raw == null) return null;
      final j = jsonDecode(raw);
      return j is Map<String, dynamic> ? j : null;
    } catch (_) {
      return null;
    }
  }

  /// Az utoljára indított mérés beállításai: mód, időköz, távolság, csatornák.
  /// Igaz, ha a mentett csatornák közül legalább egy megvan.
  bool _applyLast(Map<String, dynamic> j) {
    final mode = _TriggerMode.values.where((m) => m.name == j['mode']).firstOrNull;
    if (mode != null) _mode = mode;
    final interval = j['interval'];
    if (interval is int && interval >= 1) _intervalCtrl.text = '$interval';
    final unit = DistanceUnit.values.where((u) => u.name == j['unit']).firstOrNull;
    if (unit != null) _distanceUnit = unit;
    final d = j['distanceM'];
    if (d is num && d > 0) {
      _distanceCtrl.text = QuantityField.formatNumber(_distanceUnit.fromMeters(d.toDouble()));
    }
    if (j['avgOn'] is bool) _avgOn = j['avgOn'] as bool;
    final end = _AvgEnd.values.where((e) => e.name == j['avgEnd']).firstOrNull;
    if (end != null) _avgEnd = end;
    for (final (key, ctrl) in [
      ('avgSeconds', _avgSecondsCtrl),
      ('avgTarget', _avgTargetCtrl),
      ('avgMax', _avgMaxCtrl),
    ]) {
      final v = j[key];
      if (v is String && v.isNotEmpty) ctrl.text = v;
    }
    final keys = {for (final k in (j['sources'] as List? ?? const [])) '$k'};
    var any = false;
    for (final s in _sources) {
      s.selected = keys.contains(_sourceKey(s));
      any |= s.selected;
    }
    return any;
  }
  bool _showAllEvents = false;
  static const _maxEvents = 200;

  /// Csatornánként a legutóbbi szint (az eseményekhez).
  final Map<_Source, LevelState> _lastLevels = {};

  /// Műszerenként az egymás utáni sikertelen olvasások száma.
  final Map<String, int> _failStreaks = {};

  /// Minden új mérésnél nő: a teljes képernyős műszer ebből frissül.
  final ValueNotifier<int> _tick = ValueNotifier(0);

  void _event(_EventKind kind, String text) {
    _events.insert(0, _LogEvent(kind, text));
    if (_events.length > _maxEvents) _events.removeLast();
    _tick.value++;
  }

  /// Az első beérkezett érték az eseménylistába: látszik, hogy jönnek adatok.
  void _noteFirstValue(AppLocalizations loc) {
    if (_gotFirstValue || !mounted) return;
    final src = _chartSrc;
    final list = src == null ? null : _series[src];
    if (src == null || list == null || list.isEmpty) return;
    _gotFirstValue = true;
    _event(_EventKind.recovered, loc.autoLogEventFirstValue(
        '${_formatReading(context, list.last.value)} ${src.channel.type.defaultUnit}'));
  }

  /// Szintváltás figyelése csatornánként: túllépés és visszaállás.
  void _checkLevels(AppLocalizations loc) {
    if (!mounted) return;
    for (final s in _selectedSources) {
      final list = _series[s];
      if (list == null || list.isEmpty) continue;
      final now = _stateOf(s);
      final before = _lastLevels[s] ?? LevelState.normal;
      _lastLevels[s] = now;
      if (now == before) continue;
      final label = _chartChannelLabel(context, loc, s);
      final value = '${_formatReading(context, list.last.value)} ${s.channel.type.defaultUnit}';
      switch (now) {
        case LevelState.alarm:
          _event(_EventKind.alarm, loc.autoLogEventAlarm(label, value));
        case LevelState.warning:
          _event(_EventKind.warning, loc.autoLogEventWarning(label, value));
        case LevelState.normal:
          _event(_EventKind.normal, loc.autoLogEventNormal(label, value));
      }
    }
  }

  /// Olvasási eredmény műszerenként: az első hiba és a helyreállás esemény.
  void _trackRead(AppLocalizations loc, Instrument inst, ModbusReadResult r) {
    final key = '${inst.name}|${inst.isModbusConnected}';
    final streak = _failStreaks[key] ?? 0;
    if (r.success && r.value != null) {
      if (streak > 0) _event(_EventKind.recovered, loc.autoLogEventRecovered(inst.name, streak));
      _failStreaks[key] = 0;
    } else {
      if (streak == 0) {
        _event(_EventKind.error, loc.autoLogEventReadError(inst.name, r.errorMessage ?? ''));
      }
      _failStreaks[key] = streak + 1;
    }
  }

  List<_Source> get _selectedSources => [
        for (final s in _sources)
          if (s.selected) s,
      ];

  /// A diagramra került minták: a legutóbbi [limit] db (0 = mind).
  List<TimeSample> _lastSamples(int limit) {
    final samples = _chartSamples;
    if (limit <= 0 || samples.length <= limit) return samples;
    return samples.sublist(samples.length - limit);
  }

  void _addSample(double raw, _Source s) {
    final list = _series.putIfAbsent(s, () => <TimeSample>[]);
    list.add(
      TimeSample(DateTime.now(), channelReadingInAppUnit(s.channel, raw)),
    );
    if (list.length > _maxSamples) {
      list.removeRange(0, list.length - _maxSamples);
    }
  }

  /// Az aktuális érték a külső kijelzőknek (LED-mátrix, telefonos kijelző).
  void _publishDisplay() {
    final src = _chartSrc;
    final list = src == null ? null : _series[src];
    if (!mounted || src == null || list == null || list.isEmpty) return;
    final value = list.last.value;
    _tick.value++;
    final recent = list.length > 16 ? list.sublist(list.length - 16) : list;
    unawaited(MeasurementDisplayService.instance.publish(LedSnapshot(
      value: value,
      reading: _formatReading(context, value),
      unit: src.channel.type.defaultUnit,
      history: [for (final t in recent) t.value],
      warning: _warning,
      alarm: _threshold,
    )));
  }

  Future<double?> _loadThreshold(_Source? s) => s == null
      ? Future.value(null)
      : SettingsService().getThreshold(s.channel.type);

  /// A diagramon megjelenített csatorna váltása (futás közben is).
  Future<void> _selectChartSource(_Source s) async {
    final threshold = await _loadThreshold(s);
    if (!mounted) return;
    setState(() {
      _chartSrc = s;
      _threshold = threshold;
    });
  }

  /// A megjelenített csatorna diagramjának újraindítása: a puffere ürül, a
  /// többi csatornáé érintetlen. A mérési pontok az adatbázisban maradnak.
  void _resetChart() {
    final s = _chartSrc;
    if (s == null) return;
    setState(() => _series[s]?.clear());
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    HardwareButtons.register(_buttonHandler);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadInstruments();
    });
    _loadLevels();
  }

  Future<void> _openInstruments() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const InstrumentListScreen()),
    );
    if (!mounted) return;
    // A műszerek változhattak: a korábbi diagram csatornája már nem érvényes.
    setState(() {
      _chartSrc = null;
      _threshold = null;
      _series.clear();
    });
    await _loadInstruments(allowAutoStart: false);
  }

  /// A kamerás csatornák: az általános mód és az elmentett profilok. A
  /// műszertárhoz kötött profil pontjai a műszert is megkapják.
  Future<List<_Source>> _loadOcrSources(
      List<Instrument> instruments, String genericName) async {
    if (!isOcrSupported) return const [];
    final profiles = [
      await OcrGenericProfile.load(genericName),
      ...await DatabaseHelper.instance.getOcrProfiles(),
    ];
    return [
      for (final p in profiles)
        _Source(
          instruments.where((i) => i.id == p.instrumentId).firstOrNull?.copyWith(
                    isModbusConnected: false,
                    isModbusGpsEnabled: false,
                  ) ??
              Instrument(name: p.name),
          p.channel,
          ocr: p,
        ),
    ];
  }

  /// Kamerás profil szerkesztése, vagy null esetén a profilok listája. Utána a
  /// csatornák újratöltődnek, a kijelölés megmarad.
  Future<void> _editOcr(OcrProfile? profile) async {
    await Navigator.of(context).push<Object?>(
      MaterialPageRoute(
        builder: (_) => profile == null
            ? const OcrProfileListScreen()
            : OcrProfileEditScreen(
                profile: profile, generic: profile.id == null),
      ),
    );
    if (!mounted) return;
    final keep = {for (final s in _selectedSources) _sourceKey(s)};
    setState(() {
      _chartSrc = null;
      _threshold = null;
      _series.clear();
    });
    await _loadInstruments(allowAutoStart: false, keep: keep);
  }

  Future<void> _loadInstruments(
      {bool allowAutoStart = true, Set<String>? keep}) async {
    final genericName = AppLocalizations.of(context)!.ocrGeneric;
    final all = await DatabaseHelper.instance.getInstruments();
    final ocrSources = await _loadOcrSources(all, genericName);
    final last = allowAutoStart ? await _readLast() : null;
    if (!mounted) return;
    _positions.clear();
    for (final i in all) {
      final id = i.id;
      if (id == null) continue;
      var source = i.autoLogPositionSource;
      // A Modbus-GPS-t a műszeren ki lehet kapcsolni: akkor a telefon marad.
      if (source == AutoLogPositionSource.modbus && !i.isModbusGpsEnabled) {
        source = AutoLogPositionSource.phone;
      }
      _positions[id] = _InstrumentPosition(
        source,
        latitude: i.autoLogLatitude,
        longitude: i.autoLogLongitude,
      );
    }
    setState(() {
      _sources = [
        for (final i in all)
          if (i.isModbusConnected)
            for (final c in i.effectiveModbusChannels) _Source(i, c),
        ...ocrSources,
      ];
      if (keep != null) {
        for (final s in _sources) {
          s.selected = keep.contains(_sourceKey(s));
        }
        return;
      }
      final restored = last != null && _applyLast(last);
      // A kamerát magától nem választja ki.
      if (!restored) {
        _sources.where((s) => s.ocr == null).firstOrNull?.selected = true;
      }
    });
    if (allowAutoStart && widget.autoStart && !_isRunning && !_starting) {
      unawaited(_start());
    }
  }

  Future<bool> _ensureLocationPermission() async {
    final loc = AppLocalizations.of(context)!;
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showError(loc.locationServiceDisabledError);
      return false;
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      _showError(loc.locationPermissionDeniedError);
      return false;
    }
    return true;
  }

  Future<void> _start() async {
    final loc = AppLocalizations.of(context)!;
    final selected = _selectedSources;
    if (selected.isEmpty) {
      _showError(loc.autoLogSelectChannel);
      return;
    }

    final interval = int.tryParse(_intervalCtrl.text.trim()) ?? 1;
    // A távolságköz méterben (a választott egységből átszámolva).
    final distance =
        _distanceUnit.toMeters(parseDecimal(_distanceCtrl.text) ?? 5);
    if (_mode == _TriggerMode.time && interval < 1) {
      _showError(loc.intervalMinError);
      return;
    }
    if (_mode == _TriggerMode.distance && distance < 1) {
      _showError(loc.distanceMinError);
      return;
    }
    final averaging = _mode == _TriggerMode.time && _avgOn;
    if (averaging) {
      final secs = int.tryParse(_avgSecondsCtrl.text.trim());
      final target = parseDecimal(_avgTargetCtrl.text);
      final max = int.tryParse(_avgMaxCtrl.text.trim());
      final minWindow = math.max(5, 2 * interval);
      final ok = _avgEnd == _AvgEnd.fixedTime
          ? secs != null && secs >= minWindow
          : target != null && target >= 0.5 && target <= 100 && max != null && max >= minWindow;
      if (!ok) {
        _showError(loc.autoLogAvgInvalid(minWindow));
        return;
      }
      if (secs != null) _avgSeconds = secs;
      if (target != null) _avgTarget = target / 100;
      if (max != null) _avgMax = max;
    }

    // Pozíció-beállítások ellenőrzése műszerenként.
    final instruments = <Instrument>[];
    for (final s in selected) {
      if (!instruments.any((i) => identical(i, s.instrument))) {
        instruments.add(s.instrument);
      }
    }
    for (final i in instruments) {
      final p = _positionOf(i);
      if (p.source == AutoLogPositionSource.modbus && !i.isModbusGpsEnabled) {
        _showError(loc.autoLogPositionModbusError(i.name));
        return;
      }
      if (p.source == AutoLogPositionSource.fixed && !p.hasFixed) {
        _showError(loc.autoLogPositionFixedError(i.name));
        return;
      }
    }
    final anyPhone = _anyPhoneSource(selected);
    _triggerInstrument = null;
    if (_mode == _TriggerMode.distance && !anyPhone) {
      // Mozgó pozíció nélkül a távolság nem mérhető: a Modbus-GPS dönt.
      Instrument? mover;
      for (final i in instruments) {
        if (_positionOf(i).source == AutoLogPositionSource.modbus) {
          mover = i;
          break;
        }
      }
      if (mover == null) {
        _showError(loc.autoLogDistanceNeedsMoving);
        return;
      }
      _triggerInstrument = mover;
    }
    if (anyPhone && !await _ensureLocationPermission()) return;

    setState(() => _starting = true);
    // Androidon a wifi ne aludjon el, és internet nélküli wifinél is azon
    // menjen a forgalom.
    final hold = selected.any((s) => s.ocr == null)
        ? await NetworkHold.hold(true)
        : null;
    if (!mounted) return;
    final opened = <_ActiveSource>[];
    try {
      for (final s in selected) {
        final ocr = s.ocr;
        if (ocr != null) {
          final camera = OcrCameraSession(ocr, loc);
          opened.add(_ActiveSource(s, camera));
          if (!await camera.start()) throw const _CameraStartException();
          continue;
        }
        final session =
            await ModbusLiveSession.connect(s.instrument, s.channel, loc);
        opened.add(_ActiveSource(s, session));
      }
    } catch (e) {
      for (final a in opened) {
        await a.session.close();
      }
      unawaited(NetworkHold.hold(false));
      final message = e is _CameraStartException
          ? loc.cameraUnavailableError
          : loc.modbusConnectErrorMessage('$e');
      _showError(message);
      _event(_EventKind.error, message);
      if (mounted) setState(() => _starting = false);
      return;
    }
    if (!mounted) {
      // A képernyőt közben elhagyták: a kamera ne maradjon nyitva.
      for (final a in opened) {
        await a.session.close();
      }
      unawaited(NetworkHold.hold(false));
      return;
    }

    _active = opened;
    for (final a in opened) {
      final session = a.session;
      if (session is OcrCameraSession) {
        _ocrSub = session.changes.listen((r) => _onOcrPush(a, r));
      }
    }
    final doseSources = _doseSources;
    _doseSrc = doseSources.contains(_doseChoice)
        ? _doseChoice
        : (doseSources.isEmpty ? null : doseSources.first);
    _chartSrc = _firstOf(selected, (s) => _isRadiation(s.channel.type)) ??
        (selected.isEmpty ? null : selected.first);

    unawaited(WakelockPlus.enable());
    _threshold = await _loadThreshold(_chartSrc);
    await _loadLevels();
    setState(() {
      _series.clear();
      _isRunning = true;
      // Futó mérés közben a kijelzők portja háttérben se szabaduljon fel.
      MeasurementDisplayService.instance.holdInBackground = true;
      _starting = false;
      _capturedCount = 0;
      _errorCount = 0;
      _lastError = null;
      _lastTriggerPosition = null;
      _lastLevels.clear();
      _failStreaks.clear();
      _gotFirstValue = false;
      _positionIssue = null;
      _averaging = averaging;
      _resetAverage();
      if (averaging) {
        _event(
          _EventKind.average,
          _avgEnd == _AvgEnd.fixedTime
              ? loc.autoLogAvgStartFixed(_avgSeconds)
              : loc.autoLogAvgStartTarget(
                  QuantityField.formatNumber(_avgTarget * 100), _avgMax),
        );
      }
      _event(_EventKind.start, loc.autoLogEventStart(selected.length));
      if (hold?.boundToWifi ?? false) _event(_EventKind.network, loc.autoLogEventWifiBound);
      _doses.clear();
      for (final s in doseSources) {
        _doses[s] = DoseIntegrator();
      }
    });

    unawaited(_saveLast(selected, interval, distance));

    if (_mode == _TriggerMode.time) {
      // Telefon-GPS esetén a legfrissebb pozíciót folyamatosan frissítjük,
      // nem várjuk meg minden tick-nél külön a GPS-t.
      if (anyPhone) {
        _positionSub = Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.best,
          ),
        ).listen((position) => _currentPosition = position);
        // Az első pozíciót ne a folyamatos jelzés első üzenetére várjuk (iOS-en
        // beltérben ez sokáig tarthat): az utolsó ismert, majd egy friss.
        unawaited(_seedPhonePosition());
      }
      _timer = Timer.periodic(
        Duration(seconds: interval),
        (_) => _captureTick(_currentPosition),
      );
      return;
    }

    if (anyPhone) {
      // Telefonos mozgás-trigger: a megtett út szerint rögzít, minden
      // műszer a saját pozícióját kapja.
      _positionSub = Geolocator.getPositionStream(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.best,
          distanceFilter: distance.round(),
        ),
      ).listen(_captureTick);
      _doseTimer =
          Timer.periodic(const Duration(seconds: 1), (_) => _doseTick());
    } else {
      // Modbus-GPS mozgás-trigger: 1 mp-es lekérdezés, a megtett utat a
      // kijelölt műszer GPS-éből számoljuk.
      _timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _captureTick(null, minDistance: distance),
      );
    }
  }

  /// A futó kamerás leolvasás, ha van.
  (_ActiveSource, OcrCameraSession)? get _camera {
    for (final a in _active) {
      final s = a.session;
      if (s is OcrCameraSession) return (a, s);
    }
    return null;
  }

  StreamSubscription<MeasurementReadResult>? _ocrSub;
  final List<(_ActiveSource, MeasurementReadResult)> _ocrQueue = [];

  /// Idő alapú, nem átlagolt mérésnél dönt a profil rögzítési módja. Átlaghoz
  /// egyenletes minták kellenek, távolság módban pedig a megtett út számít.
  OcrAcquisitionMode _ocrModeOf(_Source s) =>
      _averaging || _mode != _TriggerMode.time
          ? OcrAcquisitionMode.time
          : s.ocr?.acquisitionMode ?? OcrAcquisitionMode.time;

  /// A kamera soron kívüli értéke: jelentős változás vagy kézi javítás.
  void _onOcrPush(_ActiveSource a, MeasurementReadResult r) {
    if (!_isRunning) return;
    final manual = r.ocr?.corrected ?? false;
    if (!manual && _ocrModeOf(a.source) == OcrAcquisitionMode.time) return;
    if (_busy) {
      // Futó rögzítés alatt sorba áll, hogy a változás ne vesszen el.
      _ocrQueue.add((a, r));
      return;
    }
    unawaited(_captureTick(_currentPosition, pushed: (a, r)));
  }

  void _drainOcrQueue() {
    if (_ocrQueue.isEmpty || !_isRunning) return;
    final next = _ocrQueue.removeAt(0);
    unawaited(_captureTick(_currentPosition, pushed: next));
  }

  /// Az eredeti OCR-adatok a ponthoz; Modbus-csatornánál null.
  String? _ocrJson(_Source s, List<OcrReading> readings) =>
      readings.isEmpty ? null : OcrTrace.of(s.ocr?.name ?? '', readings).encode();

  Future<void> _seedPhonePosition() async {
    try {
      final last = await Geolocator.getLastKnownPosition();
      if (last != null && _currentPosition == null) _currentPosition = last;
    } catch (_) {}
    try {
      final fresh = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 20),
      );
      if (_isRunning) _currentPosition ??= fresh;
    } catch (_) {}
  }

  /// Csak dózis-integráláshoz szükséges olvasás (nem rögzít mérési pontot).
  Future<void> _doseTick() async {
    final doseActives = [
      for (final a in _active)
        if (a.source.channel.type == MeasurementType.doseRate &&
            !a.session.isPaused)
          a,
    ];
    if (_busy || !_isRunning || doseActives.isEmpty) return;
    _busy = true;
    try {
      final results = await Future.wait([
        for (final a in doseActives) a.session.read(withGps: false),
      ]);
      var any = false;
      for (var i = 0; i < doseActives.length; i++) {
        final a = doseActives[i];
        final value = results[i].value;
        if (results[i].success && value != null) {
          _doses[a.source]
              ?.addSample(value, a.source.channel.unit, DateTime.now());
          _addSample(value, a.source);
          any = true;
        }
      }
      if (any && mounted) {
        _noteFirstValue(AppLocalizations.of(context)!);
        setState(() {});
        _publishDisplay();
      }
    } finally {
      _busy = false;
      _drainOcrQueue();
    }
  }

  void _resetDoses() {
    for (final d in _doses.values) {
      d.reset();
    }
  }

  /// A leállításkor összegzett dózist elmenti a felméréshez rendelt összes
  /// személynek (online dózisként, a korábbi indításokhoz hozzáadva). Az
  /// elmentett személyek számát adja vissza, -1-et ha nincs hozzárendelt
  /// személy; `null`, ha nem volt mit menteni.
  Future<(int?, double)> _persistDose() async {
    final integrator = _savedDose;
    if (integrator == null || !integrator.hasData) {
      _resetDoses();
      return (null, 0.0);
    }
    final dose = integrator.doseMicroSv;
    _resetDoses();
    final persons = await DatabaseHelper.instance
        .getAttachedPersons(widget.surveySessionId);
    if (persons.isEmpty) return (-1, dose);
    for (final a in persons) {
      await DatabaseHelper.instance.setSessionDose(
        personId: a.person.id!,
        surveySessionId: widget.surveySessionId,
        doseMicroSv: dose,
        accumulate: true,
      );
    }
    return (persons.length, dose);
  }

  MeasurementPoint _point({
    required MeasurementType type,
    required double latitude,
    required double longitude,
    required double? accuracy,
    required DateTime now,
    required int? instrumentId,
    double? value,
    String unit = '',
    Meteorology? meteorology,
    List<GasReading> gases = const [],
    String? ocrJson,
  }) =>
      MeasurementPoint(
        ocrJson: ocrJson,
        surveySessionId: widget.surveySessionId,
        latitude: latitude,
        longitude: longitude,
        gpsAccuracyMeters: accuracy,
        type: type,
        value: value,
        unit: unit,
        instrumentId: instrumentId,
        meteorology: meteorology,
        gases: gases,
        timestamp: now,
        createdAt: now,
        updatedAt: now,
      );

  /// Egy műszer meteorológiai csatornáiból egy megfigyelés (a többi mező üres).
  Meteorology? _meteorologyFrom(List<(_ActiveSource, ModbusReadResult)> items) {
    final values = <String, double>{};
    for (final (a, r) in items) {
      final c = a.source.channel;
      final key = c.quantity;
      if (c.type != MeasurementType.meteorology || key == null) continue;
      values[key] = meteoValueToStored(key, c.unit, r.value!);
    }
    if (values.isEmpty) return null;
    return Meteorology(
      airTemperatureC: values['air_temperature_c'],
      relativeHumidityPct: values['relative_humidity_pct'],
      pressureHpa: values['pressure_hpa'],
      windSpeedMs: values['wind_speed_ms'],
      windDirectionDeg: values['wind_direction_deg'],
      gustMs: values['gust_ms'],
      precipitationMmH: values['precipitation_mm_h'],
      solarWm2: values['solar_wm2'],
      cloudOkta: values['cloud_okta'],
      visibilityM: values['visibility_m'],
      soilMoisturePct: values['soil_moisture_pct'],
      aerosolUgM3: values['aerosol_ug_m3'],
    );
  }

  /// Egy műszer gázcsatornáiból a vegyületek listája.
  List<GasReading> _gasesFrom(List<(_ActiveSource, ModbusReadResult)> items) {
    final out = <GasReading>[];
    for (final (a, r) in items) {
      final c = a.source.channel;
      final name = c.quantity;
      final unit = ConcentrationUnit.fromSymbol(c.unit);
      if (c.type != MeasurementType.gasMeasurement || name == null || unit == null) {
        continue;
      }
      out.add(GasReading(
        name: name,
        formula: gasFormulaOf(name),
        concentration: r.value!,
        unit: unit,
      ));
    }
    return out;
  }

  /// Egy rögzítési kör: a csatornák olvasása, majd pontok írása
  /// műszerenként a beállított pozícióval. [pushed]: a kamera soron kívüli
  /// értéke; ilyenkor csak ez rögzül, a többi csatorna nem olvasódik.
  Future<void> _captureTick(
    Position? phonePosition, {
    double? minDistance,
    (_ActiveSource, MeasurementReadResult)? pushed,
  }) async {
    if (_busy || !_isRunning) return;
    _busy = true;
    try {
      final loc = AppLocalizations.of(context)!;
      // Minden kijelölt csatorna egy időpontban, párhuzamosan olvasódik.
      final actives = pushed != null
          ? [pushed.$1]
          : [
              for (final a in _active)
                if (!a.session.isPaused) a,
            ];
      final results = pushed != null
          ? [pushed.$2]
          : await Future.wait([
              for (final a in actives) a.session.read(withGps: _isGpsCarrier(a)),
            ]);
      final readings = <(_ActiveSource, ModbusReadResult)>[];
      // Műszerenként az első sikeres GPS-olvasás.
      final gpsByInstrument = <int, (double, double)>{};
      for (var i = 0; i < actives.length; i++) {
        final a = actives[i];
        final r = results[i];
        final id = a.source.instrument.id;
        final lat = r.latitude;
        final lon = r.longitude;
        if (id != null &&
            r.success &&
            lat != null &&
            lon != null &&
            !gpsByInstrument.containsKey(id)) {
          gpsByInstrument[id] = (lat, lon);
        }
        if (identical(a, actives.firstWhere(
            (o) => identical(o.source.instrument, a.source.instrument)))) {
          _trackRead(loc, a.source.instrument, r);
        }
        if (!r.success || r.value == null) {
          _errorCount++;
          _lastError = r.errorMessage;
          continue;
        }
        readings.add((a, r));
      }

      // Dózis és idődiagram a sikeres olvasásokból (a GPS-szűrés előtt).
      for (final (a, r) in readings) {
        final raw = r.value!;
        _doses[a.source]
            ?.addSample(raw, a.source.channel.unit, DateTime.now());
        _addSample(raw, a.source);
      }
      if (readings.isNotEmpty) {
        _noteFirstValue(loc);
        _publishDisplay();
        _checkLevels(loc);
      }

      // Távolság módban a mozgást adó műszer GPS-e dönti el, rögzítünk-e.
      final trigger = _triggerInstrument;
      if (_mode == _TriggerMode.distance && trigger != null && pushed == null) {
        final moved = gpsByInstrument[trigger.id];
        if (moved == null) {
          if (mounted) setState(() {});
          return;
        }
        final last = _lastTriggerPosition;
        if (last != null &&
            Geolocator.distanceBetween(
                  last.$1,
                  last.$2,
                  moved.$1,
                  moved.$2,
                ) <
                (minDistance ?? 5)) {
          return;
        }
        _lastTriggerPosition = moved;
      }

      // Műszerenként a pozíció: telefon, fix koordináta vagy a műszer GPS-e.
      final fixes = <int?, _Fix?>{};
      _Fix? fixFor(Instrument i) {
        if (fixes.containsKey(i.id)) return fixes[i.id];
        final p = _positionOf(i);
        _Fix? fix;
        switch (p.source) {
          case AutoLogPositionSource.phone:
            final pos = phonePosition ?? _currentPosition;
            if (pos != null) {
              fix = _Fix(pos.latitude, pos.longitude, pos.accuracy);
            }
          case AutoLogPositionSource.fixed:
            final lat = p.latitude;
            final lon = p.longitude;
            if (lat != null && lon != null) fix = _Fix(lat, lon, null);
          case AutoLogPositionSource.modbus:
            final id = i.id;
            final g = id == null ? null : gpsByInstrument[id];
            if (g != null) fix = _Fix(g.$1, g.$2, null);
        }
        fixes[i.id] = fix;
        return fix;
      }

      final now = DateTime.now();
      final points = <MeasurementPoint>[];

      // Változás alapú kamerás csatornából az időzítő nem ír pontot, csak a
      // diagramot és a dózist frissíti.
      final recorded = [
        for (final e in readings)
          if (pushed != null ||
              _ocrModeOf(e.$1.source) != OcrAcquisitionMode.change)
            e,
      ];

      // Átlagolt mentés: az ablak végéig csak gyűjt; a végén sugárzási
      // csatornánként egy átlag-pont, a többi (meteorológia, gáz) a legutóbbi
      // leolvasásból.
      var averaged = 0;
      if (_averaging) {
        if (!_averageStep(loc, readings, fixFor, now)) {
          await _haptics(readings);
          if (mounted) setState(() {});
          return;
        }
        averaged = await _flushAverage(loc, fixFor);
      } else {
        // Sugárzási csatornánként egy pont.
        for (final (a, r) in recorded) {
          final c = a.source.channel;
          if (!_isRadiation(c.type)) continue;
          final fix = fixFor(a.source.instrument);
          if (fix == null) {
            _noPosition(loc, a.source.instrument.name);
            continue;
          }
          points.add(_point(
            type: c.type,
            value: channelReadingInAppUnit(c, r.value!),
            unit: c.type.defaultUnit,
            latitude: fix.latitude,
            longitude: fix.longitude,
            accuracy: fix.accuracy,
            now: now,
            instrumentId: a.source.instrument.id,
            ocrJson: _ocrJson(a.source, [?r.ocr]),
          ));
        }
      }

      // Meteorológia és gáz: műszerenként egy-egy összevont pont.
      final metaGroups = <int?, List<(_ActiveSource, ModbusReadResult)>>{};
      final gasGroups = <int?, List<(_ActiveSource, ModbusReadResult)>>{};
      String? groupOcrJson(List<(_ActiveSource, ModbusReadResult)> items) {
        final src = items.map((e) => e.$1.source).where((s) => s.ocr != null).firstOrNull;
        return src == null
            ? null
            : _ocrJson(src, [for (final (_, r) in items) ?r.ocr]);
      }

      for (final e in recorded) {
        final t = e.$1.source.channel.type;
        final id = e.$1.source.instrument.id;
        if (t == MeasurementType.meteorology) {
          metaGroups.putIfAbsent(id, () => []).add(e);
        } else if (t == MeasurementType.gasMeasurement) {
          gasGroups.putIfAbsent(id, () => []).add(e);
        }
      }
      for (final entry in metaGroups.entries) {
        final inst = entry.value.first.$1.source.instrument;
        final fix = fixFor(inst);
        if (fix == null) {
          _noPosition(loc, inst.name);
          continue;
        }
        final meteo = _meteorologyFrom(entry.value);
        if (meteo == null) continue;
        points.add(_point(
          type: MeasurementType.meteorology,
          meteorology: meteo,
          ocrJson: groupOcrJson(entry.value),
          latitude: fix.latitude,
          longitude: fix.longitude,
          accuracy: fix.accuracy,
          now: now,
          instrumentId: entry.key,
        ));
      }
      for (final entry in gasGroups.entries) {
        final inst = entry.value.first.$1.source.instrument;
        final fix = fixFor(inst);
        if (fix == null) {
          _noPosition(loc, inst.name);
          continue;
        }
        final gases = _gasesFrom(entry.value);
        if (gases.isEmpty) continue;
        points.add(_point(
          type: MeasurementType.gasMeasurement,
          gases: gases,
          ocrJson: groupOcrJson(entry.value),
          latitude: fix.latitude,
          longitude: fix.longitude,
          accuracy: fix.accuracy,
          now: now,
          instrumentId: entry.key,
        ));
      }

      for (final p in points) {
        await DatabaseHelper.instance.insertMeasurementPoint(p);
      }

      // Küszöb: a sugárzási pontokra, típusonként.
      await _haptics(readings);

      _capturedCount += points.length + averaged;
      if (points.isNotEmpty) _positionIssue = null;
      if (mounted) setState(() {});
    } finally {
      _busy = false;
      _drainOcrQueue();
    }
  }

  /// A csatorna GPS-t kérjen-e ezen a körön: a GPS-es műszer első csatornája.
  bool _isGpsCarrier(_ActiveSource a) {
    final inst = a.source.instrument;
    final needsGps =
        _positionOf(inst).source == AutoLogPositionSource.modbus ||
            identical(inst, _triggerInstrument);
    if (!needsGps) return false;
    for (final o in _active) {
      if (identical(o.source.instrument, inst)) return identical(o, a);
    }
    return false;
  }

  (IconData, Color) _eventLook(_EventKind k) => switch (k) {
        _EventKind.alarm => (Icons.notifications_active, LevelColors.alarm),
        _EventKind.warning => (Icons.warning_amber_rounded, const Color(0xFFB08A00)),
        _EventKind.normal => (Icons.check_circle_outline, const Color(0xFF2E7D32)),
        _EventKind.error => (Icons.error_outline, LevelColors.alarm),
        _EventKind.recovered => (Icons.link, const Color(0xFF2E7D32)),
        _EventKind.network => (Icons.wifi, Colors.blueGrey),
        _EventKind.start => (Icons.play_arrow, Colors.blueGrey),
        _EventKind.stop => (Icons.stop, Colors.blueGrey),
        _EventKind.average => (Icons.functions, const Color(0xFF00796B)),
      };

  String _eventTime(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}:'
      '${t.second.toString().padLeft(2, '0')}';

  /// Az eseménylista szövegként, időrendben (a legrégebbi elöl).
  String _eventsText(AppLocalizations loc) {
    String day(DateTime t) =>
        '${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';
    final b = StringBuffer('${loc.autoLogEventsFileTitle}\n');
    for (final e in _events.reversed) {
      b.writeln('${day(e.at)} ${_eventTime(e.at)}  ${e.text}');
    }
    return b.toString();
  }

  Future<void> _copyEvents(AppLocalizations loc) async {
    await Clipboard.setData(ClipboardData(text: _eventsText(loc)));
    _showError(loc.autoLogEventsCopied);
  }

  /// Szövegfájlként csatolva megosztja (e-mail, üzenet, mentés fájlba).
  Future<void> _shareEvents(AppLocalizations loc, BuildContext buttonContext) async {
    final box = buttonContext.findRenderObject() as RenderBox?;
    try {
      final t = DateTime.now();
      String two(int v) => v.toString().padLeft(2, '0');
      final name = 'RadRecon_events_${t.year}${two(t.month)}${two(t.day)}-'
          '${two(t.hour)}${two(t.minute)}${two(t.second)}.txt';
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/$name');
      await file.writeAsString(_eventsText(loc));
      await SharePlus.instance.share(ShareParams(
        files: [XFile(file.path, mimeType: 'text/plain')],
        subject: loc.autoLogEventsFileTitle,
        sharePositionOrigin:
            box == null ? null : box.localToGlobal(Offset.zero) & box.size,
      ));
    } catch (e) {
      _showError(loc.exportErrorMessage('$e'));
    }
  }

  Widget _buildEventsCard(AppLocalizations loc) {
    final shown = _showAllEvents ? _events : _events.take(8).toList();
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(loc.autoLogEventsTitle,
                      style: Theme.of(context).textTheme.titleSmall),
                ),
                IconButton(
                  tooltip: loc.autoLogEventsCopy,
                  icon: const Icon(Icons.copy),
                  onPressed: () => _copyEvents(loc),
                ),
                Builder(
                  builder: (buttonContext) => IconButton(
                    tooltip: loc.autoLogEventsShare,
                    icon: const Icon(Icons.share),
                    onPressed: () => _shareEvents(loc, buttonContext),
                  ),
                ),
                IconButton(
                  tooltip: loc.autoLogEventsClear,
                  icon: const Icon(Icons.delete_sweep_outlined),
                  onPressed: () => setState(_events.clear),
                ),
              ],
            ),
            for (final e in shown)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(_eventLook(e.kind).$1, size: 18, color: _eventLook(e.kind).$2),
                    const SizedBox(width: 8),
                    Text(
                      _eventTime(e.at),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(e.text)),
                  ],
                ),
              ),
            if (_events.length > 8)
              TextButton(
                onPressed: () => setState(() => _showAllEvents = !_showAllEvents),
                child: Text(_showAllEvents
                    ? loc.autoLogEventsShowLess
                    : loc.autoLogEventsShowAll(_events.length)),
              ),
          ],
        ),
      ),
    );
  }

  /// A teljes képernyős műszer tartalma (élő adatokkal).
  Widget _buildPanel(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final src = _chartSrc;
    if (src == null) return const SizedBox.shrink();
    final state = _displayState;
    final last = _events.isEmpty ? null : _events.first;
    return InstrumentPanel(
      title: _chartChannelLabel(context, loc, src),
      readouts: [
        for (final s in _readoutSources)
          InstrumentReadout(
            text: (_series[s]?.isNotEmpty ?? false)
                ? _formatReading(context, _series[s]!.last.value)
                : '–',
            unit: s.channel.type.defaultUnit,
            state: _stateOf(s),
          ),
      ],
      samples: _lastSamples(AutoLogChartController.points.value),
      unit: _chartUnit,
      warning: _warning,
      alarm: _threshold,
      state: state,
      running: _isRunning,
      statusText: switch (state) {
        LevelState.alarm => loc.autoLogAlarmExceeded,
        LevelState.warning => loc.autoLogWarningExceeded,
        LevelState.normal => _isRunning ? loc.autoLogStatusMeasuring : loc.autoLogStatusStopped,
      },
      nowLabel: loc.autoLogChartNow,
      footer: last == null ? null : '${_eventTime(last.at)}  ${last.text}',
    );
  }

  void _openFullScreen() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _InstrumentFullScreen(
          listenable: Listenable.merge([_tick, AutoLogChartController.points]),
          builder: _buildPanel,
        ),
      ),
    );
  }

  Future<void> _closeSessions() async {
    final actives = _active;
    _active = [];
    for (final a in actives) {
      await a.session.close();
    }
  }

  Future<void> _stop() async {
    _timer?.cancel();
    _timer = null;
    _doseTimer?.cancel();
    _doseTimer = null;
    if (_averaging && mounted) {
      // A félbehagyott ablak átlaga is megmarad, ha van elég leolvasás.
      for (var i = 0; i < 150 && _busy; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      if (mounted) {
        _capturedCount += await _flushAverage(AppLocalizations.of(context)!, null, partial: true);
      }
    }
    await _positionSub?.cancel();
    _positionSub = null;
    await _ocrSub?.cancel();
    _ocrSub = null;
    _ocrQueue.clear();
    _flushOcrProfile();
    await _closeSessions();
    unawaited(NetworkHold.hold(false));
    // A kijelzőkön ne maradjon régi érték.
    unawaited(MeasurementDisplayService.instance.clearMeasurement());
    unawaited(HardwareButtonController.applyScreenWake());
    if (mounted) {
      final loc = AppLocalizations.of(context)!;
      setState(() {
        _isRunning = false;
        MeasurementDisplayService.instance.holdInBackground = false;
        _event(_EventKind.stop, loc.autoLogEventStop(_capturedCount));
      });
    }

    final (count, dose) = await _persistDose();
    if (!mounted || count == null) return;
    final loc = AppLocalizations.of(context)!;
    _showError(count < 0
        ? loc.autoLogDoseNoPersons(formatDose(context, dose))
        : loc.autoLogDoseSaved(count, formatDose(context, dose)));
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  /// „Mindig leáll” háttér-beállításnál a mérés háttérbe kerüléskor leáll.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused &&
        _isRunning &&
        BackgroundModeController.mode.value == BackgroundMode.alwaysStop) {
      unawaited(_stop());
    }
  }

  /// Bluetooth-gomb: automatikus rögzítés indítása vagy leállítása.
  bool _onButtonCommand(ButtonCommand command) {
    if (!mounted || command != ButtonCommand.toggleAutoLog) return false;
    if (_isRunning) {
      unawaited(_stop());
    } else {
      unawaited(_start());
    }
    return true;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    HardwareButtons.unregister(_buttonHandler);
    _timer?.cancel();
    _doseTimer?.cancel();
    // Ha a képernyőt a felhasználó leállítás nélkül hagyja el, a már
    // összegzett dózis akkor sem veszhet el.
    if (_isRunning) {
      MeasurementDisplayService.instance.holdInBackground = false;
      unawaited(_persistDose());
      unawaited(NetworkHold.hold(false));
      unawaited(MeasurementDisplayService.instance.clearMeasurement());
    }
    _tick.dispose();
    _positionSub?.cancel();
    _ocrSub?.cancel();
    _flushOcrProfile();
    for (final a in _active) {
      unawaited(a.session.close());
    }
    unawaited(HardwareButtonController.applyScreenWake());
    _intervalCtrl.dispose();
    _distanceCtrl.dispose();
    _avgSecondsCtrl.dispose();
    _avgTargetCtrl.dispose();
    _avgMaxCtrl.dispose();
    super.dispose();
  }

  List<Widget> _buildAveragingOptions(AppLocalizations loc) {
    final enabled = !_isRunning;
    return [
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: _avgOn,
        onChanged: enabled ? (v) => setState(() => _avgOn = v) : null,
        title: Text(loc.autoLogAvgSwitch),
        subtitle: Text(loc.autoLogAvgSwitchHint),
      ),
      if (_avgOn) ...[
        SegmentedButton<_AvgEnd>(
          segments: [
            ButtonSegment(
              value: _AvgEnd.fixedTime,
              label: Text(loc.autoLogAvgFixed),
              icon: const Icon(Icons.timer_outlined),
            ),
            ButtonSegment(
              value: _AvgEnd.precision,
              label: Text(loc.autoLogAvgPrecision),
              icon: const Icon(Icons.track_changes),
            ),
          ],
          selected: {_avgEnd},
          onSelectionChanged: enabled ? (s) => setState(() => _avgEnd = s.first) : null,
        ),
        const SizedBox(height: 8),
        if (_avgEnd == _AvgEnd.fixedTime)
          TextField(
            controller: _avgSecondsCtrl,
            enabled: enabled,
            decoration: InputDecoration(labelText: loc.autoLogAvgSecondsLabel),
            keyboardType: TextInputType.number,
          )
        else
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _avgTargetCtrl,
                  enabled: enabled,
                  decoration: InputDecoration(labelText: loc.autoLogAvgTargetLabel),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _avgMaxCtrl,
                  enabled: enabled,
                  decoration: InputDecoration(labelText: loc.autoLogAvgMaxLabel),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
      ],
    ];
  }

  /// Futás közben: az ablak állása, a bizonytalanság és a figyelmeztetés.
  Widget _buildAveragingStatus(AppLocalizations loc) {
    final start = _avgStart;
    final elapsed = start == null ? 0 : DateTime.now().difference(start).inSeconds;
    final src = _chartSrc;
    final values = src == null ? null : _avgValues[src];
    final a = values == null ? null : averageReadings(values);
    final rel = a?.relativeExpanded();
    final total = _avgEnd == _AvgEnd.fixedTime ? _avgSeconds : _avgMax;
    final progress = _avgEnd == _AvgEnd.fixedTime
        ? (elapsed / _avgSeconds).clamp(0.0, 1.0)
        : (rel == null ? 0.0 : (_avgTarget / rel).clamp(0.0, 1.0));
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.do_not_step, size: 18, color: scheme.tertiary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  loc.autoLogAvgStayStill,
                  style: TextStyle(color: scheme.tertiary, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(value: progress.toDouble()),
          const SizedBox(height: 4),
          Text(loc.autoLogAvgProgress(elapsed, total, a?.n ?? 0)),
          Text(rel == null
              ? loc.autoLogAvgUncertaintyPending
              : loc.autoLogAvgUncertainty(QuantityField.formatNumber(
                  double.parse((rel * 100).toStringAsPrecision(2))))),
        ],
      ),
    );
  }

  Timer? _ocrSaveTimer;
  OcrProfile? _ocrUnsaved;

  /// Futás közben igazított terület: a húzás végén mentődik.
  void _ocrProfileChanged(_Source source, OcrProfile p) {
    source.ocr = p;
    _ocrUnsaved = p;
    _ocrSaveTimer?.cancel();
    _ocrSaveTimer = Timer(const Duration(milliseconds: 600), _flushOcrProfile);
  }

  void _flushOcrProfile() {
    _ocrSaveTimer?.cancel();
    _ocrSaveTimer = null;
    final p = _ocrUnsaved;
    _ocrUnsaved = null;
    if (p == null) return;
    unawaited(p.id == null
        ? OcrGenericProfile.save(p)
        : DatabaseHelper.instance.saveOcrProfile(p));
  }

  /// Futó kamerás leolvasás: élő kép, állapot, szünet, igazítás, javítás.
  Widget _buildCameraCard(
      AppLocalizations loc, _ActiveSource active, OcrCameraSession session) {
    final source = active.source;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_chartChannelLabel(context, loc, source),
                style: Theme.of(context).textTheme.titleSmall),
            Text(
              '${loc.ocrAcquisitionMode}: ${ocrAcquisitionLabel(loc, _ocrModeOf(source))}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 260,
              width: double.infinity,
              child: OcrCameraView(session: session),
            ),
            const SizedBox(height: 8),
            OcrStatusCard(
              session: session,
              onCorrect: () => unawaited(correctAndSubmit(context, session)),
            ),
            Row(
              children: [
                Expanded(
                  child: ListenableBuilder(
                    listenable: session,
                    builder: (context, _) => OutlinedButton.icon(
                      onPressed: () => session.setPaused(!session.isPaused),
                      icon: Icon(
                          session.isPaused ? Icons.play_arrow : Icons.pause),
                      label: Text(
                          session.isPaused ? loc.ocrResume : loc.ocrPause),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => OcrAimScreen(
                          session: session,
                          onProfileChanged: (p) =>
                              _ocrProfileChanged(source, p),
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.crop_free),
                    label: Text(loc.ocrAim),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoseSourcePicker(AppLocalizations loc) {
    final sources = _doseSources;
    final current =
        sources.contains(_doseChoice) ? _doseChoice! : sources.first;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<_Source>(
        key: ValueKey<Object>(current),
        initialValue: current,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: loc.autoLogDoseSourceLabel,
          helperText: loc.autoLogDoseSourceHelper,
          isDense: true,
        ),
        items: [
          for (final s in sources)
            DropdownMenuItem(
              value: s,
              child: Text(_chartChannelLabel(context, loc, s)),
            ),
        ],
        onChanged:
            _isRunning ? null : (v) => setState(() => _doseChoice = v),
      ),
    );
  }

  Widget _buildPositionCard(AppLocalizations loc, List<_Source> selected) {
    final theme = Theme.of(context);
    final instruments = <Instrument>[];
    for (final s in selected) {
      if (!instruments.any((i) => identical(i, s.instrument))) {
        instruments.add(s.instrument);
      }
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(loc.autoLogPositionTitle, style: theme.textTheme.titleSmall),
            const SizedBox(height: 4),
            Text(loc.autoLogPositionHelper, style: theme.textTheme.bodySmall),
            for (final i in instruments) _positionRow(loc, i),
          ],
        ),
      ),
    );
  }

  Widget _positionRow(AppLocalizations loc, Instrument i) {
    final p = _positionOf(i);
    final sep = decimalSeparatorFor(
      DecimalSeparatorController.current,
      loc.protoDecimalSep,
    );
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(i.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          // Műszerhez nem kötött kamerás profil: nincs hova menteni mást.
          if (i.id == null)
            Text(loc.autoLogPositionPhone, style: theme.textTheme.bodySmall)
          else
          DropdownButtonFormField<AutoLogPositionSource>(
            key: ValueKey('pos-${i.id}-${p.source.name}'),
            initialValue: p.source,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: loc.autoLogPositionSourceLabel,
              isDense: true,
            ),
            items: [
              DropdownMenuItem(
                value: AutoLogPositionSource.phone,
                child: Text(loc.autoLogPositionPhone),
              ),
              DropdownMenuItem(
                value: AutoLogPositionSource.fixed,
                child: Text(loc.autoLogPositionFixed),
              ),
              if (i.isModbusGpsEnabled)
                DropdownMenuItem(
                  value: AutoLogPositionSource.modbus,
                  child: Text(loc.autoLogPositionModbus),
                ),
            ],
            onChanged: _isRunning
                ? null
                : (v) {
                    if (v != null) unawaited(_setPositionSource(i, v));
                  },
          ),
          if (p.source == AutoLogPositionSource.fixed)
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  p.hasFixed
                      ? '${_fmtCoord(p.latitude!, sep)}, '
                          '${_fmtCoord(p.longitude!, sep)}'
                      : loc.autoLogPositionFixedNotSet,
                  style: theme.textTheme.bodySmall,
                ),
                TextButton.icon(
                  onPressed: _isRunning ? null : () => _pickFixedOnMap(i),
                  icon: const Icon(Icons.map),
                  label: Text(loc.autoLogPositionPickMap),
                ),
                TextButton.icon(
                  onPressed: _isRunning ? null : () => _typeFixed(i),
                  icon: const Icon(Icons.edit),
                  label: Text(loc.autoLogPositionType),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _fmtCoord(double v, String sep) =>
      v.toStringAsFixed(6).replaceAll('.', sep);

  Future<void> _setPositionSource(
      Instrument i, AutoLogPositionSource src) async {
    final current = _positionOf(i);
    await _savePosition(i, src, current.latitude, current.longitude);
  }

  Future<void> _savePosition(
    Instrument i,
    AutoLogPositionSource src,
    double? lat,
    double? lon,
  ) async {
    final id = i.id;
    if (id == null) return;
    await DatabaseHelper.instance.setAutoLogPosition(id, src, lat, lon);
    if (!mounted) return;
    setState(() {
      _positions[id] =
          _InstrumentPosition(src, latitude: lat, longitude: lon);
    });
  }

  Future<void> _pickFixedOnMap(Instrument i) async {
    final p = _positionOf(i);
    final pos = _currentPosition;
    final ll.LatLng initial;
    if (p.hasFixed) {
      initial = ll.LatLng(p.latitude!, p.longitude!);
    } else if (pos != null) {
      initial = ll.LatLng(pos.latitude, pos.longitude);
    } else {
      initial = const ll.LatLng(47.4979, 19.0402); // Budapest, ha nincs helyzet
    }
    final picked = await Navigator.of(context).push<ll.LatLng>(
      MaterialPageRoute(
        builder: (_) => MapPointPickerScreen(initialCenter: initial),
      ),
    );
    if (picked == null) return;
    await _savePosition(
      i,
      AutoLogPositionSource.fixed,
      picked.latitude,
      picked.longitude,
    );
  }

  Future<void> _typeFixed(Instrument i) async {
    final p = _positionOf(i);
    final result = await showDialog<(double, double)>(
      context: context,
      builder: (_) => _CoordinateDialog(
        latitude: p.latitude,
        longitude: p.longitude,
      ),
    );
    if (result == null) return;
    await _savePosition(
        i, AutoLogPositionSource.fixed, result.$1, result.$2);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final selected = _selectedSources;
    final hasDose =
        selected.any((s) => s.channel.type == MeasurementType.doseRate);
    final camera = _isRunning ? _camera : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.autoLogMenuItem),
        // Szövegbevitelnél a billentyűzet az alsó sávot eltakarja.
        actions: [
          IconButton(
            icon: const Icon(Icons.fullscreen),
            tooltip: loc.navFullScreen,
            onPressed: _chartSrc == null ? null : _openFullScreen,
          ),
          if (_isRunning)
            IconButton(
              icon: const Icon(Icons.stop_circle),
              color: LevelColors.alarm,
              tooltip: loc.stopButton,
              onPressed: _stop,
            )
          else
            IconButton(
              icon: const Icon(Icons.play_circle),
              tooltip: loc.startButton,
              onPressed: _starting || selected.isEmpty ? null : _start,
            ),
        ],
      ),
      // A mérés indítása és leállítása mindig kéznél van, görgetés nélkül.
      bottomNavigationBar: BottomActionBar(actions: [
        if (_isRunning)
          BottomAction(
            icon: Icons.stop_circle,
            label: loc.stopButton,
            color: LevelColors.alarm,
            onTap: _stop,
          )
        else
          BottomAction(
            icon: Icons.play_circle,
            label: _starting ? loc.connectingLabel : loc.startButton,
            color: Theme.of(context).colorScheme.primary,
            onTap: _starting || selected.isEmpty ? null : _start,
          ),
        BottomAction(
          icon: Icons.fullscreen,
          label: loc.navFullScreen,
          onTap: _chartSrc == null ? null : _openFullScreen,
        ),
        BottomAction(
          icon: Icons.connected_tv,
          label: loc.navExtDisplays,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ExternalDisplayScreen()),
          ),
        ),
        // Futás közben nem nyitható meg: a visszatéréskor újratöltött
        // műszerlista lecserélné a futó lekérdezés csatornáit.
        BottomAction(
          icon: Icons.sensors,
          label: loc.instrumentsTooltip,
          onTap: _isRunning || _starting ? null : _openInstruments,
        ),
      ]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                loc.autoLogDisclaimer,
                style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 13),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (camera != null) ...[
            _buildCameraCard(loc, camera.$1, camera.$2),
            const SizedBox(height: 16),
          ],
          if (_sources.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(loc.noModbusInstrumentMessage),
              ),
            )
          else ...[
            Text(
              loc.autoLogSourcesTitle,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              loc.autoLogSourcesHelper,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            for (final s in _sources)
              CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: s.selected,
                onChanged: _isRunning
                    ? null
                    : (v) => setState(() {
                          // Egy kamera van: egyszerre egy kijelzőt olvashat.
                          if (v == true && s.ocr != null) {
                            for (final o in _sources) {
                              if (o.ocr != null) o.selected = false;
                            }
                          }
                          s.selected = v ?? false;
                        }),
                title: Text(s.ocr?.name ?? s.instrument.name),
                subtitle: Text(
                  '${modbusChannelLabel(loc, s.channel, s.channel.type.label(context))}'
                  ' (${s.channel.unit})'
                  '${s.ocr == null ? '' : ' · ${ocrAcquisitionLabel(loc, s.ocr!.acquisitionMode)}'}',
                ),
                secondary: s.ocr == null
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.photo_camera_outlined),
                        tooltip: loc.ocrTabSettings,
                        onPressed: _isRunning || _starting
                            ? null
                            : () => _editOcr(s.ocr),
                      ),
              ),
            if (isOcrSupported)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed:
                      _isRunning || _starting ? null : () => _editOcr(null),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(loc.ocrProfiles),
                ),
              ),
            if (!hasDose)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  loc.autoLogDoseOnlyDoseRate,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            if (_doseSources.length > 1) _buildDoseSourcePicker(loc),
            if (selected.isNotEmpty) _buildPositionCard(loc, selected),
            const SizedBox(height: 16),
            SegmentedButton<_TriggerMode>(
              segments: [
                ButtonSegment(
                  value: _TriggerMode.time,
                  label: Text(loc.triggerModeTime),
                  icon: const Icon(Icons.timer_outlined),
                ),
                ButtonSegment(
                  value: _TriggerMode.distance,
                  label: Text(loc.triggerModeDistance),
                  icon: const Icon(Icons.straighten),
                ),
              ],
              selected: {_mode},
              onSelectionChanged: _isRunning
                  ? null
                  : (s) => setState(() => _mode = s.first),
            ),
            const SizedBox(height: 12),
            if (_mode == _TriggerMode.time) ...[
              TextField(
                controller: _intervalCtrl,
                enabled: !_isRunning,
                decoration: InputDecoration(
                  labelText: loc.intervalSecondsLabel,
                ),
                keyboardType: TextInputType.number,
              ),
              ..._buildAveragingOptions(loc),
            ] else
              IgnorePointer(
                ignoring: _isRunning,
                child: Opacity(
                  opacity: _isRunning ? 0.5 : 1,
                  child: QuantityField<DistanceUnit>(
                    controller: _distanceCtrl,
                    label: loc.distanceIntervalPlainLabel,
                    units: DistanceUnit.values,
                    unit: _distanceUnit,
                    onUnitChanged: (u) => setState(() => _distanceUnit = u),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            if (_isRunning)
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: LevelColors.alarm,
                  foregroundColor: Colors.white,
                ),
                onPressed: _stop,
                icon: const Icon(Icons.stop_circle),
                label: Text(loc.stopButton),
              )
            else
              FilledButton.icon(
                onPressed: _starting || selected.isEmpty ? null : _start,
                icon: const Icon(Icons.play_circle),
                label: Text(_starting ? loc.connectingLabel : loc.startButton),
              ),
            const SizedBox(height: 24),
            if (_chartSrc != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(loc.autoLogChartTitle,
                                style: Theme.of(context).textTheme.titleSmall),
                          ),
                          IconButton(
                            tooltip: loc.autoLogChartResetTooltip,
                            icon: const Icon(Icons.restart_alt),
                            onPressed: _resetChart,
                          ),
                        ],
                      ),
                      if (_selectedSources.length > 1) ...[
                        const SizedBox(height: 4),
                        DropdownButtonFormField<_Source>(
                          key: ValueKey(_chartSrc),
                          initialValue: _chartSrc,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: loc.autoLogChartSourceLabel,
                          ),
                          items: [
                            for (final s in _selectedSources)
                              DropdownMenuItem<_Source>(
                                value: s,
                                child: Text(
                                  _chartChannelLabel(context, loc, s),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (s) {
                            if (s != null) _selectChartSource(s);
                          },
                        ),
                      ],
                      const SizedBox(height: 8),
                      ValueListenableBuilder<int>(
                        valueListenable: AutoLogChartController.points,
                        builder: (context, limit, _) {
                          final state = _displayState;
                          return InstrumentDisplay(
                            title: _chartChannelLabel(context, loc, _chartSrc!),
                            readouts: [
                              for (final s in _readoutSources)
                                InstrumentReadout(
                                  text: (_series[s]?.isNotEmpty ?? false)
                                      ? _formatReading(context, _series[s]!.last.value)
                                      : '–',
                                  unit: s.channel.type.defaultUnit,
                                  state: _stateOf(s),
                                ),
                            ],
                            samples: _lastSamples(limit),
                            unit: _chartUnit,
                            warning: _warning,
                            alarm: _threshold,
                            state: state,
                            statusText: switch (state) {
                              LevelState.alarm => loc.autoLogAlarmExceeded,
                              LevelState.warning => loc.autoLogWarningExceeded,
                              LevelState.normal => _isRunning
                                  ? loc.autoLogStatusMeasuring
                                  : loc.autoLogStatusStopped,
                            },
                            nowLabel: loc.autoLogChartNow,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            if (_chartSrc != null) const SizedBox(height: 16),
            if (_isRunning || _capturedCount > 0 || _errorCount > 0)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (_isRunning)
                            const Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          Text(
                            _isRunning ? loc.loggingRunningLabel : loc.loggingStoppedLabel,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(loc.capturedPointsLabel(_capturedCount)),
                      if (_isRunning && _averaging) _buildAveragingStatus(loc),
                      for (final s in _doseSources) ...[
                        if (_doses[s]?.hasData ?? false)
                          Text(
                            loc.autoLogDoseSourceLine(
                                  _chartChannelLabel(context, loc, s),
                                  formatDose(context, _doses[s]!.doseMicroSv),
                                ) +
                                (s == _doseSrc ? loc.autoLogDoseSavedMark : ''),
                          ),
                        if ((_doses[s]?.gapCount ?? 0) > 0)
                          Text(
                            '${_chartChannelLabel(context, loc, s)}: '
                            '${loc.autoLogDoseGaps(_doses[s]!.gapCount)}',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.error),
                          ),
                      ],
                      if (_positionIssue != null)
                        Text(
                          _positionIssue!,
                          style: TextStyle(color: Theme.of(context).colorScheme.error),
                        ),
                      if (_errorCount > 0)
                        Text(
                          loc.failedReadingsLabel(_errorCount) +
                              (_lastError != null
                                  ? loc.lastErrorSuffix(_lastError!)
                                  : ''),
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.error),
                        ),
                    ],
                  ),
                ),
              ),
            if (_events.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildEventsCard(loc),
            ],
          ],
        ],
      ),
    );
  }
}

/// Fix koordináta beírása. A pont és a tizedesvessző is jó.
class _CoordinateDialog extends StatefulWidget {
  const _CoordinateDialog({this.latitude, this.longitude});

  final double? latitude;
  final double? longitude;

  @override
  State<_CoordinateDialog> createState() => _CoordinateDialogState();
}

class _CoordinateDialogState extends State<_CoordinateDialog> {
  late final TextEditingController _lat;
  late final TextEditingController _lon;
  bool _invalid = false;

  @override
  void initState() {
    super.initState();
    _lat = TextEditingController(
      text: widget.latitude?.toStringAsFixed(6) ?? '',
    );
    _lon = TextEditingController(
      text: widget.longitude?.toStringAsFixed(6) ?? '',
    );
  }

  @override
  void dispose() {
    _lat.dispose();
    _lon.dispose();
    super.dispose();
  }

  void _save() {
    final lat = parseDecimal(_lat.text);
    final lon = parseDecimal(_lon.text);
    if (lat == null ||
        lon == null ||
        lat < -90 ||
        lat > 90 ||
        lon < -180 ||
        lon > 180) {
      setState(() => _invalid = true);
      return;
    }
    Navigator.of(context).pop((lat, lon));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    const numberKeyboard = TextInputType.numberWithOptions(
      decimal: true,
      signed: true,
    );
    return AlertDialog(
      title: Text(loc.autoLogCoordinatesTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _lat,
            keyboardType: numberKeyboard,
            decoration: InputDecoration(labelText: loc.autoLogLatLabel),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _lon,
            keyboardType: numberKeyboard,
            decoration: InputDecoration(labelText: loc.autoLogLonLabel),
          ),
          if (_invalid)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                loc.autoLogCoordinatesInvalid,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(loc.cancelButton),
        ),
        FilledButton(onPressed: _save, child: Text(loc.saveButton)),
      ],
    );
  }
}


/// Teljes képernyős műszer üzemmód: csak a kijelző látszik, a rendszer sávjai
/// elrejtve. Az adatok a futó automatikus mérésből jönnek, a mérés a háttérben
/// (ezen a képernyőn maradva) tovább fut.
class _InstrumentFullScreen extends StatefulWidget {
  const _InstrumentFullScreen({required this.listenable, required this.builder});

  final Listenable listenable;
  final WidgetBuilder builder;

  @override
  State<_InstrumentFullScreen> createState() => _InstrumentFullScreenState();
}

class _InstrumentFullScreenState extends State<_InstrumentFullScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F0E),
      body: Stack(
        children: [
          Positioned.fill(
            child: ListenableBuilder(
              listenable: widget.listenable,
              builder: (context, _) => widget.builder(context),
            ),
          ),
          Positioned(
            right: 4,
            bottom: 4,
            child: SafeArea(
              child: IconButton(
                tooltip: loc.autoLogFullScreenExit,
                icon: const Icon(Icons.fullscreen_exit, color: Colors.white54),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
