/// A telefon mint kijelző: a LED-kijelző firmware-ének (1.1.25) megfelelője,
/// a TimerSidekick, a MatchSidekick és a RadRecon közös magja (a `display_sim`
/// mappa mindhárom appban azonos: a TimerSidekickben szerkesztendő, onnan
/// másolandó). A firmware képernyőt érintő parancsait értelmezi: 7 és 14
/// (ki/be), 10 (régi időmérő, azonosító), 13 (fényerő), 15 (pontos idő), 16
/// (tartalom), 17 (forgatás), 18 (beállítás), 19 (önálló időmérő), 21 és 22
/// (meccs, időkérés), 27 (hangjelzés), 29 (pontszám), 30 (mért érték), 31
/// (tábla), 32 (forgalmi lámpa). A saját órájából számol tovább, így egy
/// elveszett csomag nem állítja meg. Tiszta logika: hálózat és felület nélkül
/// tesztelhető. Az idő mindenhol egy monoton óra ezredmásodperce.
library;

import 'dart:convert';

import 'led_frame.dart';
import 'led_sign.dart';

/// Mit mutasson a kijelző (a 18-as parancs kódjai).
enum PhoneDisplayContent { primary, clock, score, timeOfDay, exclusions }

/// Melyik app vezérel: a TimerSidekick időmérője (10, 19) vagy meccs (21).
enum PhoneDisplaySource { none, timer, match }

/// Ami az időt eltakarja, mint a firmware-ben: mért érték (30), tábla (31)
/// vagy forgalmi lámpa (32). A tartalmat állító parancs (10, 15, 16, 18) véget
/// vet neki, az időmérő-parancsok (19, 21, 22) nem.
enum PhoneDisplayOverlay { none, measurement, sign, traffic }

class PhoneDisplay {
  PhoneDisplay({this.onBuzz});

  /// Hangjelzés: hossz (ms) és magasság (Hz, 0 = állandó jel).
  void Function(int ms, int hz)? onBuzz;

  /// Ennyi ideig látszik az azonosító szám.
  static const idMs = 5000;

  /// Mint a firmware-ben: a telefon "lejárt" csomagja kicsit megelőzheti a
  /// helyi órát, és a jel nem szólhat kétszer.
  static const _endToleranceMs = 1500;
  static const _maxBuzzMs = 5000;

  // Beállítások (18)
  PhoneDisplayContent content = PhoneDisplayContent.primary;
  bool on = true;
  /// A kép elforgatása negyedfordulatokban, az óramutató járása szerint
  /// (0: felfelé, 1: jobbra, 2: fejjel lefelé, 3: balra), mint a LED-kijelzőn.
  int quarterTurns = 0;
  int brightness = 255;
  int colorCode = 1;

  PhoneDisplaySource source = PhoneDisplaySource.none;
  PhoneDisplayOverlay overlay = PhoneDisplayOverlay.none;

  /// A 30-as parancs képe (mért érték), ha az látszik.
  LedMeasurementFrame? measurement;

  /// A 31-es parancs képe (tábla), ha az látszik.
  LedSignFrame? sign;

  /// Mikor jött az utolsó 30-as vagy 31-es (a görgetés és villogás kezdete).
  int overlayAt = 0;

  /// Az utolsó alkalmazott sorszám, a heartbeat küldi vissza (`Q=`).
  int appliedSeq = 0;

  int _anchor = 0;
  bool _running = false;
  bool _up = true;

  // Időmérő (19)
  int _lap = 0;
  int _total = 0;
  int laps = 0;
  int _buzzMs = 0;
  int _buzzHz = 0;
  int? _buzzedAt;

  // Meccs (21, 29)
  int _shot = 0;
  bool _shotRunning = true;
  int _period = 0;
  int _ex1 = 0;
  int _ex2 = 0;
  int scoreOne = 0;
  int scoreTwo = 0;

  /// Volt-e már támadóidő: ahol a sportág nem használja, ott nem látszik.
  bool hasShotClock = false;

  // Időkérés (22)
  int _timeout = 0;
  int? _timeoutAnchor;

  int _id = 0;
  int? _idAt;

  // Lámpa és tábla (32)
  int _trafficCode = 0;
  bool _trafficBlink = false;
  int _trafficTimeoutMs = 0;
  int _trafficAt = 0;

  /// A lámpa sárgája, amire a jel elmaradásakor vált (mint a firmware).
  static const trafficFailsafeCode = 5;
  static const trafficBlinkMs = 500;

  /// Lámpa vagy tábla: a kép kódja és hogy most látszik-e (villogás).
  /// `null`, ha nem lámpa módban van. A jel elmaradásakor villogó sárga.
  ({int code, bool visible})? trafficView(int now) {
    if (overlay != PhoneDisplayOverlay.traffic) return null;
    var code = _trafficCode;
    var blink = _trafficBlink;
    if (_trafficTimeoutMs > 0 && now - _trafficAt > _trafficTimeoutMs) {
      code = trafficFailsafeCode;
      blink = true;
    }
    final visible = !blink || (now ~/ trafficBlinkMs).isEven;
    return (code: code, visible: visible);
  }

  bool get running => _running;

  /// Amit a LED-kijelző is eltárol (tájolás, fényerő, mit mutasson): a
  /// telefon újraindítás után is így kezd, mielőtt a vezérlő jelentkezne.
  String get savedState => jsonEncode({
        'turns': quarterTurns,
        'brightness': brightness,
        'content': content.index,
      });

  void restoreState(String? json) {
    try {
      final m = json == null ? null : jsonDecode(json);
      if (m is! Map) return;
      final turns = m['turns'];
      if (turns is int && turns >= 0 && turns <= 3) quarterTurns = turns;
      final level = m['brightness'];
      if (level is int) brightness = _clamp(level, 1, 255);
      final c = m['content'];
      if (c is int && c >= 0 && c < PhoneDisplayContent.values.length) {
        content = PhoneDisplayContent.values[c];
      }
    } on FormatException {
      // sérült mentés: az alapértékek maradnak
    }
  }

  int _elapsed(int now) => _running ? now - _anchor : 0;

  static int _floor0(int v) => v < 0 ? 0 : v;

  static int _clamp(int v, int low, int high) =>
      v < low ? low : (v > high ? high : v);

  /// A meccs órái felfelé kerekítenek, ahogy a vezérlő telefon is: a 20 egy
  /// teljes másodpercig látszik, a 0 csak a valódi végén.
  static int _ceilSeconds(int ms) => ms <= 0 ? 0 : (ms + 999) ~/ 1000;

  // -------------------------------------------------------------------------
  // Pillanatnyi értékek (előtte a [tick] hívandó)
  // -------------------------------------------------------------------------

  /// Kör- és összidő másodpercben, lefelé kerekítve (mint a TimerSidekick).
  int lapSeconds(int now) => _floor0(_lap + _elapsed(now)) ~/ 1000;

  int totalSeconds(int now) =>
      _floor0(_up ? _total + _elapsed(now) : _total - _elapsed(now)) ~/ 1000;

  int shotSeconds(int now) =>
      _ceilSeconds(_shot - (_shotRunning ? _elapsed(now) : 0));

  int periodSeconds(int now) =>
      _ceilSeconds(_up ? _period + _elapsed(now) : _period - _elapsed(now));

  int exclusionOneSeconds(int now) => _ceilSeconds(_ex1 - _elapsed(now));
  int exclusionTwoSeconds(int now) => _ceilSeconds(_ex2 - _elapsed(now));

  /// A futó időkérésből hátralévő idő, `null`, ha nincs.
  int? timeoutSeconds(int now) {
    final anchor = _timeoutAnchor;
    if (anchor == null) return null;
    final left = _timeout - (now - anchor);
    return left <= 0 ? null : _ceilSeconds(left);
  }

  /// A kijelző sorszáma, amíg az azonosítás tart.
  int? identity(int now) {
    final at = _idAt;
    return at == null || now - at >= idMs ? null : _id;
  }

  /// Rendszeresen hívandó: a lejárt visszaszámláló megáll, és jelez.
  void tick(int now) {
    if (_timeoutAnchor != null && timeoutSeconds(now) == null) {
      _timeoutAnchor = null;
    }
    if (!_running || _up) return;
    if (source == PhoneDisplaySource.timer && _total - _elapsed(now) <= 0) {
      _running = false;
      _total = 0;
      _lap = 0;
      _timerEnded(now);
    } else if (source == PhoneDisplaySource.match &&
        _period - _elapsed(now) <= 0) {
      // A negyed végén minden óra ott áll meg, ahol éppen tart.
      final spent = _elapsed(now);
      if (_shotRunning) _shot = _floor0(_shot - spent);
      _ex1 = _floor0(_ex1 - spent);
      _ex2 = _floor0(_ex2 - spent);
      _period = 0;
      _running = false;
    }
  }

  void _timerEnded(int now) {
    if (_buzzMs <= 0 || !on) return;
    final last = _buzzedAt;
    if (last != null && now - last < _endToleranceMs) return;
    _buzzedAt = now;
    onBuzz?.call(_buzzMs, _buzzHz);
  }

  // -------------------------------------------------------------------------
  // Parancsok
  // -------------------------------------------------------------------------

  /// Egy (már aláírás nélküli) parancs, pl. `18,0,255,1,1,1767225600,a`. Igaz,
  /// ha érvényes kijelző-parancs, akkor is, ha egy telefonon nincs dolga vele
  /// (pl. érzékelő-beállítás).
  bool apply(String command, int now) {
    final head = command.trim().split(',').first;
    // A szöveges parancsok (mért érték, tábla) nem csak számokból állnak.
    if (head == '30') {
      final f = LedMeasurementFrame.tryParse(command);
      if (f == null) return false;
      tick(now);
      _stopClocks();
      if (overlay != PhoneDisplayOverlay.measurement ||
          measurement?.layout != f.layout) {
        overlayAt = now;
      }
      measurement = f;
      sign = null;
      overlay = PhoneDisplayOverlay.measurement;
      return true;
    }
    if (head == '31') {
      final g = LedSignFrame.tryParse(command);
      if (g == null) return false;
      tick(now);
      _stopClocks();
      final old = sign;
      if (overlay != PhoneDisplayOverlay.sign ||
          old == null ||
          old.icon != g.icon ||
          old.mode != g.mode ||
          old.size != g.size ||
          old.pixelMs != g.pixelMs) {
        overlayAt = now;
      }
      sign = g;
      measurement = null;
      overlay = PhoneDisplayOverlay.sign;
      return true;
    }
    final parts = command.trim().split(',');
    if (parts.length < 2 || parts.last != 'a') return false;
    final code = int.tryParse(parts.first);
    if (code == null) return false;
    final v = <int>[];
    for (final p in parts.sublist(1, parts.length - 1)) {
      final n = int.tryParse(p);
      if (n == null) return false;
      v.add(n);
    }
    tick(now);
    switch (code) {
      case 7:
        on = false;
        return true;
      case 14:
        on = true;
        return true;
      case 13:
        if (v.isEmpty) return false;
        brightness = _clamp(v[0], 1, 255);
        return true;
      case 17:
        if (v.isEmpty) return false;
        quarterTurns = v[0] >= 0 && v[0] <= 3 ? v[0] : 0;
        return true;
      case 32:
        if (v.length < 3 || v[0] < 0) return false;
        _stopClocks();
        _endOverlay();
        overlay = PhoneDisplayOverlay.traffic;
        _trafficCode = v[0];
        _trafficBlink = v[1] == 1;
        _trafficTimeoutMs = _clamp(v[2], 0, 60) * 1000;
        _trafficAt = now;
        return true;
      case 10:
        // A 11. mező a tartalom: 0..4 esetén az eltakaró kép véget ér.
        if (v.length > 10 && v[10] >= 0 && v[10] <= 4) _endOverlay();
        return _static(v, now);
      case 15:
        // Pontos idő: a kijelző a napszakot mutatja (az időt a telefon tudja).
        _endOverlay();
        content = PhoneDisplayContent.timeOfDay;
        return true;
      case 16:
        if (v.isEmpty || v[0] < 0 || v[0] > 4) return false;
        _endOverlay();
        content = _contentOf(v[0]);
        return true;
      case 18:
        // Mint a LED-kijelzőn: a 18 a tartalmat állítja, az eltakaró kép
        // (mért érték, tábla, lámpa) véget ér.
        _endOverlay();
        return _settings(v);
      case 19:
        return _timer(v, now);
      case 21:
        return _match(v, now);
      case 22:
        if (v.isEmpty || v[0] < 0) return false;
        _timeout = v[0];
        _timeoutAnchor = v[0] > 0 ? now : null;
        if (v.length > 1 && v[1] > 0) appliedSeq = v[1];
        return true;
      case 27:
        if (v.length < 2 || v[0] < 0) return false;
        onBuzz?.call(_clamp(v[0], 0, _maxBuzzMs), _clamp(v[1], 0, 10000));
        return true;
      case 29:
        if (v.length < 2) return false;
        scoreOne = _clamp(v[0], 0, 99);
        scoreTwo = _clamp(v[1], 0, 99);
        return true;
      // Érzékelők, akku, újraindítás: a telefonnak nincs dolga velük.
      case 11 || 20 || 23 || 24 || 25 || 26 || 28:
        return true;
      default:
        return false;
    }
  }

  /// 18: orientáció, fényerő, tartalom, be/ki, idő. (A pontos időt a telefon a
  /// saját órájából tudja.)
  bool _settings(List<int> v) {
    if (v.length < 4) return false;
    quarterTurns = v[0] >= 0 && v[0] <= 3 ? v[0] : 0;
    brightness = _clamp(v[1], 1, 255);
    content = _contentOf(v[2]);
    on = v[3] == 1;
    return true;
  }

  static PhoneDisplayContent _contentOf(int code) => switch (code) {
        1 => PhoneDisplayContent.clock,
        2 => PhoneDisplayContent.score,
        3 => PhoneDisplayContent.timeOfDay,
        4 => PhoneDisplayContent.exclusions,
        _ => PhoneDisplayContent.primary,
      };

  /// Mint a firmware-ben: a mért érték, a tábla és a lámpa megállítja az
  /// önállóan számoló órákat.
  void _stopClocks() {
    _running = false;
    _timeoutAnchor = null;
  }

  void _endOverlay() {
    overlay = PhoneDisplayOverlay.none;
    measurement = null;
    sign = null;
  }

  /// 10: álló értékek. A 0-s tartalmú csomag a kijelző sorszáma, a többi a
  /// régi időmérő-csomag (kör mp, perc, mp, ..., körök, perc, 255, szín).
  bool _static(List<int> v, int now) {
    if (v.length < 12) return false;
    if (v[11] >= 1 && v[11] <= 10) colorCode = v[11];
    if (v[10] == 0) {
      _id = v[0];
      _idAt = now;
      return true;
    }
    source = PhoneDisplaySource.timer;
    _running = false;
    _up = true;
    _lap = v[0] * 1000;
    _total = (v[1] * 60 + v[2]) * 1000;
    laps = v[8];
    return true;
  }

  /// 19: kör ms, össz ms, felfelé, fut, körök, szín[, seq[, hang ms, Hz]]
  bool _timer(List<int> v, int now) {
    if (v.length < 6 || v[0] < 0 || v[1] < 0) return false;
    final up = v[2] == 1;
    final run = v[3] == 1;
    final endedNow = source == PhoneDisplaySource.timer &&
        _running &&
        !_up &&
        !up &&
        !run &&
        v[1] == 0 &&
        _total - _elapsed(now) <= _endToleranceMs;

    source = PhoneDisplaySource.timer;
    _timeoutAnchor = null;
    _lap = v[0];
    _total = v[1];
    _up = up;
    _running = run && (up || v[1] > 0);
    _anchor = now;
    laps = _clamp(v[4], 0, 99);
    if (v[5] >= 1 && v[5] <= 10) colorCode = v[5];
    if (v.length > 6 && v[6] > 0) appliedSeq = v[6];
    _buzzMs = v.length > 8 ? _clamp(v[7], 0, _maxBuzzMs) : 0;
    _buzzHz = v.length > 8 ? _clamp(v[8], 0, 10000) : 0;
    if (endedNow) _timerEnded(now);
    return true;
  }

  /// 21: támadóidő ms, játékidő ms, felfelé, fut, kiállítás 1 és 2 ms
  /// [, támadóidő fut 0|1][, seq]
  bool _match(List<int> v, int now) {
    if (v.length < 6 || v[0] < 0 || v[1] < 0) return false;
    source = PhoneDisplaySource.match;
    _shot = v[0];
    if (_shot > 0) hasShotClock = true;
    _period = v[1];
    _up = v[2] == 1;
    _running = v[3] == 1 && (_up || v[1] > 0);
    _ex1 = _floor0(v[4]);
    _ex2 = _floor0(v[5]);
    _anchor = now;
    _shotRunning = true;
    var next = 6;
    // A sorszám az időből indul, ezért a 0 vagy 1 a támadóidő állapota.
    if (v.length > next && (v[next] == 0 || v[next] == 1)) {
      _shotRunning = v[next] == 1;
      next++;
    }
    if (v.length > next && v[next] > 0) appliedSeq = v[next];
    return true;
  }
}
