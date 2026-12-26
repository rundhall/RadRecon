import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';

/// Kijelzőjelszó, ugyanúgy, mint a TimerSidekickben és a MatchSidekickben: a
/// jelszóból és a kijelző gyári azonosítójából PBKDF2-HMAC-SHA256-tal számolt
/// 32 bájtos kulcs. A kijelző csak a kulcsot tárolja, így ugyanaz a jelszó
/// mindhárom appban működik.
const minDisplayPasswordLength = 8;
const displayKeyIterations = 100000;

/// A kulcs hexadecimálisan. Külön isolate-ben fut, mert 100 000 kör.
Future<String> deriveDisplayKey(String password, String deviceId) {
  final pw = utf8.encode(password);
  final salt = utf8.encode('sidekick-display|${deviceId.toLowerCase()}');
  return Isolate.run(() => bytesToHex(pbkdf2Sha256(pw, salt, displayKeyIterations)));
}

/// PBKDF2-HMAC-SHA256, egy blokk (32 bájt).
List<int> pbkdf2Sha256(List<int> password, List<int> salt, int iterations) {
  final hmac = Hmac(sha256, password);
  var u = hmac.convert([...salt, 0, 0, 0, 1]).bytes;
  final t = List<int>.from(u);
  for (var i = 1; i < iterations; i++) {
    u = hmac.convert(u).bytes;
    for (var j = 0; j < t.length; j++) {
      t[j] ^= u[j];
    }
  }
  return t;
}

String bytesToHex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

List<int> hexToBytes(String s) => [
      for (var i = 0; i + 1 < s.length; i += 2)
        int.parse(s.substring(i, i + 2), radix: 16),
    ];

bool isKeyHex(String s) => RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(s);

/// A LED-kijelző gyári azonosítója a `/version` oldaláról (firmware 1.1.18+).
/// `null`, ha nem érhető el vagy régebbi a firmware.
Future<String?> fetchDisplayId(
  String ip, {
  Duration timeout = const Duration(seconds: 5),
}) async {
  final client = HttpClient()..connectionTimeout = timeout;
  try {
    final req = await client
        .getUrl(Uri(scheme: 'http', host: ip, path: '/version'))
        .timeout(timeout);
    final res = await req.close().timeout(timeout);
    if (res.statusCode != 200) {
      await res.drain<void>();
      return null;
    }
    final body = await res.transform(utf8.decoder).join().timeout(timeout);
    final j = jsonDecode(body);
    final id = j is Map ? j['id'] : null;
    return id is String && id.isNotEmpty ? id : null;
  } catch (_) {
    return null;
  } finally {
    client.close(force: true);
  }
}
