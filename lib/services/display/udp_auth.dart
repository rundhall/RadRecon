import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Parancs-aláírás a kijelzők felé (a firmware `device_security.cpp` ellenőrzi).
/// Ugyanaz, mint a TimerSidekickben és a MatchSidekickben.
///
/// Keret: `!<számláló>.<hmac-sha256 hex>!<parancs>`. A HMAC a
/// `<számláló>.<parancs>` UTF-8 bájtjaira készül a közös kulccsal.
String signUdpCommand(List<int> key, String command, int counter) {
  final input = utf8.encode('$counter.$command');
  final mac = Hmac(sha256, key).convert(input);
  return '!$counter.$mac!$command';
}

/// Szigorúan növő számláló: az aktuális idő ms-ben, de mindig nagyobb az előzőnél,
/// így két parancs akkor sem kap azonos számlálót, ha ugyanabban a ms-ben megy ki.
///
/// Ha a kijelző jelzi, hogy egy másik telefon órája előrébb jár ([raiseTo]),
/// a számláló eltolással felzárkózik, és onnantól az órával együtt halad.
class UdpCounter {
  int _last = 0;
  int _offset = 0;

  int next([int? nowMs]) {
    final now = (nowMs ?? DateTime.now().millisecondsSinceEpoch) + _offset;
    _last = now > _last ? now : _last + 1;
    return _last;
  }

  /// A kijelző legmagasabb elfogadott számlálója (`E,STALE,<n>`): a következő
  /// számláló ennél nagyobb lesz.
  void raiseTo(int floor, [int? nowMs]) {
    final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    if (floor >= now + _offset) _offset = floor - now + 1;
    if (floor > _last) _last = floor;
  }
}
