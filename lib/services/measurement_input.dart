import '../models/ocr_reading.dart';

/// Egy leolvasás eredménye, a forrástól (Modbus, kamera) függetlenül. Az
/// érték a csatorna egységében van.
class MeasurementReadResult {
  final bool success;
  final double? value;
  final double? latitude;
  final double? longitude;
  final String? errorMessage;

  /// Kamerás leolvasásnál az eredeti, átalakítatlan OCR-adat.
  final OcrReading? ocr;

  const MeasurementReadResult.ok(
    double this.value, {
    this.latitude,
    this.longitude,
    this.ocr,
  })  : success = true,
        errorMessage = null;

  const MeasurementReadResult.error(String message)
      : success = false,
        value = null,
        latitude = null,
        longitude = null,
        ocr = null,
        errorMessage = message;

  bool get hasGps => latitude != null && longitude != null;
}

/// Közös mérési bemenet: az automatikus mérés ezen keresztül olvas, és nem
/// kell tudnia, hogy Modbus-műszer vagy kamera van mögötte.
abstract interface class MeasurementInputSession {
  Future<MeasurementReadResult> read({bool withGps = true});

  /// A felhasználó szüneteltette: a mérés ezt a forrást ilyenkor kihagyja.
  bool get isPaused;

  Future<void> close();
}
