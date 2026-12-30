import 'dart:async';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../services/display/led_sign.dart';
import '../services/display/measurement_display_service.dart';
import '../widgets/bottom_action_bar.dart';
import '../widgets/displays_purpose_card.dart';
import '../widgets/led_matrix_view.dart';
import 'external_display_screen.dart';
import 'phone_display_screen.dart';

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

  /// A gyakran használt szövegek; `null`: még az alapértelmezettek (a nyelv
  /// szerint), amíg a felhasználó nem szerkeszti őket.
  List<String>? _presets;
  static const _presetsKey = 'sign_presets_v1';

  Future<void> _loadPresets() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_presetsKey);
    if (raw == null) return;
    try {
      final j = jsonDecode(raw);
      if (j is List) _presets = [for (final x in j) if (x is String && x.isNotEmpty) x];
    } catch (_) {}
  }

  Future<void> _savePresets(List<String> list) async {
    setState(() => _presets = list);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_presetsKey, jsonEncode(list));
  }

  /// Gyakori szöveg törlése az × gombbal, a SnackBarban visszavonható.
  Future<void> _deletePreset(List<String> current, int index) async {
    final loc = AppLocalizations.of(context)!;
    final before = List<String>.of(current);
    final removed = current[index];
    await _savePresets(List<String>.of(current)..removeAt(index));
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final bar = messenger.showSnackBar(SnackBar(
      content: Text(loc.signPresetDeleted(removed)),
      duration: const Duration(seconds: 4),
      action: SnackBarAction(
        label: loc.signPresetUndo,
        onPressed: () => _savePresets(before),
      ),
    ));
    // Az újabb Flutter a gombos üzenetet magától nem zárja be: 4 mp után
    // bezárjuk, ha addig nem tűnt el (például egy újabb üzenet miatt).
    var closed = false;
    unawaited(bar.closed.then((_) => closed = true));
    Timer(const Duration(seconds: 4), () {
      if (!closed) bar.close();
    });
  }

  /// Gyakori szöveg szerkesztése vagy törlése; [index] `null`: új.
  Future<void> _editPreset(List<String> current, int? index) async {
    final loc = AppLocalizations.of(context)!;
    final initial = index == null ? _text.text.trim() : current[index];
    final result = await showDialog<_PresetResult>(
      context: context,
      builder: (_) => _PresetDialog(
        title: loc.signPresetEditTitle,
        initial: initial,
        canDelete: index != null,
      ),
    );
    if (result == null || !mounted) return;
    final list = List<String>.of(current);
    if (result.delete) {
      if (index != null) list.removeAt(index);
    } else {
      final t = result.text.trim();
      if (t.isEmpty) return;
      if (index == null) {
        list.add(t);
      } else {
        list[index] = t;
      }
    }
    await _savePresets(list);
  }

  @override
  void initState() {
    super.initState();
    _service.addListener(_changed);
    _text.addListener(_changed);
    unawaited(_init());
  }

  Future<void> _init() async {
    await _service.ensureLoaded();
    await _loadPresets();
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

  /// A beállított tábla teljes képernyőn ezen a telefonon, kiküldés előtt.
  void _openPreview(LedSignFrame? frame) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => _SignPreviewPage(frame: frame),
    ));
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
    final presets = _presets ??
        [loc.signPreset1, loc.signPreset2, loc.signPreset3, loc.signPreset4, loc.signPreset5];
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.signTitle),
        // Szövegbevitelnél a billentyűzet az alsó sávot eltakarja.
        actions: [
          IconButton(
            icon: const Icon(Icons.fullscreen),
            tooltip: loc.signPreviewTooltip,
            onPressed: _loaded ? () => _openPreview(preview) : null,
          ),
          if (_service.signActive)
            IconButton(
              icon: const Icon(Icons.stop_circle_outlined),
              tooltip: loc.signStop,
              onPressed: _stop,
            ),
          IconButton(
            icon: const Icon(Icons.campaign),
            tooltip: loc.signShow,
            onPressed: _loaded ? _show : null,
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(actions: [
        BottomAction(
          icon: Icons.fullscreen,
          label: loc.signPreview,
          tooltip: loc.signPreviewTooltip,
          onTap: _loaded ? () => _openPreview(preview) : null,
        ),
        BottomAction(
          icon: Icons.campaign,
          label: loc.signShow,
          color: theme.colorScheme.primary,
          onTap: _loaded ? _show : null,
        ),
        BottomAction(
          icon: Icons.stop_circle_outlined,
          label: loc.signStop,
          onTap: _service.signActive ? _stop : null,
        ),
        BottomAction(
          icon: Icons.connected_tv,
          label: loc.navExtDisplays,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const ExternalDisplayScreen()),
          ),
        ),
        BottomAction(
          icon: Icons.smartphone,
          label: loc.navPhoneDisplay,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const PhoneDisplayScreen()),
          ),
        ),
      ]),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                DisplaysPurposeCard(text: loc.displaysPurpose),
                const SizedBox(height: 12),
                Center(
                  child: SizedBox(
                    width: 180,
                    child: Tooltip(
                      message: loc.signPreviewTooltip,
                      child: GestureDetector(
                        onTap: () => _openPreview(preview),
                        child: LedMatrixView(sign: preview),
                      ),
                    ),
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
                    for (var i = 0; i < presets.length; i++)
                      GestureDetector(
                        onLongPress: () => _editPreset(presets, i),
                        child: InputChip(
                          label: Text(presets[i]),
                          onPressed: () => _text.text = presets[i],
                          // Az × törli; visszavonható.
                          onDeleted: () => _deletePreset(presets, i),
                          deleteButtonTooltipMessage: loc.deleteButton,
                        ),
                      ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: Text(loc.signPresetAdd),
                      onPressed: () => _editPreset(presets, null),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(loc.signPresetEditHint, style: theme.textTheme.bodySmall),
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
                const SizedBox(height: 12),
                Text(loc.signFirmwareHint, style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _openPreview(preview),
                        icon: const Icon(Icons.fullscreen),
                        label: Text(loc.signPreview),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _service.signActive ? _stop : null,
                        icon: const Icon(Icons.stop_circle_outlined),
                        label: Text(loc.signStop),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _show,
                  icon: const Icon(Icons.campaign),
                  label: Text(loc.signShow),
                ),
              ],
            ),
    );
  }
}

/// Teljes képernyős előnézet: fekete háttér, a tábla a lehető legnagyobban;
/// koppintásra vagy a × gombbal bezárul.
class _SignPreviewPage extends StatelessWidget {
  const _SignPreviewPage({required this.frame});

  final LedSignFrame? frame;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(loc.signPreview),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(context).pop(),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(child: LedMatrixView(sign: frame)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  loc.signPreviewHint,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PresetResult {
  const _PresetResult(this.text, {this.delete = false});
  final String text;
  final bool delete;
}

/// Egy gyakori szöveg szerkesztése. A vezérlő a State-ben él.
class _PresetDialog extends StatefulWidget {
  const _PresetDialog({required this.title, required this.initial, required this.canDelete});

  final String title;
  final String initial;
  final bool canDelete;

  @override
  State<_PresetDialog> createState() => _PresetDialogState();
}

class _PresetDialogState extends State<_PresetDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return AlertDialog(
      scrollable: true,
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 100,
        decoration: InputDecoration(labelText: loc.signTextLabel),
        onSubmitted: (v) => Navigator.of(context).pop(_PresetResult(v)),
      ),
      actions: [
        if (widget.canDelete)
          TextButton(
            onPressed: () => Navigator.of(context).pop(const _PresetResult('', delete: true)),
            child: Text(loc.deleteButton),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(loc.cancelButton),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_PresetResult(_controller.text)),
          child: Text(loc.saveButton),
        ),
      ],
    );
  }
}
