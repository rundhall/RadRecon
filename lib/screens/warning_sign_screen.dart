import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/display/led_sign.dart';
import '../services/display/measurement_display_service.dart';
import '../widgets/led_matrix_view.dart';
import 'external_display_screen.dart';

/// Figyelmeztető kijelző: szöveg és veszélyjel a helyszínen lévőknek, a mérés
/// nélkül. Ugyanazokat a kijelzőket használja, mint a mért érték (Külső
/// kijelzők); amelyiken a tábla kint van, ott a mért érték szünetel.
class WarningSignScreen extends StatefulWidget {
  const WarningSignScreen({super.key});

  @override
  State<WarningSignScreen> createState() => _WarningSignScreenState();
}

class _WarningSignScreenState extends State<WarningSignScreen> {
  final _service = MeasurementDisplayService.instance;
  final _text = TextEditingController();
  LedSignIcon _icon = LedSignIcon.radiation;
  LedSignMode _mode = LedSignMode.alternate;
  int _color = 3;
  bool _blink = false;
  int _size = 1;
  int _speed = ledSignDefaultSpeed;
  final Set<String> _targets = {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _service.addListener(_changed);
    _text.addListener(_changed);
    unawaited(_init());
  }

  Future<void> _init() async {
    await _service.ensureLoaded();
    unawaited(_service.start());
    final s = _service.lastSign;
    final icon = s['icon'];
    final mode = s['mode'];
    final color = s['color'];
    if (icon is int && icon >= 0 && icon < LedSignIcon.values.length) {
      _icon = LedSignIcon.values[icon];
    }
    if (mode is int && mode >= 0 && mode < LedSignMode.values.length) {
      _mode = LedSignMode.values[mode];
    }
    if (color is int && color >= 1 && color <= 10) _color = ledPickerColor(color);
    _blink = s['blink'] == true;
    final size = s['size'];
    if (size is int && ledSignSizes.contains(size)) _size = size;
    final speed = s['speed'];
    if (speed is int && speed >= 0 && speed < ledSignSpeedSteps.length) _speed = speed;
    final text = s['text'];
    if (text is String) _text.text = text;
    final ips = s['ips'];
    final known = {for (final d in _service.displays) d.ip};
    if (ips is List) {
      _targets.addAll(ips.whereType<String>().where(known.contains));
    }
    if (_targets.isEmpty) _targets.addAll(known);
    if (mounted) setState(() => _loaded = true);
  }

  @override
  void dispose() {
    _service.removeListener(_changed);
    _text.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  String _command() => ledSignCommand(
        icon: _icon,
        mode: _mode,
        colorCode: _color,
        blink: _blink,
        text: _text.text,
        size: _size,
        pixelMs: ledSignSpeedSteps[_speed],
      );

  Future<void> _show() async {
    final loc = AppLocalizations.of(context)!;
    final ips = _targets.where((ip) => _service.displays.any((d) => d.ip == ip)).toList();
    if (ips.isEmpty) {
      _snack(loc.signNoTarget);
      return;
    }
    await _service.showSign(_command(), ips, {
      'icon': _icon.index,
      'mode': _mode.index,
      'color': _color,
      'blink': _blink,
      'size': _size,
      'speed': _speed,
      'text': ledSignText(_text.text),
      'ips': ips,
    });
    _snack(loc.signShown(ips.length));
  }

  Future<void> _stop() async {
    final loc = AppLocalizations.of(context)!;
    await _service.stopSign();
    _snack(loc.signStopped);
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  String _iconName(AppLocalizations loc, LedSignIcon i) => switch (i) {
        LedSignIcon.none => loc.signIconNone,
        LedSignIcon.radiation => loc.signIconRadiation,
        LedSignIcon.biohazard => loc.signIconBiohazard,
        LedSignIcon.chemical => loc.signIconChemical,
        LedSignIcon.toxic => loc.signIconToxic,
        LedSignIcon.warning => loc.signIconWarning,
        LedSignIcon.noEntry => loc.signIconNoEntry,
        LedSignIcon.info => loc.signIconInfo,
      };

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final preview = LedSignFrame.tryParse(_command());
    final presets = [
      loc.signPreset1,
      loc.signPreset2,
      loc.signPreset3,
      loc.signPreset4,
      loc.signPreset5,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.signTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.connected_tv),
            tooltip: loc.extDisplayTitle,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ExternalDisplayScreen()),
            ),
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: SizedBox(
                    width: 180,
                    child: LedMatrixView(sign: preview),
                  ),
                ),
                if (_service.signActive) ...[
                  const SizedBox(height: 8),
                  Text(
                    loc.signActiveHint(_service.signIps.length),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.colorScheme.primary),
                  ),
                ],
                const SizedBox(height: 16),
                Text(loc.signIconLabel, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final i in LedSignIcon.values)
                      Tooltip(
                        message: _iconName(loc, i),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => setState(() => _icon = i),
                          child: Container(
                            width: 64,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: _icon == i ? theme.colorScheme.primary : Colors.transparent,
                                width: 3,
                              ),
                            ),
                            child: i == LedSignIcon.none
                                ? AspectRatio(
                                    aspectRatio: 1,
                                    child: Center(child: Text(loc.signIconNone)),
                                  )
                                : LedMatrixView(
                                    sign: LedSignFrame(
                                      icon: i,
                                      mode: LedSignMode.icon,
                                      colorCode: _color,
                                      blink: false,
                                      text: '',
                                    ),
                                  ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(_iconName(loc, _icon), style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                TextField(
                  controller: _text,
                  maxLength: 100,
                  decoration: InputDecoration(
                    labelText: loc.signTextLabel,
                    hintText: loc.signTextHint,
                    suffixIcon: _text.text.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: _text.clear,
                          ),
                  ),
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final p in presets)
                      ActionChip(label: Text(p), onPressed: () => _text.text = p),
                  ],
                ),
                const SizedBox(height: 16),
                Text(loc.signModeLabel, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                SegmentedButton<LedSignMode>(
                  segments: [
                    ButtonSegment(value: LedSignMode.icon, label: Text(loc.signModeIcon)),
                    ButtonSegment(value: LedSignMode.text, label: Text(loc.signModeText)),
                    ButtonSegment(value: LedSignMode.alternate, label: Text(loc.signModeAlternate)),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (v) => setState(() => _mode = v.first),
                ),
                const SizedBox(height: 16),
                Text(loc.signColorLabel, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final e in [for (final c in ledPickerColorCodes) MapEntry(c, ledColorCodes[c]!)])
                      InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => setState(() => _color = e.key),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: e.value,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _color == e.key
                                  ? theme.colorScheme.onSurface
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${loc.signTextSize}: ${switch (_size) {
                    2 => loc.signTextSizeTall,
                    3 => loc.signTextSizeLarge,
                    _ => loc.signTextSizeSmall,
                  }}'),
                  subtitle: Row(
                    children: [
                      const Icon(Icons.text_decrease, size: 18),
                      Expanded(
                        child: Slider(
                          min: 1,
                          max: 3,
                          divisions: 2,
                          value: _size.toDouble(),
                          onChanged: (v) => setState(() => _size = v.round()),
                        ),
                      ),
                      const Icon(Icons.text_increase, size: 18),
                    ],
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(loc.signSpeed),
                  subtitle: Row(
                    children: [
                      const Icon(Icons.slow_motion_video, size: 18),
                      Expanded(
                        child: Slider(
                          min: 0,
                          max: (ledSignSpeedSteps.length - 1).toDouble(),
                          divisions: ledSignSpeedSteps.length - 1,
                          value: _speed.toDouble(),
                          onChanged: (v) => setState(() => _speed = v.round()),
                        ),
                      ),
                      const Icon(Icons.fast_forward, size: 18),
                    ],
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(loc.signBlink),
                  value: _blink,
                  onChanged: (v) => setState(() => _blink = v),
                ),
                const Divider(),
                Text(loc.signDisplaysLabel, style: theme.textTheme.titleSmall),
                if (_service.displays.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(loc.signNoDisplays),
                  ),
                for (final d in _service.displays)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _targets.contains(d.ip),
                    onChanged: (v) => setState(() {
                      if (v == true) {
                        _targets.add(d.ip);
                      } else {
                        _targets.remove(d.ip);
                      }
                    }),
                    secondary: Icon(
                      d.kind == ExternalDisplayKind.phone ? Icons.smartphone : Icons.grid_on,
                    ),
                    title: Text(d.ip),
                    subtitle: Text(_service.isOnline(d)
                        ? loc.extDisplayStatusOnline
                        : loc.extDisplayStatusOffline),
                  ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    icon: const Icon(Icons.connected_tv),
                    label: Text(loc.signManageDisplays),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const ExternalDisplayScreen()),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _show,
                        icon: const Icon(Icons.campaign),
                        label: Text(loc.signShow),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _service.signActive ? _stop : null,
                        icon: const Icon(Icons.stop),
                        label: Text(loc.signStop),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(loc.signFirmwareHint, style: theme.textTheme.bodySmall),
              ],
            ),
    );
  }
}
