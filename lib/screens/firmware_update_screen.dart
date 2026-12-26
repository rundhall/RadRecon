import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../l10n/app_localizations.dart';
import '../services/display/firmware_updater.dart';

/// LED-kijelző firmware-frissítése, mint a TimerSidekickben: a telefon
/// letölti az aláírt képet, és a helyi hálózaton átküldi a kijelzőnek. A
/// kijelző maga ellenőrzi az aláírást, idegen firmware-t nem fogad el.
class FirmwareUpdateScreen extends StatefulWidget {
  const FirmwareUpdateScreen({super.key, required this.ip, this.updater});

  final String ip;
  final FirmwareUpdater? updater;

  @override
  State<FirmwareUpdateScreen> createState() => _FirmwareUpdateScreenState();
}

class _FirmwareUpdateScreenState extends State<FirmwareUpdateScreen> {
  late final FirmwareUpdater _updater = widget.updater ?? FirmwareUpdater();

  DisplayFirmware? _current;
  String? _currentError;
  FirmwareManifest? _latest;
  String? _latestError;
  bool _checking = true;
  bool _working = false;
  String? _phase;
  String? _result;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    setState(() {
      _checking = true;
      _currentError = null;
      _latestError = null;
    });
    DisplayFirmware? current;
    FirmwareManifest? latest;
    String? currentError;
    String? latestError;
    try {
      current = await _updater.readVersion(widget.ip);
    } catch (e) {
      currentError = '$e';
    }
    try {
      latest = await _updater.fetchManifest();
    } catch (e) {
      latestError = '$e';
    }
    if (!mounted) return;
    setState(() {
      _current = current;
      _latest = latest;
      _currentError = currentError;
      _latestError = latestError;
      _checking = false;
    });
  }

  bool get _canUpdate {
    final c = _current;
    final l = _latest;
    return !_working && !_checking && c != null && !c.busy && l != null && l.code > c.code;
  }

  void _setPhase(String text) {
    if (mounted) setState(() => _phase = text);
  }

  Future<void> _update(AppLocalizations loc) async {
    final latest = _latest;
    if (latest == null) return;
    setState(() {
      _working = true;
      _result = null;
    });
    // Ha az automatikus mérés már ébren tartja a képernyőt, az úgy is marad.
    final wasAwake = await WakelockPlus.enabled;
    await WakelockPlus.enable();
    try {
      _setPhase(loc.firmwareDownloading);
      final dir = await getTemporaryDirectory();
      final file = await _updater.download(latest, dir);
      _setPhase(loc.firmwareUploading);
      await _updater.upload(widget.ip, file, latest);
      _setPhase(loc.firmwareRestarting);
      final now = await _waitForVersion(latest.code);
      _current = now;
      _result = loc.firmwareDone(now.version);
    } catch (e) {
      _result = loc.firmwareFailed('$e');
    } finally {
      if (!wasAwake) await WakelockPlus.disable();
      if (mounted) {
        setState(() {
          _working = false;
          _phase = null;
        });
      }
    }
  }

  /// A kijelző újraindul; addig a /version nem válaszol, utána már az új
  /// verziót mutatja.
  Future<DisplayFirmware> _waitForVersion(int code) async {
    for (var i = 0; i < 15; i++) {
      await Future<void>.delayed(const Duration(seconds: 2));
      try {
        final info = await _updater.readVersion(widget.ip);
        if (info.code == code) return info;
      } catch (_) {
        // még újraindul
      }
    }
    throw FirmwareUpdateException('the display did not come back with the new version');
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final c = _current;
    final l = _latest;
    final theme = Theme.of(context);

    final installedLine = c != null
        ? loc.firmwareInstalled(c.version)
        : '${loc.firmwareUnknown}${_currentError == null ? '' : '\n$_currentError'}';

    String? statusLine;
    if (c != null && c.busy) {
      statusLine = loc.firmwareBusyNow;
    } else if (c != null && l != null && l.code <= c.code) {
      statusLine = loc.firmwareUpToDate;
    }

    return PopScope(
      // Feltöltés közben nem lehet kilépni: a kijelző félbehagyott frissítést kapna.
      canPop: !_working,
      child: Scaffold(
        appBar: AppBar(
          title: Text(loc.firmwareTitle),
          actions: [
            IconButton(
              tooltip: loc.firmwareRecheck,
              icon: const Icon(Icons.refresh),
              onPressed: (_checking || _working) ? null : _check,
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(widget.ip, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            if (_checking)
              const LinearProgressIndicator()
            else ...[
              Text(installedLine),
              const SizedBox(height: 6),
              Text(
                l != null
                    ? loc.firmwareAvailable(l.version)
                    : '${loc.firmwareLatestUnknown}\n${_latestError ?? ''}',
              ),
              if (statusLine != null) ...[
                const SizedBox(height: 12),
                Text(statusLine, style: theme.textTheme.bodyLarge),
              ],
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              icon: const Icon(Icons.system_update_alt),
              label: Text(loc.firmwareStart),
              onPressed: _canUpdate ? () => _update(loc) : null,
            ),
            if (_working) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(_phase ?? '')),
                ],
              ),
            ],
            if (_result != null) ...[
              const SizedBox(height: 16),
              Text(_result!, style: theme.textTheme.bodyLarge),
            ],
            const SizedBox(height: 24),
            Text(loc.firmwareHint, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
