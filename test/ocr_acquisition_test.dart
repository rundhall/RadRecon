import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/models/measurement_point.dart';
import 'package:rad_recon/models/measurement_type.dart';
import 'package:rad_recon/models/ocr_profile.dart';
import 'package:rad_recon/models/ocr_reading.dart';
import 'package:rad_recon/services/dose_unit_converter.dart';
import 'package:rad_recon/services/measurement_input.dart';
import 'package:rad_recon/services/modbus_reader_service.dart';
import 'package:rad_recon/services/ocr/ocr_parser.dart';
import 'package:rad_recon/services/ocr/ocr_stability.dart';
import 'package:rad_recon/services/value_averager.dart';

OcrCandidate _c(String text,
        {String unit = 'µSv/h', OcrIssue issue = OcrIssue.none}) =>
    OcrCandidate(
      at: DateTime(2026),
      rawText: text,
      number: parseOcrNumber(text, OcrDecimalMode.dot),
      issue: issue,
      method: 'text',
      unit: unit,
      confidence: 0.9,
    );

OcrReading _reading(double v, {bool corrected = false, double conf = 0.9}) =>
    OcrReading(
      at: DateTime(2026, 1, 2, 3, 4, 5),
      rawText: '$v uSv/h',
      recognizedText: '$v',
      recognizedValue: v,
      unitText: 'uSv/h',
      value: v,
      unit: 'µSv/h',
      unitSource: OcrUnitSource.recognized,
      confidence: conf,
      method: 'text',
      corrected: corrected,
    );

void main() {
  group('stabilitás', () {
    test('három egymás utáni egyezés kell', () {
      final f = OcrStabilityFilter(3);
      expect(f.add(_c('0.15')), isFalse);
      expect(f.add(_c('0.15')), isFalse);
      expect(f.add(_c('0.15')), isTrue);
      expect(f.add(_c('0.15')), isTrue);
    });

    test('eltérés és bizonytalan kép újraindítja', () {
      final f = OcrStabilityFilter(2);
      expect(f.add(_c('0.15')), isFalse);
      expect(f.add(_c('0.16')), isFalse);
      expect(f.add(_c('0.16', issue: OcrIssue.lowConfidence)), isFalse);
      expect(f.add(_c('0.16')), isFalse);
      expect(f.add(_c('0.16')), isTrue);
    });

    test('nagy ugrást simítás nélkül átenged', () {
      final f = OcrStabilityFilter(2);
      f.add(_c('0.15'));
      f.add(_c('0.15'));
      expect(f.add(_c('950')), isFalse);
      expect(f.add(_c('950')), isTrue);
    });

    test('egységváltásnál kétszer annyi egyezés', () {
      final f = OcrStabilityFilter(2);
      f.add(_c('0.15'));
      f.add(_c('0.15'));
      for (var i = 0; i < 3; i++) {
        expect(f.add(_c('0.15', unit: 'mSv/h')), isFalse);
      }
      expect(f.add(_c('0.15', unit: 'mSv/h')), isTrue);
    });
  });

  group('változás', () {
    test('küszöb nélkül minden új érték', () {
      final d = OcrChangeDetector(threshold: 0, isPercent: false);
      expect([0.1, 0.1, 0.11, 0.11, 0.1].map(d.shouldForward),
          [true, false, true, false, true]);
    });

    test('abszolút küszöb: a lassú kúszás is összeadódik', () {
      final d = OcrChangeDetector(threshold: 0.5, isPercent: false);
      expect([1.0, 1.25, 1.5, 1.75, 2.0].map(d.shouldForward),
          [true, false, true, false, true]);
    });

    test('százalékos küszöb', () {
      final d = OcrChangeDetector(threshold: 10, isPercent: true);
      expect([100.0, 105.0, 111.0, 120.0].map(d.shouldForward),
          [true, false, true, false]);
    });
  });

  test('a Modbus és a kamera ugyanazt az eredménytípust adja', () {
    const ModbusReadResult a = ModbusReadResult.ok(1.5);
    const MeasurementReadResult b = a;
    expect(b.success, isTrue);
    expect(b.ocr, isNull);
  });

  test('a meglévő átlagolás változatlanul fogadja a kamerás mintákat', () {
    const profile = OcrProfile(name: 'x', unit: 'nSv/h');
    final samples = [100.0, 110.0, 90.0, 105.0, 95.0];
    final values = [
      for (final v in samples) channelReadingInAppUnit(profile.channel, v),
    ];
    final a = averageReadings(values)!;
    expect(a.n, 5);
    expect(a.mean, closeTo(0.1, 1e-12)); // µSv/h
    expect(a.standardUncertainty, isNotNull);
  });

  test('profil mentése és visszaolvasása', () {
    const p = OcrProfile(
      id: 7,
      name: 'Kézi mérő',
      manufacturer: 'Gyártó',
      instrumentId: 3,
      type: MeasurementType.gasMeasurement,
      quantity: 'Metán',
      unit: '%LEL',
      unitAliases: {'LFL': '%LEL'},
      displayType: OcrDisplayType.led,
      valueRoi: OcrRoi(0.1, 0.2, 0.3, 0.1),
      unitMode: OcrUnitMode.separate,
      decimalMode: OcrDecimalMode.comma,
      decimals: 1,
      rangeMax: 100,
      method: OcrMethod.sevenSegment,
      stableFrames: 4,
      rotation: 1,
      acquisitionMode: OcrAcquisitionMode.combined,
      changeThreshold: 5,
      changeIsPercent: true,
    );
    final back = OcrProfile.fromMap(p.toMap());
    expect(back.toMap(), p.toMap());
    expect(back.toJson(), p.toJson());
  });

  test('hibás vagy hiányzó beállításnál alapértékek', () {
    final p = OcrProfile.fromMap({'name': 'x', 'settings': 'nem json'});
    expect(p.stableFrames, 3);
    expect(p.valueRoi.width, OcrProfile.defaultValueRoi.width);
  });

  test('a kijelölt terület a képen belül marad', () {
    final r = const OcrRoi(0.95, -0.2, 0.3, 0.001).normalized();
    expect(r.right, lessThanOrEqualTo(1.0 + 1e-12));
    expect(r.top, 0);
    expect(r.height, OcrRoi.minSize);
  });

  group('visszakövethetőség', () {
    test('az eredeti OCR-adat a ponttal együtt megmarad', () {
      final now = DateTime(2026);
      final json = OcrTrace.of('Profil', [_reading(0.15)]).encode();
      final point = MeasurementPoint(
        surveySessionId: 1,
        latitude: 47,
        longitude: 19,
        type: MeasurementType.doseRate,
        value: 0.15,
        unit: 'µSv/h',
        timestamp: now,
        createdAt: now,
        updatedAt: now,
        ocrJson: json,
      );
      final map = point.toMap()
        ..['radiation_kind'] = 'gamma'
        ..['dose_quantity'] = 'h10';
      final back = OcrTrace.decode(MeasurementPoint.fromMap(map).ocrJson)!;
      expect(back.profile, 'Profil');
      expect(back.readings.single.rawText, '0.15 uSv/h');
      expect(back.readings.single.unitText, 'uSv/h');
      expect(back.summary, 'OCR: "0.15 uSv/h", 90%');
    });

    test('átlagnál a darabszám és a legkisebb megbízhatóság', () {
      final t = OcrTrace.of('P', [
        _reading(0.1, conf: 0.8),
        _reading(0.2, conf: 0.6),
        _reading(0.3),
      ]);
      expect(t.summary, 'OCR: n=3, 60%');
      final long = OcrTrace.of(
          'P', [for (var i = 0; i < OcrTrace.maxStored + 5; i++) _reading(1)]);
      expect(long.readings.length, OcrTrace.maxStored);
      expect(long.total, OcrTrace.maxStored + 5);
    });

    test('kézi javítás jelölve', () {
      expect(OcrTrace.of('P', [_reading(1, corrected: true)]).corrected, isTrue);
      expect(OcrTrace.decode('hibás'), isNull);
      expect(OcrTrace.decode(null), isNull);
    });
  });
}
