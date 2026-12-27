import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../l10n/app_localizations.dart';
import '../display_sim/led_matrix_view.dart';
import '../display_sim/phone_display.dart';
import '../display_sim/phone_display_face.dart';
import '../display_sim/traffic_icon_view.dart';
import '../display_sim/traffic_icons.dart';
import '../services/display/display_key.dart';
import '../services/display/phone_display_link.dart';

/// A telefon mint kijelző: úgy viselkedik, mint egy LED-kijelző (firmware
/// 1.1.20), így egy másik telefonon futó RadRecon a mért értéket ide küldheti.
/// A vezérlő a Külső kijelzők képernyőn kereséssel találja meg.
class PhoneDisplayScreen extends StatefulWidget {
  const PhoneDisplayScreen({super.key});

  @override
  State<PhoneDisplayScreen> createState() => _PhoneDisplayScreenState();
}

class _PhoneDisplayScreenState extends State<PhoneDisplayScreen>
    with WidgetsBindingObserver {
  static const _idKey = 'phone_display_id';
  static const _keyKey = 'phone_display_key';
  static const _brightnessKey = 'phone_display_brightness';
  static const _orientationKey = 'phone_display_orientation';
  static const _ledStyleKey = 'phone_display_led_style';

  PhoneDisplayLink? _link;
  String _deviceId = '';
  List<int>? _key;

  /// A LED-kijelző firmware-ének megfelelője, ugyanaz, mint a TimerSidekick
  /// és a MatchSidekick telefonos kijelzőjében: mért érték, tábla, lámpa,
  /// időmérő, meccs, pontos idő.
  late final PhoneDisplay _display = PhoneDisplay(onBuzz: (ms, hz) {
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.alert);
  });
  final Stopwatch _clock = Stopwatch()..start();
  int _now() => _clock.elapsedMilliseconds;
  Timer? _tick;

  /// Mint a LED-kijelző: a fényerőt és a forgatást megjegyzi.
  int _savedBrightness = 255;
  int _savedOrientation = 0;
  bool _showInfo = true;

  /// LED-es (pixeles) kép a telefon saját, normál képe helyett.
  bool _ledStyle = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(WakelockPlus.enable());
    unawaited(_init());
  }

  Future<void> _init() async {
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(_idKey);
    if (id == null || !RegExp(r'^[0-9a-f]{12}$').hasMatch(id)) {
      final rnd = Random.secure();
      id = List.generate(6, (_) => rnd.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
      await prefs.setString(_idKey, id);
    }
    final hex = prefs.getString(_keyKey);
    _savedBrightness = (prefs.getInt(_brightnessKey) ?? 255).clamp(1, 255);
    _savedOrientation = (prefs.getInt(_orientationKey) ?? 0).clamp(0, 3);
    _display.brightness = _savedBrightness;
    _display.quarterTurns = _savedOrientation;
    _ledStyle = prefs.getBool(_ledStyleKey) ?? false;
    if (!mounted) return;
    _deviceId = id;
    _key = hex != null && isKeyHex(hex) ? hexToBytes(hex) : null;
    final link = PhoneDisplayLink(
      apply: _apply,
      appliedSeq: () => _display.appliedSeq,
      deviceId: id,
      key: () => _key,
    );
    // Az önállóan számoló órák (időmérő, meccs) és a villogás miatt.
    _tick = Timer.periodic(const Duration(milliseconds: 100), (_) {
      _display.tick(_now());
      if (mounted) setState(() {});
    });
    link.addListener(_changed);
    _link = link;
    await link.start();
    _changed();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_link?.reopen());
    } else if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      _link?.suspend();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tick?.cancel();
    unawaited(WakelockPlus.disable());
    final link = _link;
    _link = null;
    link?.removeListener(_changed);
    link?.dispose();
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  /// A vezérlő parancsa, mint a LED-kijelzőn (lásd [PhoneDisplay]). A
  /// fényerőt és a forgatást megjegyzi.
  bool _apply(String command) {
    if (!mounted) return false;
    final ok = _display.apply(command, _now());
    if (!ok) return false;
    setState(() {});
    if (_display.brightness != _savedBrightness) {
      _savedBrightness = _display.brightness;
      final v = _savedBrightness;
      unawaited(SharedPreferences.getInstance().then((p) => p.setInt(_brightnessKey, v)));
    }
    if (_display.quarterTurns != _savedOrientation) {
      _savedOrientation = _display.quarterTurns;
      final v = _savedOrientation;
      unawaited(SharedPreferences.getInstance().then((p) => p.setInt(_orientationKey, v)));
    }
    return true;
  }

  /// LED-es képen a mért érték és a tábla pixelesen, a lámpa is; az idő és a
  /// meccs (amihez a RadRecon nem rajzol LED-számokat) a telefonos képen.
  Widget _ledView(AppLocalizations loc) {
    final d = _display;
    switch (d.overlay) {
      case PhoneDisplayOverlay.measurement:
      case PhoneDisplayOverlay.sign:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: LedMatrixView(
              frame: d.measurement,
              sign: d.sign,
              on: d.on,
              brightness: d.brightness,
              quarterTurns: d.quarterTurns,
            ),
          ),
        );
      case PhoneDisplayOverlay.traffic:
        final t = d.trafficView(_now())!;
        final icon = t.code >= 0 && t.code < TrafficIcon.values.length
            ? TrafficIcon.values[t.code]
            : TrafficIcon.dark;
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: RotatedBox(
              quarterTurns: d.quarterTurns,
              child: LayoutBuilder(
                builder: (context, c) => TrafficIconView(
                  icon: d.on ? icon : TrafficIcon.dark,
                  size: c.biggest.shortestSide,
                  visible: t.visible,
                ),
              ),
            ),
          ),
        );
      case PhoneDisplayOverlay.none:
        return _normalView(loc);
    }
  }

  Widget _normalView(AppLocalizations loc) => RotatedBox(
        quarterTurns: _display.quarterTurns,
        child: ColoredBox(
          color: Colors.black,
          child: PhoneDisplayFace(
            display: _display,
            now: _now(),
            everything: false,
            labels: PhoneDisplayLabels(
              pdShot: loc.simShot,
              pdGame: loc.simGame,
              pdScore: loc.simScore,
              pdExclusions: loc.simExclusions,
              pdTimeout: loc.simTimeout,
              pdLap: loc.simLap,
              pdTotal: loc.simTotal,
              pdLaps: loc.simLaps,
              pdTimeOfDay: loc.simTimeOfDay,
            ),
          ),
        ),
      );

  Future<void> _password() async {
    final loc = AppLocalizations.of(context)!;
    final result = await showDialog<_PasswordResult>(
      context: context,
      builder: (_) => _PasswordDialog(hasPassword: _key != null),
    );
    if (result == null) return;
    final prefs = await SharedPreferences.getInstance();
    if (result.remove) {
      await prefs.remove(_keyKey);
      setState(() => _key = null);
      _snack(loc.phoneDisplayPasswordRemoved);
      return;
    }
    final hex = await deriveDisplayKey(result.password, _deviceId);
    await prefs.setString(_keyKey, hex);
    if (!mounted) return;
    setState(() => _key = hexToBytes(hex));
    _snack(loc.phoneDisplayPasswordSet);
  }

  void _snack(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final link = _link;
    final ip = link == null || link.ownIps.isEmpty ? '–' : link.ownIps.first;
    final status = link == null
        ? ''
        : link.error != null
            ? loc.phoneDisplayPortBusy
            : link.connected
                ? loc.phoneDisplayConnected(link.controllerIp ?? '')
                : loc.phoneDisplayWaiting;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _showInfo
          ? AppBar(
              title: Text(loc.phoneDisplayTitle),
              actions: [
                IconButton(
                  icon: Icon(_ledStyle ? Icons.smartphone : Icons.grid_on),
                  tooltip: _ledStyle ? loc.phoneDisplayNormalStyle : loc.phoneDisplayLedStyle,
                  onPressed: () async {
                    setState(() => _ledStyle = !_ledStyle);
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool(_ledStyleKey, _ledStyle);
                  },
                ),
                IconButton(
                  icon: Icon(_key == null ? Icons.lock_open : Icons.lock),
                  tooltip: loc.phoneDisplayPassword,
                  onPressed: _password,
                ),
              ],
            )
          : null,
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          // Érintésre eltűnik / visszajön a fejléc és a leírás.
          onTap: () => setState(() => _showInfo = !_showInfo),
          child: Column(
            children: [
              Expanded(
                // A telefon saját képe a teljes szélességet kitölti.
                child: _ledStyle ? _ledView(loc) : _normalView(loc),
              ),
              if (_showInfo)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    children: [
                      Text(
                        status,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: link?.error != null
                              ? Theme.of(context).colorScheme.error
                              : Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${loc.phoneDisplayOwnIp}: $ip'
                        '${_key == null ? '' : ' · ${loc.extDisplayStatusLocked}'}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        loc.phoneDisplayHint,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PasswordResult {
  const _PasswordResult(this.password, {this.remove = false});
  final String password;
  final bool remove;
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog({required this.hasPassword});
  final bool hasPassword;

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _controller = TextEditingController();
  bool _hidden = true;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _ok() {
    final loc = AppLocalizations.of(context)!;
    final pw = _controller.text;
    if (pw.length < minDisplayPasswordLength) {
      setState(() => _error = loc.extDisplayPasswordTooShort(minDisplayPasswordLength));
      return;
    }
    Navigator.of(context).pop(_PasswordResult(pw));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return AlertDialog(
      scrollable: true,
      title: Text(loc.phoneDisplayPassword),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(loc.phoneDisplayPasswordHint),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: _hidden,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: loc.extDisplayPasswordLabel,
              errorText: _error,
              suffixIcon: IconButton(
                icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _hidden = !_hidden),
              ),
            ),
            onSubmitted: (_) => _ok(),
          ),
        ],
      ),
      actions: [
        if (widget.hasPassword)
          TextButton(
            onPressed: () => Navigator.of(context).pop(const _PasswordResult('', remove: true)),
            child: Text(loc.phoneDisplayPasswordRemove),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(loc.cancelButton),
        ),
        FilledButton(onPressed: _ok, child: Text(loc.saveButton)),
      ],
    );
  }
}
