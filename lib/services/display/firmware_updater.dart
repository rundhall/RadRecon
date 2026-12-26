import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

/// A legújabb kijelző-firmware leírása. Ugyanaz a forrás, mint a TimerSidekick
/// és a MatchSidekick frissítéséé: a kijelzők firmware-je közös.
const firmwareManifestUrl = 'https://retrosc.hu/timersidekick/firmware/manifest.json';

/// Csak ezen a prefixen belüli bináris fogadható el.
const firmwareUrlPrefix = 'https://retrosc.hu/timersidekick/firmware/';

class FirmwareUpdateException implements Exception {
  FirmwareUpdateException(this.message);

  final String message;

  @override
  String toString() => message;
}

class FirmwareManifest {
  const FirmwareManifest({
    required this.version,
    required this.code,
    required this.url,
    required this.size,
    required this.sha256Hex,
    required this.signature,
  });

  final String version;
  final int code;
  final String url;
  final int size;
  final String sha256Hex;
  final String signature;

  factory FirmwareManifest.fromJson(Map<String, dynamic> j) {
    final m = FirmwareManifest(
      version: j['version'] as String,
      code: (j['code'] as num).toInt(),
      url: j['url'] as String,
      size: (j['size'] as num).toInt(),
      sha256Hex: j['sha256'] as String,
      signature: j['signature'] as String,
    );
    if (!m.url.startsWith(firmwareUrlPrefix)) {
      throw FirmwareUpdateException('unexpected firmware location');
    }
    if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(m.sha256Hex)) {
      throw FirmwareUpdateException('bad manifest hash');
    }
    return m;
  }
}

/// A kijelző által jelentett állapot (GET /version).
class DisplayFirmware {
  const DisplayFirmware({
    required this.version,
    required this.code,
    required this.busy,
    required this.keyed,
    this.id,
  });

  final String version;
  final int code;
  final bool busy;
  final bool keyed;

  /// Gyári azonosító (firmware 1.1.18+), a jelszóból számolt kulcshoz.
  final String? id;

  factory DisplayFirmware.fromJson(Map<String, dynamic> j) => DisplayFirmware(
        version: j['version'] as String,
        code: (j['code'] as num).toInt(),
        busy: j['busy'] == true,
        keyed: j['keyed'] == true,
        id: j['id'] is String ? j['id'] as String : null,
      );
}

/// Letöltés a saját szerverről, ellenőrzés, és feltöltés a kijelzőre LAN-on.
/// A kijelző az aláírást maga ellenőrzi; ez a kód csak a hibák korai jelzésére való.
class FirmwareUpdater {
  FirmwareUpdater({
    http.Client? client,
    this.manifestUrl = firmwareManifestUrl,
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String manifestUrl;

  Future<FirmwareManifest> fetchManifest() async {
    final res = await _client
        .get(Uri.parse(manifestUrl))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw FirmwareUpdateException('server ${res.statusCode}');
    }
    final json = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    return FirmwareManifest.fromJson(json);
  }

  Future<File> download(FirmwareManifest m, Directory dir) async {
    final res = await _client
        .get(Uri.parse(m.url))
        .timeout(const Duration(minutes: 3));
    if (res.statusCode != 200) {
      throw FirmwareUpdateException('download ${res.statusCode}');
    }
    final bytes = res.bodyBytes;
    if (bytes.length != m.size) {
      throw FirmwareUpdateException('size mismatch');
    }
    if (sha256.convert(bytes).toString() != m.sha256Hex) {
      throw FirmwareUpdateException('hash mismatch');
    }
    final file = File('${dir.path}/firmware-${m.version}.bin');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  Future<DisplayFirmware> readVersion(String ip) async {
    final res = await _client
        .get(Uri.parse('http://$ip/version'))
        .timeout(const Duration(seconds: 5));
    if (res.statusCode != 200) {
      throw FirmwareUpdateException('display ${res.statusCode}');
    }
    return DisplayFirmware.fromJson(
        jsonDecode(res.body) as Map<String, dynamic>);
  }

  /// Multipart feltöltés: a "firmware" mezőben a bináris, a metaadat fejlécekben.
  Future<void> upload(String ip, File file, FirmwareManifest m) async {
    final req = http.MultipartRequest('POST', Uri.parse('http://$ip/update'))
      ..headers['X-Fw-Version'] = '${m.code}'
      ..headers['X-Fw-Sha256'] = m.sha256Hex
      ..headers['X-Fw-Signature'] = m.signature
      ..files.add(await http.MultipartFile.fromPath(
        'firmware',
        file.path,
        filename: 'firmware.bin',
      ));
    final streamed = await _client.send(req).timeout(const Duration(minutes: 3));
    final body = await streamed.stream.bytesToString();
    if (streamed.statusCode != 200) {
      throw FirmwareUpdateException(_errorText(streamed.statusCode, body));
    }
  }

  static String _errorText(int status, String body) {
    try {
      final j = jsonDecode(body) as Map<String, dynamic>;
      return (j['error'] as String?) ?? 'display $status';
    } catch (_) {
      return 'display $status';
    }
  }
}
