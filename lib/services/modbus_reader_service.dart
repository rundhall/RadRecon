import 'dart:async';

import 'package:modbus_client/modbus_client.dart';
import 'package:modbus_client_tcp/modbus_client_tcp.dart';

import '../l10n/app_localizations.dart';
import '../models/instrument.dart';
import '../models/modbus_reading.dart';

/// Egyszeri Modbus/TCP kiolvasás eredménye.
class ModbusReadResult {
  final bool success;
  final double? value;
  final double? latitude;
  final double? longitude;
  final String? errorMessage;

  const ModbusReadResult.ok(double this.value, {this.latitude, this.longitude})
      : success = true,
        errorMessage = null;

  const ModbusReadResult.error(String message)
      : success = false,
        value = null,
        latitude = null,
        longitude = null,
        errorMessage = message;

  bool get hasGps => latitude != null && longitude != null;
}

ModbusFloatRegister _floatRegister(int address) => ModbusFloatRegister(
      name: 'value',
      type: ModbusElementType.holdingRegister,
      address: address,
      uom: '',
      endianness: ModbusEndianness.ABCD,
    );

/// A mért érték, és ha engedélyezett, a GPS szélesség/hosszúság kiolvasása
/// egy már csatlakozott kliensen.
Future<ModbusReadResult> _readAll(
  ModbusClientTcp client,
  ModbusFloatRegister valueRegister,
  Instrument instrument,
  AppLocalizations l10n, {
  bool withGps = true,
}) async {
  final code = await client.send(valueRegister.getReadRequest());
  if (code != ModbusResponseCode.requestSucceed) {
    return ModbusReadResult.error(
      l10n.modbusReadErrorWithCode(code.toString()),
    );
  }
  final value = valueRegister.value;
  if (value == null) {
    return ModbusReadResult.error(
      l10n.instrumentDidNotSendValidValue,
    );
  }
  if (!withGps || !instrument.isModbusGpsEnabled) {
    return ModbusReadResult.ok((value as num).toDouble());
  }

  final latReg = _floatRegister(instrument.modbusGpsLatAddress);
  final lonReg = _floatRegister(instrument.modbusGpsLonAddress);
  final latCode = await client.send(latReg.getReadRequest());
  final lonCode = await client.send(lonReg.getReadRequest());
  if (latCode != ModbusResponseCode.requestSucceed ||
      lonCode != ModbusResponseCode.requestSucceed ||
      latReg.value == null ||
      lonReg.value == null) {
    return ModbusReadResult.error(
      l10n.gpsPositionReadFailed,
    );
  }
  return ModbusReadResult.ok(
    (value as num).toDouble(),
    latitude: (latReg.value as num).toDouble(),
    longitude: (lonReg.value as num).toDouble(),
  );
}

/// Egyszeri (connect → read → disconnect) Modbus/TCP kiolvasás egy
/// float32 holding regiszterből.
///
/// A regiszter-elrendezés a felhasználó Python referenciájával egyezik meg:
/// `BinaryPayloadDecoder.fromRegisters(..., byteorder=Endian.Big,
/// wordorder=Endian.Big)` egy 32 bites lebegőpontos értéket dekódol két
/// egymást követő holding regiszterből, nagy-endián bájt- és szósorrenddel.
/// Ennek a `modbus_client` csomagban a `ModbusEndianness.ABCD` felel meg
/// (ez az alapértelmezett is).
///
/// Instabil terepi WiFi miatt egyetlen automatikus újrapróbálkozást végez
/// sikertelen kapcsolódás esetén.
class ModbusReaderService {
  static Future<ModbusReadResult> readFloatRegister(
    Instrument instrument,
    ModbusChannel channel,
    AppLocalizations l10n,
  ) async {
    final host = instrument.modbusHost;
    final port = instrument.modbusPort;
    final unitId = instrument.modbusUnitId;
    final address = channel.address;

    if (host == null || host.isEmpty) {
      return ModbusReadResult.error(l10n.instrumentIPAddressNotSet);
    }
    if (unitId == null) {
      return ModbusReadResult.error(l10n.modbusUnitIdNotSet);
    }

    for (var attempt = 1; attempt <= 2; attempt++) {
      final result = await _attemptRead(
        instrument: instrument,
        host: host,
        port: port ?? 502,
        unitId: unitId,
        address: address,
        l10n: l10n,
      );
      if (result.success) return result;
      if (attempt == 2) return result;
      // Rövid várakozás az újrapróbálkozás előtt instabil terepi WiFi esetén.
      await Future.delayed(const Duration(milliseconds: 500));
    }
    return const ModbusReadResult.error('Ismeretlen hiba.');
  }

  static Future<ModbusReadResult> _attemptRead({
    required Instrument instrument,
    required String host,
    required int port,
    required int unitId,
    required int address,
    required AppLocalizations l10n,
  }) async {
    final register = _floatRegister(address);

    final client = ModbusClientTcp(
      host,
      serverPort: port,
      unitId: unitId,
      connectionMode: ModbusConnectionMode.autoConnectAndKeepConnected,
      connectionTimeout: const Duration(seconds: 3),
      responseTimeout: const Duration(seconds: 3),
    );

    try {
      final connected = await client.connect();
      if (!connected) {
        return ModbusReadResult.error(l10n.failedToConnectToInstrument);
      }

      return await _readAll(client, register, instrument, l10n);
    } catch (e) {
      return ModbusReadResult.error(
        l10n.connectionErrorWithDetails(e.toString()),
      );
    } finally {
      client.disconnect();
    }
  }
}

/// Nyitva tartott Modbus/TCP kapcsolat folyamatos (automatikus)
/// mintavételezéshez.
///
/// Az egyszeri [ModbusReaderService] minden olvasáshoz újra kapcsolódik és
/// bontja a kapcsolatot — ez percenkénti/óránkénti lekérdezésnél rendben
/// van, de másodperces gyakoriságnál túl lassú és instabil lenne. Ez az
/// osztály egyszer kapcsolódik, és a lezárásig (`close()`) ugyanazon a
/// kapcsolaton ismétli az olvasást.
/// Egy műszer Modbus/TCP kapcsolata, amelyen több csatorna osztozik.
///
/// Sok műszer csak egy-két egyidejű TCP-kapcsolatot enged, és egy újabb
/// kapcsolatnál a régit bontja. Ezért egy műszerhez (cím, port, Unit ID) egy
/// kapcsolat tartozik, a kérések pedig sorban mennek rajta, nem egyszerre.
class _SharedModbusLink {
  _SharedModbusLink(this.key, this.host, this.port, this.unitId)
      : client = _newClient(host, port, unitId);

  final String key;
  final String host;
  final int port;
  final int unitId;
  ModbusClientTcp client;

  static ModbusClientTcp _newClient(String host, int port, int unitId) => ModbusClientTcp(
        host,
        serverPort: port,
        unitId: unitId,
        connectionMode: ModbusConnectionMode.autoConnectAndKeepConnected,
        connectionTimeout: const Duration(seconds: 3),
        responseTimeout: const Duration(seconds: 3),
      );

  /// Hiba után új kliens és új TCP-kapcsolat: a régi kliens egy elmaradt
  /// válasz után beragadhat, a következő kérés így tisztán indul.
  void reset() {
    final old = client;
    client = _newClient(host, port, unitId);
    unawaited(old.disconnect().catchError((_) {}));
  }
  int users = 0;
  int failures = 0;
  Future<void> _queue = Future.value();

  /// A kérések egymás után futnak ugyanazon a kapcsolaton.
  Future<T> run<T>(Future<T> Function() task) {
    final result = _queue.then((_) => task());
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  static final Map<String, _SharedModbusLink> _links = {};

  static Future<_SharedModbusLink> open(String host, int port, int unitId) async {
    final key = '$host:$port:$unitId';
    var link = _links[key];
    if (link == null) {
      link = _SharedModbusLink(key, host, port, unitId);
      _links[key] = link;
    }
    link.users++;
    return link;
  }

  Future<void> release() async {
    users--;
    if (users > 0) return;
    _links.remove(key);
    try {
      await client.disconnect();
    } catch (_) {
      // A műszer már bontotta a kapcsolatot: nincs teendő.
    }
  }
}

class ModbusLiveSession {
  final _SharedModbusLink _link;
  final ModbusFloatRegister _register;
  final Instrument _instrument;
  final AppLocalizations _l10n;
  bool _closed = false;

  ModbusLiveSession._(
    this._link,
    this._register,
    this._instrument,
    this._l10n,
  );

  /// Egymás utáni sikertelen olvasások száma ezen a műszeren.
  int get failures => _link.failures;

  static Future<ModbusLiveSession> connect(
    Instrument instrument,
    ModbusChannel channel,
    AppLocalizations l10n,
  ) async {
    final host = instrument.modbusHost;
    final port = instrument.modbusPort;
    final unitId = instrument.modbusUnitId;
    final address = channel.address;

    if (host == null || host.isEmpty || unitId == null) {
      throw StateError(l10n.modbusAccessIncomplete);
    }

    final register = _floatRegister(address);
    final link = await _SharedModbusLink.open(host, port ?? 502, unitId);
    final connected = await link.run(() => link.client.connect());
    if (!connected) {
      await link.release();
      throw StateError(l10n.failedToConnectToInstrument);
    }
    return ModbusLiveSession._(link, register, instrument, l10n);
  }

  /// Egy olvasás a közös kapcsolaton. Minden hiba után új kapcsolat jön
  /// (egy elmaradt válasz vagy félig élő TCP-kapcsolat így nem akasztja meg a
  /// többi olvasást), és egy olvasás legfeljebb néhány másodpercig tarthat,
  /// hogy a sor soha ne álljon meg.
  /// [withGps] false: csak az érték, a GPS-regisztereket nem olvassa.
  Future<ModbusReadResult> read({bool withGps = true}) {
    return _link.run(() async {
      final gps = withGps && _instrument.isModbusGpsEnabled;
      ModbusReadResult r;
      try {
        r = await _readAll(_link.client, _register, _instrument, _l10n,
                withGps: withGps)
            .timeout(Duration(seconds: gps ? 12 : 5));
      } on TimeoutException {
        r = ModbusReadResult.error(_l10n.modbusReadErrorWithCode('timeout'));
      } catch (e) {
        r = ModbusReadResult.error(_l10n.connectionErrorWithDetails(e.toString()));
      }
      if (r.success) {
        _link.failures = 0;
      } else {
        _link.failures++;
        _link.reset();
      }
      return r;
    });
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _link.release();
  }
}
