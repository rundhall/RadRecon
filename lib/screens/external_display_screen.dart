import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/display/display_key.dart';
import '../services/display/led_frame.dart';
import '../services/display/measurement_display_service.dart';
import '../widgets/bottom_action_bar.dart';
import '../widgets/displays_purpose_card.dart';
import '../widgets/led_matrix_view.dart';
import 'external_display_detail_screen.dart';
import 'firmware_update_screen.dart';
import 'phone_display_screen.dart';
import 'warning_sign_screen.dart';

/// Külső kijelzők: a TimerSidekick/MatchSidekick LED-kijelzői és a telefonos
/// kijelzők, amelyekre az automatikus mérés aktuális értéke kimegy.
class ExternalDisplayScreen extends StatefulWidget {
  const ExternalDisplayScreen({super.key});

  @override
  State<ExternalDisplayScreen> createState() => _ExternalDisplayScreenState();
}

class _ExternalDisplayScreenState extends State<ExternalDisplayScreen>
    with WidgetsBindingObserver {
  final _service = MeasurementDisplayService.instance;
  Timer? _refresh;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _service.addListener(_changed);
    unawaited(_service.start());
    // Az elérhetőség az időtől függ: kétmásodpercenként frissül a lista.
    // A jelszavas kijelzők állapotához 8 másodpercenként egy próba is megy.
    var tick = 0;
    _refresh = Timer.periodic(const Duration(seconds: 2), (_) {
      if (tick++ % 4 == 0) unawaited(_service.probeAll());
      _changed();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_service.reopen());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refresh?.cancel();
    _service.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _addIp() async {
    final loc = AppLocalizations.of(context)!;
    final ip = await showDialog<String>(
      context: context,
      builder: (_) => _TextInputDialog(
        title: loc.extDisplayAddIp,
        label: loc.extDisplayIpLabel,
        hint: '192.168.1.50',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        okText: loc.okButton,
        cancelText: loc.cancelButton,
      ),
    );
    if (ip == null || ip.trim().isEmpty) return;
    final ok = await _service.addIp(ip);
    if (!ok) _snack(loc.extDisplayIpInvalid);
  }

  Future<void> _unlock(ExternalDisplay d) async {
    final loc = AppLocalizations.of(context)!;
    final password = await showDialog<String>(
      context: context,
      builder: (_) => _TextInputDialog(
        title: loc.extDisplayUnlock,
        label: loc.extDisplayPasswordLabel,
        message: loc.extDisplayUnlockHint,
        obscure: true,
        okText: loc.extDisplayUnlockButton,
        cancelText: loc.cancelButton,
      ),
    );
    if (password == null || password.isEmpty) return;
    _snack(loc.extDisplayUnlocking);
    final result = await _service.unlock(d, password);
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _snack(switch (result) {
      DisplayUnlockResult.success => loc.extDisplayUnlocked,
      DisplayUnlockResult.wrongPassword => loc.extDisplayWrongPassword,
      DisplayUnlockResult.noId => loc.extDisplayNoId,
      DisplayUnlockResult.tooShort => loc.extDisplayPasswordTooShort(minDisplayPasswordLength),
      DisplayUnlockResult.noAnswer => loc.extDisplayNoAnswer,
    });
  }

  String _status(AppLocalizations loc, ExternalDisplay d) {
    if (d.refused && _service.isOnline(d)) return loc.extDisplayStatusLocked;
    if (_service.isOnline(d)) return loc.extDisplayStatusOnline;
    return loc.extDisplayStatusOffline;
  }

  Color _statusColor(ExternalDisplay d) {
    if (d.refused && _service.isOnline(d)) return const Color(0xFFD32F2F);
    if (_service.isOnline(d)) return const Color(0xFF2E7D32);
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final s = _service;
    final preview = LedMeasurementFrame.tryParse(s.commandFor(const LedSnapshot(
      value: 0.21,
      reading: '0.21',
      unit: 'µSv/h',
      history: [0.11, 0.12, 0.13, 0.12, 0.14, 0.16, 0.19, 0.22, 0.25, 0.27, 0.3,
          0.34, 0.31, 0.28, 0.24, 0.21],
      warning: 0.25,
      alarm: 0.3,
    )));
    return Scaffold(
      appBar: AppBar(title: Text(loc.extDisplayTitle)),
      bottomNavigationBar: BottomActionBar(actions: [
        BottomAction(
          icon: Icons.search,
          label: s.scanning ? loc.navSearching : loc.extDisplaySearch,
          color: Theme.of(context).colorScheme.primary,
          onTap: s.scanning ? null : s.scan,
        ),
        BottomAction(
          icon: Icons.add,
          label: loc.navAddIp,
          onTap: _addIp,
        ),
        BottomAction(
          icon: Icons.smartphone,
          label: loc.navPhoneDisplay,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const PhoneDisplayScreen()),
          ),
        ),
        BottomAction(
          icon: Icons.campaign_outlined,
          label: loc.navWarningSign,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const WarningSignScreen()),
          ),
        ),
      ]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DisplaysPurposeCard(text: loc.displaysPurpose),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(loc.extDisplayEnable),
            subtitle: Text(loc.extDisplayEnableHint),
            value: s.enabled,
            onChanged: (v) => s.configure(enabled: v),
          ),
          const Divider(),
          Text(loc.extDisplayLayoutTitle, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: RadioGroup<LedLayout>(
                  groupValue: s.layout,
                  onChanged: (v) {
                    if (v != null) s.configure(layout: v);
                  },
                  child: Column(
                    children: [
                      for (final l in LedLayout.values)
                        RadioListTile<LedLayout>(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          value: l,
                          title: Text(switch (l) {
                            LedLayout.valueBars => loc.extDisplayLayoutValueBars,
                            LedLayout.bigValue => loc.extDisplayLayoutBigValue,
                            LedLayout.scroll => loc.extDisplayLayoutScroll,
                            LedLayout.valueUnit => loc.extDisplayLayoutValueUnit,
                          }),
                          subtitle: Text(switch (l) {
                            LedLayout.valueBars => loc.extDisplayLayoutValueBarsHint,
                            LedLayout.bigValue => loc.extDisplayLayoutBigValueHint,
                            LedLayout.scroll => loc.extDisplayLayoutScrollHint,
                            LedLayout.valueUnit => loc.extDisplayLayoutValueUnitHint,
                          }),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(width: 110, child: LedMatrixView(frame: preview)),
            ],
          ),
          const SizedBox(height: 12),
          Text(loc.extDisplayColorLabel, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final e in [for (final c in ledPickerColorCodes) MapEntry(c, ledColorCodes[c]!)])
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => s.configure(colorCode: e.key),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: e.value,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: s.colorCode == e.key
                            ? Theme.of(context).colorScheme.onSurface
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(loc.extDisplayColorHint, style: Theme.of(context).textTheme.bodySmall),
          const Divider(height: 24),
          Text(loc.extDisplayAlarmTitle, style: Theme.of(context).textTheme.titleSmall),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(loc.extDisplayAlarmBlink),
            value: s.alarmBlink,
            onChanged: (v) => s.configure(alarmBlink: v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(loc.extDisplayAlarmBeep),
            subtitle: Text(loc.extDisplayAlarmBeepHint),
            value: s.alarmBeep,
            onChanged: (v) => s.configure(alarmBeep: v),
          ),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(loc.extDisplayListTitle,
                    style: Theme.of(context).textTheme.titleSmall),
              ),
              if (s.scanning)
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
          if (s.listenError != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                loc.extDisplayPortBusy,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          const SizedBox(height: 8),
          if (s.displays.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(loc.extDisplayEmpty),
            ),
          for (final d in s.displays)
            Card(
              child: ListTile(
                leading: Icon(
                  d.kind == ExternalDisplayKind.phone ? Icons.smartphone : Icons.grid_on,
                ),
                title: Text(d.name.isEmpty ? d.ip : '${d.name} · ${d.ip}'),
                subtitle: Row(
                  children: [
                    Icon(Icons.circle, size: 10, color: _statusColor(d)),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        [
                          d.kind == ExternalDisplayKind.phone
                              ? loc.extDisplayKindPhone
                              : loc.extDisplayKindLed,
                          _status(loc, d),
                          if (s.hasKey(d)) loc.extDisplayHasPassword,
                          if (d.batteryMv != null)
                            '${MeasurementDisplayService.batteryPercent(d.batteryMv!)}%',
                          if (!d.on) loc.displayOffShort,
                        ].join(' · '),
                      ),
                    ),
                  ],
                ),
                trailing: PopupMenuButton<String>(
                  onSelected: (v) async {
                    switch (v) {
                      case 'test':
                        await s.sendTest(d);
                      case 'unlock':
                        await _unlock(d);
                      case 'forget':
                        await s.forgetKey(d);
                      case 'firmware':
                        await Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => FirmwareUpdateScreen(ip: d.ip),
                          ),
                        );
                      case 'remove':
                        await s.remove(d);
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(value: 'test', child: Text(loc.extDisplayTest)),
                    PopupMenuItem(value: 'unlock', child: Text(loc.extDisplayUnlock)),
                    if (s.hasKey(d))
                      PopupMenuItem(value: 'forget', child: Text(loc.extDisplayForgetKey)),
                    if (d.kind == ExternalDisplayKind.led)
                      PopupMenuItem(value: 'firmware', child: Text(loc.firmwareMenu)),
                    PopupMenuItem(value: 'remove', child: Text(loc.extDisplayRemove)),
                  ],
                ),
                onTap: () async {
                  final action = await Navigator.of(context).push<String>(
                    MaterialPageRoute(builder: (_) => ExternalDisplayDetailScreen(display: d)),
                  );
                  if (action == 'unlock' && mounted) await _unlock(d);
                },
              ),
            ),
          const SizedBox(height: 12),
          Text(loc.extDisplayFirmwareHint, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// Egysoros bevitel párbeszédablakban. A vezérlő a State-ben él, így a
/// bezáráskor nem dobható el idő előtt.
class _TextInputDialog extends StatefulWidget {
  const _TextInputDialog({
    required this.title,
    required this.label,
    required this.okText,
    required this.cancelText,
    this.message,
    this.hint,
    this.obscure = false,
    this.keyboardType,
  });

  final String title;
  final String label;
  final String okText;
  final String cancelText;
  final String? message;
  final String? hint;
  final bool obscure;
  final TextInputType? keyboardType;

  @override
  State<_TextInputDialog> createState() => _TextInputDialogState();
}

class _TextInputDialogState extends State<_TextInputDialog> {
  final _controller = TextEditingController();
  bool _hidden = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _ok() => Navigator.of(context).pop(_controller.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.message != null) ...[
            Text(widget.message!),
            const SizedBox(height: 12),
          ],
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: widget.obscure && _hidden,
            keyboardType: widget.keyboardType,
            autocorrect: !widget.obscure,
            enableSuggestions: !widget.obscure,
            decoration: InputDecoration(
              labelText: widget.label,
              hintText: widget.hint,
              suffixIcon: widget.obscure
                  ? IconButton(
                      icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _hidden = !_hidden),
                    )
                  : null,
            ),
            onSubmitted: (_) => _ok(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.cancelText),
        ),
        FilledButton(onPressed: _ok, child: Text(widget.okText)),
      ],
    );
  }
}
