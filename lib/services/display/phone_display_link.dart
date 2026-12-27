import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

/// Egy bejövő csomag részei. Az aláírt keret: `!<számláló>.<hmac>!<parancs>`.
typedef DisplayFrame = ({int? counter, String command});

final _signedFrame = RegExp(r'^!(\d+)\.[0-9a-fA-F]{64}!(.*)$', dotAll: true);
final _signedParts = RegExp(r'^!(\d+)\.([0-9a-fA-F]{64})!(.*)$', dotAll: true);

DisplayFrame parseDisplayFrame(String text) {
  final m = _signedFrame.firstMatch(text);
  return m == null
      ? (counter: null, command: text.trim())
      : (counter: int.tryParse(m.group(1)!), command: m.group(2)!.trim());
}

/// A helyi hálózat címei, ahol a vezérlő telefon lehet, az átjáróval kezdve
/// (hotspotnál az a vezérlő). Az iPhone hotspotja csak 14 címet oszt ki.
List<String> displaySearchTargets(String ownIp) {
  final p = ownIp.split('.');
  if (p.length != 4) return const [];
  final prefix = '${p[0]}.${p[1]}.${p[2]}.';
  final last = prefix == '172.20.10.' ? 14 : 254;
  return [
    for (var i = 1; i <= last; i++)
      if ('$prefix$i' != ownIp) '$prefix$i',
  ];
}

/// A telefon mint kijelző hálózati oldala, ugyanúgy, mint a TimerSidekick és a
/// MatchSidekick telefonos kijelzője: a vezérlő app (itt a RadRecon egy másik
/// telefonon) LED-kijelzőnek látja.
///
/// - Amíg nincs vezérlője, végigköszön a helyi hálózaton (`P,<ip>,ID=<id>`).
/// - Bármelyik vezérlő küldhet neki, a legutóbbi parancs számít.
/// - Heartbeat: `H,<uptime>,Q=<seq>,PH=1` minden vezérlőnek, amelytől 30
///   másodpercen belül parancs jött; kilépéskor `X,BYE`.
/// - Jelszóval ([key]) csak a jól aláírt parancsot fogadja el: rossz kulcsnál
///   `E,AUTH`-ot, túl régi számlálónál `E,STALE,<n>`-t válaszol.
class PhoneDisplayLink extends ChangeNotifier {
  PhoneDisplayLink({
    required this.apply,
    this.appliedSeq,
    this.deviceId = '',
    this.key,
    this.commandPort = 6327,
    this.eventPort = 6328,
    Future<List<String>> Function()? ownAddresses,
  }) : _ownAddresses = ownAddresses ?? localIpv4Addresses;

  /// Egy parancs alkalmazása. Igaz, ha a kijelző értette.
  final bool Function(String command) apply;

  /// Az utoljára alkalmazott sorszám (19-es és 21-es parancs), a heartbeat
  /// visszaküldi: a TimerSidekick és a MatchSidekick ebből látja, hogy
  /// megkapta-e a kijelző a legutóbbi állapotot.
  final int Function()? appliedSeq;
  final String deviceId;
  final List<int>? Function()? key;
  final int commandPort;
  final int eventPort;
  final Future<List<String>> Function() _ownAddresses;

  static const _heartbeatMs = 5000;
  static const _silentMs = 15000;
  static const _lostMs = 30000;
  static const _helloPerSecond = 64;

  RawDatagramSocket? _rx;
  RawDatagramSocket? _tx;
  RawDatagramSocket? _seek;
  Timer? _timer;
  bool _busy = false;
  bool _stopped = true;

  List<String> _ips = const [];
  List<String> _targets = const [];
  int _nextTarget = 0;

  String? _controllerIp;
  int _lastHeardMs = 0;
  int _lastBeatMs = -_heartbeatMs;
  int _lastProbeMs = 0;
  int _startedMs = 0;
  int _maxCounter = 0;
  int _lastRefusalMs = -100000;
  final Map<String, int> _counters = {};
  final Map<String, int> _heard = {};
  final Stopwatch _clock = Stopwatch()..start();

  int _now() => _clock.elapsedMilliseconds;

  List<String> get _controllers {
    final now = _now();
    _heard.removeWhere((_, at) => now - at >= _lostMs);
    final ips = _heard.keys.toList();
    final last = _controllerIp;
    if (last != null && !ips.contains(last)) ips.add(last);
    return ips;
  }

  String? get controllerIp => _controllerIp;
  List<String> get ownIps => _ips;

  /// Nem sikerült megnyitni a 6327-es portot (például egy másik Sidekick app
  /// kijelző módban van ezen a telefonon).
  Object? error;

  bool get connected => _controllerIp != null && _now() - _lastHeardMs < _lostMs;

  Future<void> start() async {
    if (!_stopped) return;
    _stopped = false;
    _startedMs = _now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _second());
    await _second();
  }

  Future<void> stop() async {
    if (_stopped) return;
    _stopped = true;
    _timer?.cancel();
    _timer = null;
    for (final ip in _controllers) {
      _send(ip, 'X,BYE');
      _send(ip, 'X,BYE');
    }
    _closeSockets();
  }

  bool _suspended = false;

  /// Háttérbe kerüléskor: a vezérlők megtudják, hogy a kijelző kilépett, és a
  /// 6327-es port felszabadul (iOS-en a felfüggesztett app socketje különben
  /// foglalva marad). A [reopen] folytatja.
  void suspend() {
    if (_stopped || _suspended) return;
    _suspended = true;
    for (final ip in _controllers) {
      _send(ip, 'X,BYE');
    }
    _closeSockets();
  }

  Future<void> reopen() async {
    if (_stopped) return;
    _suspended = false;
    _closeSockets();
    _lastBeatMs = -_heartbeatMs;
    await _second();
  }

  @override
  void dispose() {
    unawaited(stop());
    super.dispose();
  }

  void _closeSockets() {
    _rx?.close();
    _tx?.close();
    _seek?.close();
    _rx = null;
    _tx = null;
    _seek = null;
  }

  Future<void> _open() async {
    if (_rx == null) {
      try {
        final rx = await RawDatagramSocket.bind(InternetAddress.anyIPv4, commandPort);
        if (_stopped) {
          rx.close();
          return;
        }
        _rx = rx;
        error = null;
        rx.listen(
          (event) {
            if (event != RawSocketEvent.read) return;
            for (var d = rx.receive(); d != null; d = rx.receive()) {
              handlePacket(d.address.address, utf8.decode(d.data, allowMalformed: true));
            }
          },
          onError: (Object _) {},
          onDone: () {
            if (identical(_rx, rx)) _rx = null;
          },
        );
      } catch (e) {
        error = e;
      }
    }
    _tx ??= await _openSender((s) {
      if (identical(_tx, s)) _tx = null;
    });
    if (_stopped) _closeSockets();
  }

  Future<RawDatagramSocket?> _openSender(
    void Function(RawDatagramSocket socket) onClosed,
  ) async {
    try {
      final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      socket.listen(
        (_) {},
        onError: (Object _) {
          onClosed(socket);
          socket.close();
        },
        onDone: () => onClosed(socket),
      );
      return socket;
    } catch (_) {
      return null;
    }
  }

  Future<void> _second() async {
    if (_busy || _stopped || _suspended) return;
    _busy = true;
    try {
      await _open();
      final ips = await _ownAddresses();
      if (_stopped) return;
      if (!listEquals(ips, _ips)) {
        _ips = ips;
        _targets = [for (final ip in ips) ...displaySearchTargets(ip)];
        _nextTarget = 0;
      }
      final now = _now();
      final ip = _controllerIp;
      if (ip != null) {
        if (now - _lastBeatMs >= _heartbeatMs) _heartbeat(now);
        if (now - _lastHeardMs >= _silentMs && now - _lastProbeMs >= 5000) {
          _lastProbeMs = now;
          _send(ip, _hello);
        }
      }
      if (!connected) await _search();
    } finally {
      _busy = false;
    }
    if (!_stopped) notifyListeners();
  }

  String get _hello =>
      'P,${_ips.isEmpty ? '' : _ips.first}${deviceId.isEmpty ? '' : ',ID=$deviceId'}';

  bool _authorized(String ip, String text) {
    final k = key?.call();
    if (k == null) return true;
    final now = _now();
    final m = _signedParts.firstMatch(text);
    final valid = m != null &&
        Hmac(sha256, k).convert(utf8.encode('${m.group(1)}.${m.group(3)}')).toString() ==
            m.group(2)!.toLowerCase();
    if (!valid) {
      if (now - _lastRefusalMs >= 1000) {
        _lastRefusalMs = now;
        _send(ip, 'E,AUTH');
      }
      return false;
    }
    final ctr = int.tryParse(m.group(1)!) ?? 0;
    if (ctr <= _maxCounter - 60000) {
      if (now - _lastRefusalMs >= 250) {
        _lastRefusalMs = now;
        _send(ip, 'E,STALE,$_maxCounter');
      }
      return false;
    }
    if (ctr > _maxCounter) _maxCounter = ctr;
    return true;
  }

  Future<void> _search() async {
    if (_targets.isEmpty) return;
    final socket = _seek ??= await _openSender((s) {
      if (identical(_seek, s)) _seek = null;
    });
    if (_stopped) {
      _closeSockets();
      return;
    }
    for (var i = 0; i < _helloPerSecond && i < _targets.length; i++) {
      _send(_targets[_nextTarget], _hello, socket);
      _nextTarget = (_nextTarget + 1) % _targets.length;
    }
  }

  void _heartbeat(int now) {
    final ips = _controllers;
    if (ips.isEmpty) return;
    _lastBeatMs = now;
    for (final ip in ips) {
      _send(ip, 'H,${now - _startedMs},Q=${appliedSeq?.call() ?? 0},PH=1');
    }
  }

  void _send(String ip, String message, [RawDatagramSocket? socket]) {
    final target = InternetAddress.tryParse(ip);
    if (target == null) return;
    try {
      (socket ?? _tx)?.send(utf8.encode(message), target, eventPort);
    } catch (_) {}
  }

  /// Egy beérkezett csomag. Igaz, ha a kijelző alkalmazta.
  @visibleForTesting
  bool handlePacket(String ip, String text) {
    if (!_authorized(ip, text)) return false;
    final frame = parseDisplayFrame(text);
    if (frame.command.trim().isEmpty) {
      _send(ip, _hello);
      return false;
    }
    final now = _now();
    final newController = _controllerIp != ip;
    final code = frame.command.split(',').first;
    final counter = frame.counter;
    if (counter != null) {
      final last = _counters['$ip|$code'];
      if (last != null && counter <= last && last - counter < 60000) return false;
    }
    if (!apply(frame.command)) return false;
    if (newController) _controllerIp = ip;
    _heard[ip] = now;
    if (counter != null) _counters['$ip|$code'] = counter;
    _lastHeardMs = now;
    if (newController) {
      _send(ip, _hello);
      _heartbeat(now);
      notifyListeners();
    }
    return true;
  }
}

/// A készülék helyi hálózati IPv4-címei, a wifi elöl. A mobilhálózaté nem kell.
Future<List<String>> localIpv4Addresses() async {
  try {
    final interfaces = await NetworkInterface.list(
      type: InternetAddressType.IPv4,
      includeLoopback: false,
    );
    final wifi = <String>[];
    final other = <String>[];
    for (final i in interfaces) {
      final name = i.name.toLowerCase();
      if (name.startsWith('rmnet') ||
          name.startsWith('ccmni') ||
          name.startsWith('pdp_ip') ||
          name.startsWith('utun') ||
          name.startsWith('tun') ||
          name.startsWith('ipsec')) {
        continue;
      }
      for (final a in i.addresses) {
        if (!isPrivateIpv4(a.address)) continue;
        (name.startsWith('wlan') || name == 'en0' ? wifi : other).add(a.address);
      }
    }
    return [...wifi, ...other].take(3).toList();
  } catch (_) {
    return const [];
  }
}

bool isPrivateIpv4(String ip) {
  final p = [for (final s in ip.split('.')) int.tryParse(s)];
  if (p.length != 4 || p.contains(null)) return false;
  return p[0] == 10 ||
      (p[0] == 192 && p[1] == 168) ||
      (p[0] == 172 && p[1]! >= 16 && p[1]! <= 31);
}
