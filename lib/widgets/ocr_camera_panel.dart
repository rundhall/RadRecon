import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/gestures.dart' show DragStartBehavior;
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/ocr_labels.dart';
import '../models/ocr_profile.dart';
import '../services/number_input.dart';
import '../services/ocr/gray_image.dart';
import '../services/ocr/ocr_camera_session.dart';
import '../services/ocr/ocr_hint.dart';
import '../services/ocr/ocr_parser.dart';
import '../services/ocr/ocr_units.dart';
import 'quantity_field.dart';

/// A leolvasás állapotának színe és ikonja.
(IconData, Color) ocrStatusLook(OcrStatus status) => switch (status) {
      OcrStatus.stable => (Icons.check_circle, const Color(0xFF2E7D32)),
      OcrStatus.confirming => (Icons.hourglass_top, const Color(0xFF1565C0)),
      OcrStatus.starting ||
      OcrStatus.searching =>
        (Icons.search, Colors.blueGrey),
      OcrStatus.paused => (Icons.pause_circle, Colors.blueGrey),
      OcrStatus.uncertain => (Icons.help, const Color(0xFFB08A00)),
      OcrStatus.unknownUnit => (Icons.straighten, const Color(0xFFB08A00)),
      OcrStatus.invalid ||
      OcrStatus.cameraError ||
      OcrStatus.engineError =>
        (Icons.error, const Color(0xFFC62828)),
    };

/// Élő kamerakép a kijelölt területekkel. [onRoiChanged] nélkül a területek
/// csak látszanak; ha adott, húzással mozgathatók és méretezhetők.
class OcrCameraView extends StatelessWidget {
  const OcrCameraView({super.key, required this.session, this.onRoiChanged});

  final OcrCameraSession session;
  final void Function(OcrRoi value, OcrRoi unit)? onRoiChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: session,
      builder: (context, _) {
        final controller = session.controller;
        if (controller == null || !controller.value.isInitialized) {
          return ColoredBox(
            color: Colors.black,
            child: Center(
              child: session.status == OcrStatus.cameraError
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            loc.cameraUnavailableError,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          OutlinedButton(
                            onPressed: session.retryCamera,
                            child: Text(loc.ocrRetry),
                          ),
                        ],
                      ),
                    )
                  : const CircularProgressIndicator(),
            ),
          );
        }
        final p = session.profile;
        return ColoredBox(
          color: Colors.black,
          child: LayoutBuilder(
            builder: (context, box) {
              final (offset, size) = _placeImage(
                box.biggest,
                1 / controller.value.aspectRatio,
                p.unitMode == OcrUnitMode.separate
                    ? [p.valueRoi, p.unitRoi]
                    : [p.valueRoi],
              );
              return ClipRect(
                child: Stack(
                  children: [
                    Positioned(
                      left: offset.dx,
                      top: offset.dy,
                      width: size.width,
                      height: size.height,
                      child: CameraPreview(
                        controller,
                        child: _RoiLayer(
                          profile: p,
                          area: size,
                          onChanged: onRoiChanged,
                          onTap: session.focusAt,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// A kamerakép helye és mérete. Kitölti a felületet, hogy a kijelölt terület
/// minél nagyobb legyen; a túllógó rész levágódik, de a terület mindig
/// látszik. [aspect]: az álló kép szélessége osztva a magasságával.
(Offset, Size) _placeImage(Size box, double aspect, List<OcrRoi> rois) {
  final left = rois.map((r) => r.left).reduce(math.min);
  final top = rois.map((r) => r.top).reduce(math.min);
  final right = rois.map((r) => r.right).reduce(math.max);
  final bottom = rois.map((r) => r.bottom).reduce(math.max);
  final whole = math.min(box.width, box.height * aspect);
  final cover = math.max(box.width, box.height * aspect);
  // Ekkora képen fér még el a terület, körülötte fogásnyi hellyel.
  final fits = math.min(
    box.width * 0.9 / (right - left),
    box.height * 0.75 / (bottom - top) * aspect,
  );
  final width = math.min(cover, math.max(whole, fits));
  final height = width / aspect;
  double shift(double room, double length, double center) => length <= room
      ? (room - length) / 2
      : (room / 2 - center * length).clamp(room - length, 0.0).toDouble();
  return (
    Offset(
      shift(box.width, width, (left + right) / 2),
      shift(box.height, height, (top + bottom) / 2),
    ),
    Size(width, height),
  );
}

/// A kijelölt területek és a mozgatásuk.
///
/// A sarkok közelében fogva méretez, bárhol máshol húzva mozgat, két ujjal
/// nagyít. Nem kell pontosan eltalálni a keretet. A változást csak a húzás
/// végén adja tovább, mert minden módosítás újraindítja a leolvasást.
class _RoiLayer extends StatefulWidget {
  const _RoiLayer({
    required this.profile,
    required this.area,
    required this.onChanged,
    required this.onTap,
  });

  final OcrProfile profile;
  final Size area;
  final void Function(OcrRoi value, OcrRoi unit)? onChanged;
  final ValueChanged<Offset> onTap;

  @override
  State<_RoiLayer> createState() => _RoiLayerState();
}

class _RoiLayerState extends State<_RoiLayer> {
  /// Ilyen közelről még a sarkot fogja meg.
  static const _reach = 44.0;

  Offset? _down;
  Offset _from = Offset.zero;
  bool _onUnit = false;
  bool _pinch = false;

  /// Kétujjas nagyítás után a bent maradt ujj már ne húzzon semmit.
  bool _ignore = false;

  /// A megfogott sarok (bal, felső), vagy null, ha az egészet mozgatja.
  (bool, bool)? _corner;
  OcrRoi? _origin;
  OcrRoi? _draft;

  bool get _hasUnit => widget.profile.unitMode == OcrUnitMode.separate;
  OcrRoi get _value =>
      (_onUnit ? null : _draft) ?? widget.profile.valueRoi;
  OcrRoi get _unit => (_onUnit ? _draft : null) ?? widget.profile.unitRoi;

  Rect _rect(OcrRoi r) => Rect.fromLTWH(
        r.left * widget.area.width,
        r.top * widget.area.height,
        r.width * widget.area.width,
        r.height * widget.area.height,
      );

  static double _distance(Rect r, Offset p) => Offset(
        math.max(0, math.max(r.left - p.dx, p.dx - r.right)),
        math.max(0, math.max(r.top - p.dy, p.dy - r.bottom)),
      ).distance;

  static (bool, bool)? _cornerAt(Rect r, Offset p) {
    // A kereten belül kisebb a sarok, hogy kis terület is mozgatható maradjon.
    final reach =
        r.contains(p) ? math.min(_reach, r.shortestSide * 0.4) : _reach;
    (bool, bool)? found;
    var best = reach;
    for (final (corner, at) in [
      ((true, true), r.topLeft),
      ((false, true), r.topRight),
      ((true, false), r.bottomLeft),
      ((false, false), r.bottomRight),
    ]) {
      final d = (at - p).distance;
      if (d <= best) {
        best = d;
        found = corner;
      }
    }
    return found;
  }

  void _start(ScaleStartDetails d) {
    if (_ignore) return;
    final at = _down ?? d.localFocalPoint;
    final value = _rect(widget.profile.valueRoi);
    final unit = _rect(widget.profile.unitRoi);
    final onUnit =
        _hasUnit && _distance(unit, at) < _distance(value, at);
    setState(() {
      _onUnit = onUnit;
      _draft = null;
      _pinch = d.pointerCount > 1;
      _corner = _pinch ? null : _cornerAt(onUnit ? unit : value, at);
      _origin = onUnit ? widget.profile.unitRoi : widget.profile.valueRoi;
      _from = d.localFocalPoint;
    });
  }

  void _update(ScaleUpdateDetails d) {
    final origin = _origin;
    if (origin == null) return;
    final dx = (d.localFocalPoint.dx - _from.dx) / widget.area.width;
    final dy = (d.localFocalPoint.dy - _from.dy) / widget.area.height;
    final corner = _corner;
    setState(() {
      _draft = _pinch
          ? origin.scaled(d.scale).moved(dx, dy)
          : corner == null
              ? origin.moved(dx, dy)
              : origin.withCorner(
                  atLeft: corner.$1, atTop: corner.$2, dx: dx, dy: dy);
    });
  }

  void _end(ScaleEndDetails d) {
    _ignore = _pinch && d.pointerCount == 1;
    final changed = _draft != null;
    final value = _value;
    final unit = _unit;
    setState(() {
      _draft = null;
      _origin = null;
    });
    if (changed) widget.onChanged?.call(value, unit);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final active = widget.onChanged != null;
    return Listener(
      onPointerDown: (e) {
        _down = e.localPosition;
        _ignore = false;
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        dragStartBehavior: DragStartBehavior.down,
        onTapUp: (d) => widget.onTap(Offset(
          (d.localPosition.dx / widget.area.width).clamp(0.0, 1.0),
          (d.localPosition.dy / widget.area.height).clamp(0.0, 1.0),
        )),
        onScaleStart: active ? _start : null,
        onScaleUpdate: active ? _update : null,
        onScaleEnd: active ? _end : null,
        child: CustomPaint(
          size: widget.area,
          painter: _RoiPainter([
            if (_hasUnit)
              (_rect(_unit), Colors.lightBlueAccent, loc.ocrRoiUnit),
            (_rect(_value), Colors.amberAccent, loc.ocrRoiValue),
          ], handles: active),
        ),
      ),
    );
  }
}

class _RoiPainter extends CustomPainter {
  const _RoiPainter(this.boxes, {required this.handles});

  final List<(Rect, Color, String)> boxes;
  final bool handles;

  @override
  void paint(Canvas canvas, Size size) {
    for (final (rect, color, label) in boxes) {
      canvas.drawRect(
        rect,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      // A felirat a keret fölött van, hogy a számból ne takarjon.
      final text = TextPainter(
        text: TextSpan(
          text: ' $label ',
          style: TextStyle(
              color: color, fontSize: 12, backgroundColor: Colors.black54),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      text.paint(
        canvas,
        Offset(rect.left + 14,
            math.max(0, rect.top - text.height - 4)),
      );
      text.dispose();
      if (!handles) continue;
      for (final c in [
        rect.topLeft,
        rect.topRight,
        rect.bottomLeft,
        rect.bottomRight,
      ]) {
        canvas
          ..drawCircle(c, 10, Paint()..color = Colors.black54)
          ..drawCircle(c, 8, Paint()..color = color);
      }
    }
  }

  @override
  bool shouldRepaint(_RoiPainter old) =>
      handles != old.handles || !listEquals(boxes, old.boxes);
}

/// A leolvasás állapota: felismert szám és egység, megbízhatóság, a hiba oka
/// és az a kivágás, amelyet a felismerő ténylegesen lát.
///
/// Minden sornak állandó magassága van, akkor is, ha üres: a tartalom
/// változása így nem méretezi át a kameraképet.
class OcrStatusCard extends StatelessWidget {
  const OcrStatusCard({super.key, required this.session, this.onCorrect});

  final OcrCameraSession session;

  /// Kézi javítás vagy megerősítés; null esetén nincs ilyen gomb.
  final VoidCallback? onCorrect;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final body = theme.textTheme.bodyMedium ?? const TextStyle(fontSize: 14);
    final small = theme.textTheme.bodySmall ?? const TextStyle(fontSize: 12);
    final large =
        theme.textTheme.headlineSmall ?? const TextStyle(fontSize: 24);
    final scaler = MediaQuery.textScalerOf(context);

    // Ennyi sornyi hely az adott betűvel, a rendszer betűméretéhez igazítva.
    double room(TextStyle style, int lines) =>
        scaler.scale(style.fontSize ?? 14) * (style.height ?? 1.4) * lines + 2;

    return ListenableBuilder(
      listenable: session,
      builder: (context, _) {
        final status = session.shownStatus;
        final c = session.shownCandidate;
        final (icon, color) = ocrStatusLook(status);
        final confidence = c?.confidence;
        final number = c == null || c.number.text.isEmpty ? '–' : c.number.text;
        final issue = c == null || c.issue == OcrIssue.none
            ? ''
            : ocrIssueLabel(loc, c.issue);
        final raw = c?.rawText.replaceAll('\n', ' ') ?? '';
        final value = session.seenValue;
        final unit = session.seenUnit;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: math.max(24, room(body, 1)),
              child: Row(
                children: [
                  Icon(icon, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      session.isHeld
                          ? loc.ocrStatusHeld
                          : ocrStatusLabel(loc, status),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body.copyWith(
                          color: color, fontWeight: FontWeight.w600),
                    ),
                  ),
                  if (confidence != null)
                    Text(
                      loc.ocrConfidenceValue((confidence * 100).round()),
                      maxLines: 1,
                      style: body.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: math.max(48, room(large, 1)),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '$number ${c?.unit ?? c?.unitText ?? '?'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: large.copyWith(
                        color: status == OcrStatus.stable ? null : color,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  if (onCorrect != null)
                    TextButton.icon(
                      onPressed: onCorrect,
                      icon: const Icon(Icons.edit),
                      label: Text(loc.ocrCorrect),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: room(body, 2),
              child: Text(
                issue,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: body.copyWith(color: color),
              ),
            ),
            SizedBox(
              height: room(small, 1),
              child: Text(
                raw.isEmpty ? '' : '${loc.ocrRawText}: $raw',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: small,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 40,
              child: value == null
                  ? null
                  : Row(
                      children: [
                        Expanded(flex: 2, child: GrayImageView(image: value)),
                        if (unit != null) ...[
                          const SizedBox(width: 8),
                          Expanded(child: GrayImageView(image: unit)),
                        ],
                      ],
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              loc.ocrVerifyNotice,
              style: small.copyWith(fontStyle: FontStyle.italic),
            ),
          ],
        );
      },
    );
  }
}

/// Szürke kép megjelenítése.
class GrayImageView extends StatefulWidget {
  const GrayImageView({super.key, required this.image});

  final GrayImage image;

  @override
  State<GrayImageView> createState() => _GrayImageViewState();
}

class _GrayImageViewState extends State<GrayImageView> {
  ui.Image? _image;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _decode();
  }

  @override
  void didUpdateWidget(GrayImageView old) {
    super.didUpdateWidget(old);
    if (!identical(old.image, widget.image)) _decode();
  }

  void _decode() {
    final request = ++_request;
    final source = widget.image;
    final rgba = Uint8List(source.pixels.length * 4);
    for (var i = 0; i < source.pixels.length; i++) {
      final v = source.pixels[i];
      rgba[i * 4] = v;
      rgba[i * 4 + 1] = v;
      rgba[i * 4 + 2] = v;
      rgba[i * 4 + 3] = 255;
    }
    ui.decodeImageFromPixels(
      rgba,
      source.width,
      source.height,
      ui.PixelFormat.rgba8888,
      (image) {
        if (!mounted || request != _request) {
          image.dispose();
          return;
        }
        final old = _image;
        setState(() => _image = image);
        old?.dispose();
      },
    );
  }

  @override
  void dispose() {
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RawImage(image: _image, fit: BoxFit.contain, alignment: Alignment.centerLeft);
}

/// Kézi javítás: érték és egység. A megadott párt adja vissza.
Future<(double, String)?> showOcrCorrectionDialog(
  BuildContext context,
  OcrProfile profile,
  OcrCandidate? candidate,
) =>
    showDialog<(double, String)>(
      context: context,
      builder: (_) =>
          _CorrectionDialog(profile: profile, candidate: candidate),
    );

class _CorrectionDialog extends StatefulWidget {
  const _CorrectionDialog({required this.profile, required this.candidate});

  final OcrProfile profile;
  final OcrCandidate? candidate;

  @override
  State<_CorrectionDialog> createState() => _CorrectionDialogState();
}

class _CorrectionDialogState extends State<_CorrectionDialog> {
  late final TextEditingController _value;
  late final List<String> _units;
  String? _unit;
  bool _invalid = false;

  @override
  void initState() {
    super.initState();
    final c = widget.candidate;
    final p = widget.profile;
    final value = c?.number.value;
    _value = TextEditingController(
      text: value == null
          ? c?.number.text ?? ''
          : QuantityField.formatNumber(value),
    );
    // Csak olyan egység választható, amely a profil egységére átváltható.
    _units = [
      for (final u in ocrUnitsFor(p.type, p.quantity))
        if (convertOcrValue(p.type, p.quantity, u, p.unit, 1) != null) u,
    ];
    // Fel nem ismert egységnél a felhasználó választ, az app nem feltételez.
    final unit = c?.unit;
    _unit = unit != null && _units.contains(unit) ? unit : null;
  }

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  void _save() {
    final value = parseDecimal(_value.text);
    final unit = _unit;
    if (value == null || unit == null) {
      setState(() => _invalid = true);
      return;
    }
    Navigator.of(context).pop((value, unit));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final raw = widget.candidate?.rawText ?? '';
    return AlertDialog(
      title: Text(loc.ocrCorrectTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (raw.isNotEmpty) Text('${loc.ocrRawText}: $raw'),
          TextField(
            controller: _value,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(
                decimal: true, signed: true),
            decoration: InputDecoration(labelText: loc.ocrRoiValue),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _unit,
            isExpanded: true,
            decoration: InputDecoration(labelText: loc.ocrRoiUnit),
            items: [
              for (final u in _units) DropdownMenuItem(value: u, child: Text(u)),
            ],
            onChanged: (u) => setState(() => _unit = u),
          ),
          if (_invalid)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                loc.ocrCorrectInvalid,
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
        FilledButton(onPressed: _save, child: Text(loc.okButton)),
      ],
    );
  }
}

/// Teljes célzó felület: nagy kamerakép, állapot és vezérlők. A szerkesztő, az
/// egyszeri leolvasás és a futó mérés ugyanezt használja.
class OcrAimPanel extends StatelessWidget {
  const OcrAimPanel({
    super.key,
    required this.session,
    required this.onRoiChanged,
    this.onCorrect,
    this.onTryOther,
  });

  final OcrCameraSession session;
  final void Function(OcrRoi value, OcrRoi unit) onRoiChanged;
  final VoidCallback? onCorrect;

  /// Váltás a másik felismerőre; akkor kínálja fel, ha nem jön össze érték.
  final VoidCallback? onTryOther;

  /// Melyik felismerő fut, és miről váltott; koppintásra a másikra vált. Ha
  /// nem jön össze érték, ugyanitt kiemelve ajánlja a másikat.
  Widget _methodButton(AppLocalizations loc) {
    final method = session.profile.method;
    final from = session.switchedFrom;
    if (onTryOther != null &&
        session.isStruggling &&
        OcrHint.enabled.value) {
      return FilledButton.icon(
        onPressed: onTryOther,
        icon: const Icon(Icons.swap_horiz),
        label: Text(
          '${loc.ocrTryOther}: ${ocrMethodLabel(loc, method.other)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }
    final now = ocrMethodLabel(loc, method);
    return TextButton.icon(
      onPressed: onTryOther,
      icon: const Icon(Icons.swap_horiz),
      label: Text(
        from == null ? now : '${ocrMethodLabel(loc, from)} → $now',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        Expanded(
          child: OcrCameraView(session: session, onRoiChanged: onRoiChanged),
        ),
        // A kép alatt, állandó magasságú sorban, hogy a képből ne takarjon.
        SizedBox(
          height: 48,
          child: Padding(
            padding: const EdgeInsets.only(left: 8, right: 4),
            child: ListenableBuilder(
              listenable: Listenable.merge([session, OcrHint.enabled]),
              builder: (context, _) => Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: _methodButton(loc),
                    ),
                  ),
                  IconButton(
                    tooltip: loc.ocrTorch,
                    onPressed: session.controller == null
                        ? null
                        : () => unawaited(session.toggleTorch()),
                    icon: Icon(session.torchOn
                        ? Icons.flashlight_off
                        : Icons.flashlight_on),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: OcrStatusCard(session: session, onCorrect: onCorrect),
        ),
      ],
    );
  }
}
