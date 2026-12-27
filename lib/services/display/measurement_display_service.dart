import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding, WidgetsBindingObserver;
import 'package:shared_preferences/shared_preferences.dart';

import '../background_mode.dart';
import 'display_key.dart';
import 'led_frame.dart';
import 'phone_display_link.dart' show displaySearchTargets, localIpv4Addresses;
import 'udp_auth.dart';

enum ExternalDisplayKind { led, phone }

/// Egy kijelző, amelyre a RadRecon a mért értéket küldi.
class ExternalDisplay {
  ExternalDisplay({
    required this.ip,
    this.id,
    this.kind = ExternalDisplayKind.led,
    this.name = '',
    this.brightness = 60,
    this.orientation = 0,
  });

  String ip;

  /// Saját név (például „Bejárat”), üres: az IP-cím látszik.
  String name;

  /// A legutóbb beállított fényerő (1..255) és forgatás (0..3). A kijelző
  /// megjegyzi őket, de lekérdezni nem lehet, ezért itt is tároljuk.
  int brightness;
  int orientation;

  /// Az akku feszültsége és a jelzési határa mV-ban a heartbeatből.
  int? batteryMv;
  int? batteryLowMv;

  /// Be van-e kapcsolva a kép (7-es / 14-es parancs). Nem tárolódik: a
  /// kijelző újraindulva bekapcsolva indul.
  bool on = true;

  String get label => name.isEmpty ? ip : name;

  /// Gyári azonosító (a jelszóból számolt kulcshoz), ha ismert.
  String? id;
  ExternalDisplayKind kind;

  /// Mikor jelentkezett utoljára (heartbeat, köszönés, elutasítás).
  int lastSeenMs = 0;

  /// A kijelző jelszóval védett, és a RadRecon kulcsát nem fogadta el.
  /// Mikor utasította el utoljára a parancsunkat (E,AUTH), és mikor küldtünk
  /// neki utoljára. A heartbeat nem bizonyítja az elfogadást: a kijelző minden
  /// korábbi vezérlőjének küldi, akkor is, ha a mostani parancsokat elutasítja.
  int lastRefusedMs = 0;
  int lastSentMs = 0;

  /// Elutasítja-e a parancsainkat: igen, ha a legutóbbi küldésünkre E,AUTH
  /// jött, vagy a küldés óta még nem telt el 3 másodperc egy friss elutasítás
  /// után. Ha a küldés után 3 másodpercig nem jön elutasítás, elfogadta.
  bool get refused {
    if (lastRefusedMs == 0) return false;
    if (lastRefusedMs >= lastSentMs) return true;
    final now = DateTime.now().millisecondsSinceEpoch;
    return now - lastSentMs < 3000 && lastSentMs - lastRefusedMs < 15000;
  }

  Map<String, dynamic> toJson() => {
        'ip': ip,
        if (id != null) 'id': id,
        'kind': kind.name,
        if (name.isNotEmpty) 'name': name,
        'brightness': brightness,
        'orientation': orientation,
      };

  static ExternalDisplay? fromJson(Object? j) {
    if (j is! Map) return null;
    final ip = j['ip'];
    if (ip is! String || InternetAddress.tryParse(ip) == null) return null;
    final id = j['id'];
    final name = j['name'];
    final b = j['brightness'];
    final o = j['orientation'];
    return ExternalDisplay(
      ip: ip,
      id: id is String && id.isNotEmpty ? id : null,
      kind: j['kind'] == 'phone' ? ExternalDisplayKind.phone : ExternalDisplayKind.led,
      name: name is String ? name : '',
      brightness: b is int && b >= 1 && b <= 255 ? b : 60,
      orientation: o is int && o >= 0 && o <= 3 ? o : 0,
    );
  }
}

enum DisplayUnlockResult { success, wrongPassword, noId, tooShort, noAnswer }

/// Egy mért érték a kijelzőknek (a megjelenített csatornáé, alapegységben).
class LedSnapshot {
  const LedSnapshot({
    required this.value,
    required this.reading,
    required this.unit,
    required this.history,
    this.warning,
    this.alarm,
  });

  final double value;

  /// A műszerkijelzőn látható formában (a görgető szöveghez).
  final String reading;
  final String unit;
  final List<double> history;
  final double? warning;
  final double? alarm;
}

/// A mért érték küldése a TimerSidekick/MatchSidekick LED-kijelzőire és a
/// telefonos kijelzőkre, ugyanazon a protokollon (UDP 6327/6328, HMAC-keret).
///
/// A kijelző csak keresésre vagy kézzel megadott címmel kerül a listára, így
/// egy törölt kijelző nem jön vissza magától. A jelszóval védett kijelző a
/// TSK/MSK-ban beállított jelszóval oldható fel: a kulcs ugyanaz.
class MeasurementDisplayService extends ChangeNotifier {
  MeasurementDisplayService._();

  static final instance = MeasurementDisplayService._();

  static const commandPort = 6327;
  static const eventPort = 6328;
  static const _prefsKey = 'measurement_displays_v1';

  /// Ennyi ideig fogadjuk el az ismeretlen kijelzők jelentkezését keresés
  /// vagy kézi felvétel után.
  static const _discoveryMs = 15000;

  /// Ennyi csend után a kijelző nem elérhető.
  static const onlineMs = 15000;

  /// Azonos képet legfeljebb ennyi időnként küldünk újra.
  static const _repeatMs = 5000;

  bool enabled = false;
  LedLayout layout = LedLayout.valueBars;
  bool alarmBlink = true;
  bool alarmBeep = false;

  /// A normál szint színe (a TSK színkódjai, 4 = zöld).
  int colorCode = 4;

  final List<ExternalDisplay> displays = [];
  final Map<String, String> _keys = {};
  final UdpCounter _counter = UdpCounter();

  /// Nem sikerült megnyitni a 6328-as portot (például ugyanezen a telefonon
  /// fut a TimerSidekick vagy a MatchSidekick).
  Object? listenError;

  bool _scanning = false;
  bool get scanning => _scanning;

  Future<void>? _loading;
  RawDatagramSocket? _rx;
  Future<RawDatagramSocket>? _tx;
  Future<RawDatagramSocket>? _probe;
  int _acceptUntilMs = 0;
  String? _lastCommand;
  int _lastSentMs = 0;
  LedLevel _lastLevel = LedLevel.normal;
  final Map<String, int> _refusedRetryMs = {};
  final Set<String> _resolving = {};

  int _now() => DateTime.now().millisecondsSinceEpoch;

  // ------------------------------------------------------- tájékoztató tábla

  /// A kint lévő tábla parancsa, `null`, ha nincs.
  String? _signCommand;
  final Set<String> _signIps = {};
  Timer? _signTimer;

  bool get signActive => _signCommand != null;

  /// Melyik kijelzőkön látszik most a tábla.
  Set<String> get signIps => Set.unmodifiable(_signIps);

  /// A tábla utolsó beállítása (a képernyő ezzel nyílik meg).
  Map<String, dynamic> lastSign = const {};

  /// A tábla kiírása a megadott kijelzőkre. Ezeken a mért érték szünetel,
  /// amíg a tábla kint van; 10 másodpercenként újraküldjük, hogy egy
  /// újraindult kijelző is megkapja.
  Future<void> showSign(String command, Iterable<String> ips, Map<String, dynamic> settings) async {
    await start();
    final stopped = _signIps.difference(ips.toSet());
    _signCommand = command;
    _signIps
      ..clear()
      ..addAll(ips);
    lastSign = settings;
    _lastCommand = null;
    await _save();
    for (final ip in stopped) {
      await _send(ip, _blankSign);
    }
    await _resendSign();
    _signTimer?.cancel();
    _signTimer = Timer.periodic(const Duration(seconds: 10), (_) => _resendSign());
    notifyListeners();
  }

  /// A tábla levétele; a mért érték (ha be van kapcsolva) a következő
  /// méréssel visszajön.
  Future<void> stopSign() async {
    _signTimer?.cancel();
    _signTimer = null;
    final ips = List.of(_signIps);
    _signCommand = null;
    _signIps.clear();
    _lastCommand = null;
    for (final ip in ips) {
      await _send(ip, _blankSign);
    }
    notifyListeners();
  }

  /// Üres tábla: a kijelző sötét marad, amíg új parancs nem jön.
  static const _blankSign = '31,0,1,1,0,1,65,,a';

  Future<void> _resendSign() async {
    final cmd = _signCommand;
    if (cmd == null) return;
    for (final ip in List.of(_signIps)) {
      await _send(ip, cmd);
    }
  }

  Future<void> ensureLoaded() => _loading ??= _load();

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw == null) return;
      final j = jsonDecode(raw);
      if (j is! Map) return;
      enabled = j['enabled'] == true;
      final l = j['layout'];
      if (l is int && l >= 0 && l < LedLayout.values.length) layout = LedLayout.values[l];
      alarmBlink = j['blink'] != false;
      alarmBeep = j['beep'] == true;
      final c = j['color'];
      // A 10-es szín már nem választható (lásd ledPickerColorCodes).
      if (c is int && c >= 1 && c <= 10) colorCode = c == 10 ? 7 : c;
      final list = j['displays'];
      if (list is List) {
        for (final d in list) {
          final e = ExternalDisplay.fromJson(d);
          if (e != null && displays.every((x) => x.ip != e.ip)) displays.add(e);
        }
      }
      final sign = j['sign'];
      if (sign is Map) lastSign = Map<String, dynamic>.from(sign);
      final keys = j['keys'];
      if (keys is Map) {
        keys.forEach((k, v) {
          if (k is String && v is String && isKeyHex(v)) _keys[k] = v.toLowerCase();
        });
      }
    } catch (_) {
      // Sérült beállítás: üresen indulunk.
    }
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _prefsKey,
        jsonEncode({
          'enabled': enabled,
          'layout': layout.index,
          'blink': alarmBlink,
          'beep': alarmBeep,
          'color': colorCode,
          'displays': [for (final d in displays) d.toJson()],
          'keys': _keys,
          'sign': lastSign,
        }),
      );
    } catch (_) {}
  }

  /// Beállítások módosítása; a következő mérés már így megy ki.
  Future<void> configure({
    bool? enabled,
    LedLayout? layout,
    bool? alarmBlink,
    bool? alarmBeep,
    int? colorCode,
  }) async {
    if (enabled != null) this.enabled = enabled;
    if (layout != null) this.layout = layout;
    if (alarmBlink != null) this.alarmBlink = alarmBlink;
    if (alarmBeep != null) this.alarmBeep = alarmBeep;
    if (colorCode != null) this.colorCode = colorCode;
    _lastCommand = null;
    notifyListeners();
    await _save();
    if (this.enabled) await start();
    // A kép, a szín vagy a villogás váltásakor az elérhető kijelzők azonnal
    // mutatják, hogyan néz ki (a következő mért érték felülírja).
    if (layout != null || colorCode != null || alarmBlink != null) {
      // A villogás csak riasztási szinten látszik: ahhoz riasztó példaérték.
      await previewSettings(alarm: alarmBlink != null);
    }
  }

  bool isOnline(ExternalDisplay d) => _now() - d.lastSeenMs < onlineMs;

  bool hasKey(ExternalDisplay d) => d.id != null && _keys.containsKey(d.id);

  List<int>? _keyFor(String ip) {
    final d = _find(ip);
    final id = d?.id;
    final hex = id == null ? null : _keys[id];
    return hex == null ? null : hexToBytes(hex);
  }

  ExternalDisplay? _find(String ip) {
    for (final d in displays) {
      if (d.ip == ip) return d;
    }
    return null;
  }

  // ---------------------------------------------------------------- hálózat

  /// Igaz, amíg futó automatikus mérés küld a kijelzőkre: ilyenkor (automatikus
  /// háttér-beállításnál) háttérben sem engedi el a portot.
  bool holdInBackground = false;

  bool _suspended = false;
  _Lifecycle? _lifecycle;

  /// Háttérbe kerüléskor a 6328-as port felszabadul, hogy ugyanezen a
  /// telefonon a TimerSidekick vagy a MatchSidekick megkaphassa (iOS-en a
  /// felfüggesztett app socketje különben foglalva marad). Előtérben újra
  /// megnyílik, ha kell.
  void _onLifecycle(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        if (_rx == null) return;
        // A „Háttérben” beállítás szerint: „Mindig fut” esetén megtartja,
        // automatikusan csak a futó mérés idejére.
        final mode = BackgroundModeController.mode.value;
        if (mode == BackgroundMode.alwaysRun) return;
        if (mode == BackgroundMode.automatic && holdInBackground) return;
        _suspended = true;
        final rx = _rx;
        _rx = null;
        rx?.close();
        unawaited(_closeSender());
      case AppLifecycleState.resumed:
        if (!_suspended) return;
        _suspended = false;
        unawaited(reopen());
      case AppLifecycleState.inactive:
        break;
    }
  }

  /// A visszajelzések fogadása (heartbeat, köszönés, elutasítás).
  Future<void> start() async {
    await ensureLoaded();
    _lifecycle ??= _Lifecycle(_onLifecycle)..attach();
    if (_suspended) return; // háttérben nem nyitjuk újra
    if (_rx != null) return;
    try {
      final rx = await RawDatagramSocket.bind(InternetAddress.anyIPv4, eventPort);
      _rx = rx;
      listenError = null;
      rx.listen(
        (event) {
          if (event != RawSocketEvent.read) return;
          for (var d = rx.receive(); d != null; d = rx.receive()) {
            handleMessage(
              d.address.address,
              utf8.decode(d.data, allowMalformed: true).trim(),
            );
          }
        },
        onError: (Object _) {},
        onDone: () {
          if (identical(_rx, rx)) _rx = null;
        },
      );
    } catch (e) {
      listenError = e;
    }
    notifyListeners();
  }

  /// Előtérbe visszatéréskor: iOS-en a háttérben a socket érvénytelenné válhat.
  Future<void> reopen() async {
    final rx = _rx;
    _rx = null;
    rx?.close();
    await _closeSender();
    if (enabled || displays.isNotEmpty) await start();
  }

  ExternalDisplay? _accept(String ip) {
    final known = _find(ip);
    if (known != null) return known;
    if (_now() > _acceptUntilMs) return null;
    final d = ExternalDisplay(ip: ip);
    displays.add(d);
    unawaited(_save());
    return d;
  }

  /// Egy bejövő csomag (tesztelhető socket nélkül).
  @visibleForTesting
  void handleMessage(String ip, String msg) {
    final now = _now();
    if (msg.startsWith('H,')) {
      final d = _accept(ip);
      if (d == null) return;
      d.lastSeenMs = now;
      for (final part in msg.split(',')) {
        if (part == 'PH=1') _setKind(d, ExternalDisplayKind.phone);
        if (part.startsWith('BAT=')) d.batteryMv = int.tryParse(part.substring(4));
        if (part.startsWith('BL=')) d.batteryLowMv = int.tryParse(part.substring(3));
      }
    } else if (msg.startsWith('P,')) {
      final d = _accept(ip);
      if (d == null) return;
      d.lastSeenMs = now;
      _setKind(d, ExternalDisplayKind.phone);
      for (final part in msg.split(',')) {
        if (part.startsWith('ID=') && part.length > 3) _setId(d, part.substring(3));
      }
    } else if (msg == 'E,AUTH') {
      final d = _accept(ip);
      if (d == null) return;
      d.lastSeenMs = now;
      d.lastRefusedMs = now;
      if (d.id == null && d.kind == ExternalDisplayKind.led) unawaited(_resolveId(d));
    } else if (msg.startsWith('E,STALE,')) {
      final floor = int.tryParse(msg.substring(8));
      if (floor != null) _counter.raiseTo(floor);
      return;
    } else if (msg == 'X,BYE') {
      final d = _find(ip);
      if (d == null) return;
      d.lastSeenMs = 0;
    } else if (InternetAddress.tryParse(msg) != null) {
      // Párosítatlan LED-kijelző hirdeti a címét.
      final d = _accept(ip);
      if (d == null) return;
      d.lastSeenMs = now;
    } else {
      return; // gombnyomás, érzékelőadat: nem kell
    }
    notifyListeners();
  }

  void _setKind(ExternalDisplay d, ExternalDisplayKind k) {
    if (d.kind == k) return;
    d.kind = k;
    unawaited(_save());
  }

  void _setId(ExternalDisplay d, String id) {
    if (d.id == id) return;
    d.id = id;
    unawaited(_save());
  }

  Future<void> _resolveId(ExternalDisplay d) async {
    if (!_resolving.add(d.ip)) return;
    try {
      final id = await fetchDisplayId(d.ip);
      if (id != null) {
        _setId(d, id);
        notifyListeners();
      }
    } finally {
      _resolving.remove(d.ip);
    }
  }

  Future<RawDatagramSocket> _bindSender() =>
      RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);

  Future<void> _closeSender() async {
    for (final f in [_tx, _probe]) {
      try {
        (await f)?.close();
      } catch (_) {}
    }
    _tx = null;
    _probe = null;
  }

  String _sign(String ip, String command) {
    final key = _keyFor(ip);
    return key == null ? command : signUdpCommand(key, command, _counter.next());
  }

  Future<bool> _send(String ip, String command) async {
    final target = InternetAddress.tryParse(ip);
    if (target == null) return false;
    _find(ip)?.lastSentMs = _now();
    try {
      final socket = await (_tx ??= _bindSender());
      final data = utf8.encode(_sign(ip, command));
      // macOS/iOS: egy korábbi elérhetetlen cím hibája a socketen marad, és a
      // következő küldés 0 bájtot ad: néhányszor újrapróbáljuk.
      for (var i = 0; i < 4; i++) {
        if (socket.send(data, target, commandPort) == data.length) return true;
      }
      return false;
    } catch (_) {
      final pending = _tx;
      _tx = null;
      try {
        (await pending)?.close();
      } catch (_) {}
      return false;
    }
  }

  Future<void> _sendProbe(RawDatagramSocket socket, String ip) async {
    final target = InternetAddress.tryParse(ip);
    if (target == null) return;
    try {
      socket.send(utf8.encode(_sign(ip, ' ')), target, commandPort);
    } catch (_) {}
  }

  /// Végigkérdezi a helyi hálózatot. A kijelzők egy üres csomagra
  /// heartbeattel (vagy jelszavas kijelzőnél `E,AUTH`-tal), a telefonos
  /// kijelzők köszönéssel felelnek.
  Future<void> scan() async {
    if (_scanning) return;
    await start();
    _scanning = true;
    _acceptUntilMs = _now() + _discoveryMs;
    notifyListeners();
    try {
      final targets = <String>{};
      for (final own in await localIpv4Addresses()) {
        targets.addAll(displaySearchTargets(own));
      }
      final socket = await (_probe ??= _bindSender());
      for (var pass = 0; pass < 2; pass++) {
        if (pass > 0) await Future<void>.delayed(const Duration(milliseconds: 1500));
        var n = 0;
        for (final ip in targets) {
          await _sendProbe(socket, ip);
          if (++n % 32 == 0) await Future<void>.delayed(const Duration(milliseconds: 15));
        }
      }
      for (final d in displays) {
        await _send(d.ip, ' ');
      }
      await Future<void>.delayed(const Duration(seconds: 3));
    } catch (_) {
      final pending = _probe;
      _probe = null;
      try {
        (await pending)?.close();
      } catch (_) {}
    } finally {
      _scanning = false;
      notifyListeners();
    }
  }

  /// Kijelző felvétele kézzel megadott címmel.
  Future<bool> addIp(String ip) async {
    final addr = InternetAddress.tryParse(ip.trim());
    if (addr == null || addr.type != InternetAddressType.IPv4) return false;
    await start();
    final a = addr.address;
    if (_find(a) == null) {
      displays.add(ExternalDisplay(ip: a));
      await _save();
    }
    _acceptUntilMs = _now() + _discoveryMs;
    await _send(a, ' ');
    notifyListeners();
    return true;
  }

  Future<void> remove(ExternalDisplay d) async {
    displays.remove(d);
    _signIps.remove(d.ip);
    _lastCommand = null;
    notifyListeners();
    await _save();
  }

  // ------------------------------------------------------ kijelző-beállítások

  /// Fényerő (1..255). A kijelző 2 másodperc után el is menti.
  Future<void> setBrightness(ExternalDisplay d, int value) async {
    d.brightness = value.clamp(1, 255);
    await _send(d.ip, '13,${d.brightness},a');
    notifyListeners();
    await _save();
  }

  /// Forgatás: 0 fel, 1 jobbra 90°, 2 fejjel lefelé, 3 balra 90°. A kijelző elmenti.
  Future<void> setOrientation(ExternalDisplay d, int value) async {
    d.orientation = value.clamp(0, 3);
    await _send(d.ip, '17,${d.orientation},a');
    notifyListeners();
    await _save();
  }

  /// Állapot-próba: üres csomag minden kijelzőnek. A jelszavas kijelző erre
  /// E,AUTH-tal felel, ha nem ismerjük a kulcsát, így a lista pontos marad.
  Future<void> probeAll() async {
    await start();
    for (final d in List.of(displays)) {
      await _send(d.ip, ' ');
    }
  }

  /// Az automatikus mérés leállt: a mért értéket mutató kijelzők elsötétülnek,
  /// hogy ne maradjon rajtuk régi adat. A tábla, ha kint van, marad.
  Future<void> clearMeasurement() async {
    final had = _lastCommand != null || _lastSentMs > 0;
    _lastCommand = null;
    _lastSentMs = 0;
    _lastLevel = LedLevel.normal;
    if (!enabled || !had) return;
    for (final d in List.of(displays)) {
      if (_signIps.contains(d.ip)) continue;
      await _send(d.ip, _blankSign);
    }
  }

  /// A kép be- vagy kikapcsolása (a kijelző hálózaton marad).
  Future<void> setPower(ExternalDisplay d, bool on) async {
    d.on = on;
    await _send(d.ip, on ? '14,a' : '7,a');
    _lastCommand = null;
    notifyListeners();
  }

  /// Rövid sípolás próbaként.
  Future<void> testBuzzer(ExternalDisplay d) => _send(d.ip, '27,300,2500,a');

  Future<void> rename(ExternalDisplay d, String name) async {
    d.name = name.trim();
    notifyListeners();
    await _save();
  }

  /// Li-ion cella közelítő töltöttsége a feszültségéből (mint a TimerSidekickben).
  static int batteryPercent(int mv) {
    const curve = [
      (3300, 0), (3500, 8), (3600, 18), (3700, 35), (3800, 52), //
      (3900, 67), (4000, 80), (4100, 91), (4200, 100),
    ];
    if (mv <= curve.first.$1) return 0;
    for (var i = 1; i < curve.length; i++) {
      final (hiMv, hiPct) = curve[i];
      if (mv > hiMv) continue;
      final (loMv, loPct) = curve[i - 1];
      return (loPct + (hiPct - loPct) * (mv - loMv) / (hiMv - loMv)).round();
    }
    return 100;
  }

  /// Feloldás a kijelző jelszavával (amit a TimerSidekickben vagy a
  /// MatchSidekickben állítottak be).
  Future<DisplayUnlockResult> unlock(ExternalDisplay d, String password) async {
    if (password.length < minDisplayPasswordLength) return DisplayUnlockResult.tooShort;
    var id = d.id;
    if (id == null && d.kind == ExternalDisplayKind.led) {
      id = await fetchDisplayId(d.ip);
      if (id != null) _setId(d, id);
    }
    if (id == null) return DisplayUnlockResult.noId;
    final hex = await deriveDisplayKey(password, id);
    final previous = _keys[id];
    _keys[id] = hex;
    _refusedRetryMs.remove(d.ip);
    // Rossz kulcsra a kijelző azonnal E,AUTH-ot küld. Ha 3 másodpercig nem
    // jön, a kulcs jó; hogy egyáltalán elérhető-e, azt a heartbeat (LED:
    // 4-6 másodpercenként) vagy a telefon köszönése mutatja.
    final sentAt = _now();
    await _send(d.ip, ' ');
    for (var i = 0; i < 28; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (d.lastRefusedMs >= sentAt) break;
      if (i >= 12 && d.lastSeenMs >= sentAt) break;
      if (i == 8) await _send(d.ip, ' ');
    }
    if (d.lastRefusedMs >= sentAt) {
      if (previous == null) {
        _keys.remove(id);
      } else {
        _keys[id] = previous;
      }
      notifyListeners();
      return DisplayUnlockResult.wrongPassword;
    }
    _lastCommand = null;
    await _save();
    notifyListeners();
    // Nem felelt: a kulcs megmarad, ha a kijelző visszajön, működik vele.
    return d.lastSeenMs < sentAt ? DisplayUnlockResult.noAnswer : DisplayUnlockResult.success;
  }

  /// A kijelző elfelejtett kulcsa (például ha a jelszót azóta törölték).
  Future<void> forgetKey(ExternalDisplay d) async {
    final id = d.id;
    if (id == null) return;
    _keys.remove(id);
    _lastCommand = null;
    notifyListeners();
    await _save();
  }

  // ---------------------------------------------------------------- küldés

  /// A kijelzők képe egy mért értékből (az előnézet is ezt rajzolja).
  String commandFor(LedSnapshot s) {
    final level = ledLevelOf(s.value, warning: s.warning, alarm: s.alarm);
    return ledMeasurementCommand(
      layout: layout,
      level: level,
      blink: alarmBlink,
      colorCode: colorCode,
      text: layout == LedLayout.scroll
          ? ledScrollText(s.reading, s.unit)
          : ledValueText(s.value),
      bars: layout == LedLayout.valueBars
          ? ledBars(s.history, warning: s.warning, alarm: s.alarm)
          : '',
      unit: s.unit,
    );
  }

  /// Az automatikus mérés hívja minden új értékkel.
  Future<void> publish(LedSnapshot s) async {
    if (!enabled) return;
    await ensureLoaded();
    if (displays.isEmpty) return;
    await start();
    final now = _now();
    final command = commandFor(s);
    final level = ledLevelOf(s.value, warning: s.warning, alarm: s.alarm);
    final beep = alarmBeep && level == LedLevel.alarm && _lastLevel != LedLevel.alarm;
    _lastLevel = level;
    if (command == _lastCommand && now - _lastSentMs < _repeatMs && !beep) return;
    _lastCommand = command;
    _lastSentMs = now;
    for (final d in List.of(displays)) {
      if (_signIps.contains(d.ip)) continue; // ott most a tábla látszik
      // Egy elutasító kijelzőt csak ritkán próbálunk újra, hogy ne terheljük.
      if (d.refused && !hasKey(d)) {
        final at = _refusedRetryMs[d.ip] ?? 0;
        if (now - at < 10000) continue;
        _refusedRetryMs[d.ip] = now;
      }
      await _send(d.ip, command);
      if (beep) await _send(d.ip, '27,500,2500,a');
    }
  }

  /// Próbakép minden elérhető kijelzőre, amelyen nincs kint tábla.
  Future<void> previewSettings({bool alarm = false}) async {
    await start();
    for (final d in List.of(displays)) {
      if (!isOnline(d) || _signIps.contains(d.ip)) continue;
      await sendTest(d, alarm: alarm);
    }
  }

  /// Próbakép egy kijelzőre: a beállított képpel egy példaértéket mutat.
  Future<void> sendTest(ExternalDisplay d, {bool alarm = false}) async {
    await start();
    final value = alarm ? 0.34 : 0.21;
    final sample = [0.11, 0.12, 0.13, 0.12, 0.14, 0.16, 0.19, 0.22, 0.25, 0.27,
        0.3, 0.34, 0.31, 0.28, 0.24, value];
    await _send(
      d.ip,
      commandFor(LedSnapshot(
        value: value,
        reading: alarm ? '0.34' : '0.21',
        unit: 'µSv/h',
        history: sample,
        warning: 0.25,
        alarm: 0.3,
      )),
    );
    _lastCommand = null;
  }
}

/// Az app előtérbe és háttérbe kerülésének figyelése a szolgáltatásnak.
class _Lifecycle with WidgetsBindingObserver {
  _Lifecycle(this.onChange);

  final void Function(AppLifecycleState) onChange;

  void attach() => WidgetsBinding.instance.addObserver(this);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => onChange(state);
}
