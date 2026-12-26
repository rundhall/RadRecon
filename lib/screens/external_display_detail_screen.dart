import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/display/firmware_updater.dart';
import '../services/display/measurement_display_service.dart';
import 'firmware_update_screen.dart';

/// Egy külső kijelző beállításai: név, fényerő, forgatás, be/ki, hangjelző,
/// akku, jelszó és firmware.
class ExternalDisplayDetailScreen extends StatefulWidget {
  const ExternalDisplayDetailScreen({super.key, required this.display});

  final ExternalDisplay display;

  @override
  State<ExternalDisplayDetailScreen> createState() => _ExternalDisplayDetailScreenState();
}

class _ExternalDisplayDetailScreenState extends State<ExternalDisplayDetailScreen> {
  final _service = MeasurementDisplayService.instance;
  late final _name = TextEditingController(text: widget.display.name);
  double? _brightness;
  String? _firmware;
  Timer? _refresh;

  ExternalDisplay get d => widget.display;
  bool get _led => d.kind == ExternalDisplayKind.led;

  @override
  void initState() {
    super.initState();
    _service.addListener(_changed);
    _refresh = Timer.periodic(const Duration(seconds: 2), (_) => _changed());
    if (_led) unawaited(_readFirmware());
  }

  Future<void> _readFirmware() async {
    try {
      final fw = await FirmwareUpdater().readVersion(d.ip);
      if (mounted) setState(() => _firmware = fw.version);
    } catch (_) {
      // Nem érhető el: az állapotsor jelzi.
    }
  }

  @override
  void dispose() {
    _refresh?.cancel();
    _service.removeListener(_changed);
    _name.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  String _orientationName(AppLocalizations loc, int o) => switch (o) {
        1 => loc.displayOrientationRight,
        2 => loc.displayOrientationDown,
        3 => loc.displayOrientationLeft,
        _ => loc.displayOrientationUp,
      };

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final online = _service.isOnline(d);
    final status = d.refused && online
        ? loc.extDisplayStatusLocked
        : online
            ? loc.extDisplayStatusOnline
            : loc.extDisplayStatusOffline;
    final mv = d.batteryMv;
    final low = mv != null && d.batteryLowMv != null && d.batteryLowMv! > 0 && mv < d.batteryLowMv!;
    final brightness = _brightness ?? d.brightness.toDouble();

    return Scaffold(
      appBar: AppBar(title: Text(d.label)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: loc.displayNameLabel,
              hintText: d.ip,
            ),
            onSubmitted: (v) => _service.rename(d, v),
            onTapOutside: (_) {
              if (_name.text.trim() != d.name) unawaited(_service.rename(d, _name.text));
              FocusScope.of(context).unfocus();
            },
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(_led ? Icons.grid_on : Icons.smartphone),
            title: Text('${_led ? loc.extDisplayKindLed : loc.extDisplayKindPhone} · ${d.ip}'),
            subtitle: Text([
              status,
              if (_firmware != null) loc.displayFirmwareVersion(_firmware!),
            ].join(' · ')),
          ),
          if (mv != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                low ? Icons.battery_alert : Icons.battery_std,
                color: low ? theme.colorScheme.error : null,
              ),
              title: Text(loc.displayBattery(
                MeasurementDisplayService.batteryPercent(mv),
                (mv / 1000).toStringAsFixed(2),
              )),
              subtitle: low ? Text(loc.displayBatteryLow) : null,
            ),
          if (d.refused && online)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(loc.displayLockedHint, style: TextStyle(color: theme.colorScheme.error)),
            ),
          const Divider(height: 24),
          Text(loc.displaySectionPicture, style: theme.textTheme.titleSmall),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(loc.displayPowerLabel),
            subtitle: Text(loc.displayPowerHint),
            value: d.on,
            onChanged: (v) => _service.setPower(d, v),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(loc.displayBrightness((brightness / 255 * 100).round())),
            subtitle: Slider(
              min: 1,
              max: 255,
              value: brightness.clamp(1, 255),
              onChanged: (v) => setState(() => _brightness = v),
              onChangeEnd: (v) async {
                await _service.setBrightness(d, v.round());
                if (mounted) setState(() => _brightness = null);
              },
            ),
          ),
          const SizedBox(height: 4),
          Text(loc.displayOrientationLabel),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var o = 0; o < 4; o++)
                ChoiceChip(
                  avatar: RotatedBox(quarterTurns: o, child: const Icon(Icons.arrow_upward, size: 18)),
                  label: Text(_orientationName(loc, o)),
                  selected: d.orientation == o,
                  onSelected: (_) => _service.setOrientation(d, o),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(loc.displaySettingsSavedHint, style: theme.textTheme.bodySmall),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                icon: const Icon(Icons.grid_view),
                label: Text(loc.extDisplayTest),
                onPressed: () => _service.sendTest(d),
              ),
              OutlinedButton.icon(
                icon: const Icon(Icons.volume_up_outlined),
                label: Text(loc.displayBuzzerTest),
                onPressed: () => _service.testBuzzer(d),
              ),
            ],
          ),
          const Divider(height: 32),
          Text(loc.displaySectionAccess, style: theme.textTheme.titleSmall),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.lock_open),
            title: Text(loc.extDisplayUnlock),
            subtitle: Text(_service.hasKey(d) ? loc.extDisplayHasPassword : loc.extDisplayUnlockHint),
            onTap: () => Navigator.of(context).pop('unlock'),
          ),
          if (_service.hasKey(d))
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.key_off_outlined),
              title: Text(loc.extDisplayForgetKey),
              onTap: () async {
                await _service.forgetKey(d);
                _snack(loc.displayKeyForgotten);
              },
            ),
          if (_led)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.system_update_alt),
              title: Text(loc.firmwareMenu),
              subtitle: _firmware == null ? null : Text(loc.displayFirmwareVersion(_firmware!)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => FirmwareUpdateScreen(ip: d.ip),
                ));
                if (mounted) unawaited(_readFirmware());
              },
            ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.delete_outline, color: theme.colorScheme.error),
            title: Text(loc.extDisplayRemove, style: TextStyle(color: theme.colorScheme.error)),
            onTap: () async {
              final navigator = Navigator.of(context);
              await _service.remove(d);
              navigator.pop();
            },
          ),
        ],
      ),
    );
  }
}
