import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/models/measurement_type.dart';
import 'package:rad_recon/models/ocr_profile.dart';
import 'package:rad_recon/models/ocr_reading.dart';
import 'package:rad_recon/services/ocr/ocr_engine.dart';
import 'package:rad_recon/services/ocr/ocr_parser.dart';
import 'package:rad_recon/services/ocr/ocr_units.dart';

final _now = DateTime(2026, 12, 30, 12);

OcrCandidate _read(
  OcrProfile profile,
  String text, {
  String unitText = '',
  double? confidence = 0.9,
  OcrUnitMemory? memory,
  OcrNumber? previous,
  DateTime? now,
}) =>
    interpretOcr(
      profile: profile,
      values: [OcrTextResult('text', text, confidence)],
      unitText: OcrTextResult('text', unitText, confidence),
      matcher: OcrUnitMatcher(
          profile.type, profile.quantity, profile.unitAliases),
      memory: memory,
      previous: previous,
      now: now ?? _now,
    );

void main() {
  group('szám', () {
    void ok(String text, OcrDecimalMode mode, double value) {
      final n = parseOcrNumber(text, mode);
      expect(n.issue, OcrIssue.none, reason: text);
      expect(n.value, closeTo(value, 1e-12), reason: text);
      expect(n.text, text);
    }

    void bad(String text, OcrDecimalMode mode, OcrIssue issue) {
      final n = parseOcrNumber(text, mode);
      expect(n.issue, issue, reason: text);
      expect(n.value, isNull, reason: text);
    }

    test('tizedesjel: pont, vessző, nincs', () {
      ok('0.15', OcrDecimalMode.auto, 0.15);
      ok('0,15', OcrDecimalMode.auto, 0.15);
      ok('.15', OcrDecimalMode.auto, 0.15);
      ok('0.123', OcrDecimalMode.auto, 0.123);
      ok('1.234', OcrDecimalMode.dot, 1.234);
      ok('1,234', OcrDecimalMode.comma, 1.234);
      ok('-12.5', OcrDecimalMode.dot, -12.5);
      ok('0012', OcrDecimalMode.none, 12);
      ok('1.5E-2', OcrDecimalMode.dot, 0.015);
    });

    test('nem egyértelmű vagy hibás tizedesjelet nem javít', () {
      bad('1.234', OcrDecimalMode.auto, OcrIssue.ambiguousSeparator);
      bad('1.2.3', OcrDecimalMode.dot, OcrIssue.ambiguousSeparator);
      bad('0,15', OcrDecimalMode.dot, OcrIssue.separatorMismatch);
      bad('1.5', OcrDecimalMode.none, OcrIssue.separatorMismatch);
      bad('015', OcrDecimalMode.auto, OcrIssue.missingSeparator);
      bad('12.', OcrDecimalMode.auto, OcrIssue.incomplete);
    });

    test('betűt nem cserél számjegyre', () {
      bad('O.15', OcrDecimalMode.auto, OcrIssue.ambiguousCharacters);
      bad('0.l5', OcrDecimalMode.auto, OcrIssue.ambiguousCharacters);
      bad('1?.5', OcrDecimalMode.auto, OcrIssue.ambiguousCharacters);
      bad('S', OcrDecimalMode.auto, OcrIssue.ambiguousCharacters);
    });

    test('több szám, nincs szám, túlcsordulás', () {
      bad('0.15 23', OcrDecimalMode.auto, OcrIssue.multipleNumbers);
      bad('0 15', OcrDecimalMode.auto, OcrIssue.multipleNumbers);
      bad('MAX', OcrDecimalMode.auto, OcrIssue.noNumber);
      bad('', OcrDecimalMode.auto, OcrIssue.noText);
      for (final t in ['OL', '0L', 'O.L', 'OVER', 'Err', '----']) {
        bad(t, OcrDecimalMode.auto, OcrIssue.overRange);
      }
    });

    test('kötelező tizedesjegyszám', () {
      expect(parseOcrNumber('0.15', OcrDecimalMode.dot, decimals: 2).issue,
          OcrIssue.none);
      expect(parseOcrNumber('15', OcrDecimalMode.dot, decimals: 2).issue,
          OcrIssue.decimalsMismatch);
    });

    test('elveszett tizedespont, de valódi ugrás nem', () {
      OcrNumber n(String t) => parseOcrNumber(t, OcrDecimalMode.dot);
      expect(looksLikeLostSeparator(n('1.23'), n('123')), isTrue);
      expect(looksLikeLostSeparator(n('1.23'), n('124')), isTrue);
      expect(looksLikeLostSeparator(n('1.23'), n('150')), isFalse);
      expect(looksLikeLostSeparator(n('99.9'), n('100')), isFalse);
      expect(looksLikeLostSeparator(n('0.15'), n('1.50')), isFalse);
      expect(looksLikeLostSeparator(null, n('123')), isFalse);
    });
  });

  group('sugárzási egységek', () {
    const p = OcrProfile(name: 'x');

    test('µ írásmódok és autorange-átváltás', () {
      for (final t in ['0.15 µSv/h', '0.15 μSv/h', '0.15uSv/h', '0.15 USV/H']) {
        final c = _read(p, t);
        expect(c.issue, OcrIssue.none, reason: t);
        expect(c.unit, 'µSv/h', reason: t);
        expect(c.unitSource, OcrUnitSource.recognized);
      }
      final c = _read(p, '1.2 mSv/h');
      expect(c.unit, 'mSv/h');
      expect(c.number.value, 1.2);
      expect(
          convertOcrValue(p.type, null, 'mSv/h', p.unit, 1.2), closeTo(1200, 1e-9));
    });

    test('ismeretlen egységet nem feltételez', () {
      expect(_read(p, '0.15 pSv/h').issue, OcrIssue.unitUnknown);
      expect(_read(p, '0.15 µSv').issue, OcrIssue.unitUnknown);
      expect(_read(p, '0.15').issue, OcrIssue.unitMissing);
      expect(_read(p, '0.15 µSv/h mSv/h').issue, OcrIssue.unitConflict);
    });

    test('saját írásmód', () {
      final own = p.copyWith(unitAliases: {'pSv/h': 'µSv/h'});
      final c = _read(own, '0.15 pSv/h');
      expect(c.issue, OcrIssue.none);
      expect(c.unit, 'µSv/h');
      expect(c.unitText, 'pSv/h');
      expect(c.rawText, '0.15 pSv/h');
    });

    test('felületi szennyezettség és beütésszám', () {
      final surface = p.copyWith(
          type: MeasurementType.surfaceContamination, unit: 'Bq/cm²');
      expect(_read(surface, '3.4 Bq/cm2').unit, 'Bq/cm²');
      final count = p.copyWith(type: MeasurementType.countRate, unit: 'cps');
      expect(_read(count, '120 CPS').unit, 'cps');
      expect(_read(count, '120 ncps').issue, OcrIssue.unitUnsupported);
      expect(convertOcrValue(MeasurementType.countRate, null, 'kcps', 'cps', 2),
          2000);
    });
  });

  group('gázegységek', () {
    const p = OcrProfile(
      name: 'x',
      type: MeasurementType.gasMeasurement,
      quantity: 'Metán',
      unit: 'ppm',
    );

    test('ppm, %LEL, vol%, mg/m³', () {
      expect(_read(p, '25 ppm').unit, 'ppm');
      expect(_read(p.copyWith(unit: '%LEL'), '12 % LEL').unit, '%LEL');
      expect(_read(p.copyWith(unit: 'vol%'), '20.9 %VOL').unit, 'vol%');
      expect(_read(p.copyWith(unit: 'mg/m³'), '4 mg/m3').unit, 'mg/m³');
    });

    test('csak meghatározott átváltás', () {
      double? c(String a, String b, double v) =>
          convertOcrValue(p.type, p.quantity, a, b, v);
      expect(c('vol%', 'ppm', 1), closeTo(10000, 1e-6));
      expect(c('mg/m³', 'µg/m³', 1), closeTo(1000, 1e-9));
      expect(c('%LEL', 'ppm', 1), isNull);
      expect(c('ppm', 'mg/m³', 1), isNull);
      expect(_read(p, '12 %LEL').issue, OcrIssue.unitUnsupported);
    });
  });

  test('meteorológia: átváltás csak az alapegységre', () {
    const t = MeasurementType.meteorology;
    expect(convertOcrValue(t, 'air_temperature_c', '°F', '°C', 50),
        closeTo(10, 1e-9));
    expect(convertOcrValue(t, 'air_temperature_c', '°C', '°F', 10), isNull);
  });

  group('egység helye', () {
    const p = OcrProfile(name: 'x', unitMode: OcrUnitMode.separate);

    test('külön terület', () {
      final c = _read(p, '0.15', unitText: 'µSv/h');
      expect(c.issue, OcrIssue.none);
      expect(c.rawText, '0.15 | µSv/h');
      expect(_read(p, '0.15').issue, OcrIssue.unitMissing);
    });

    test('kézi egység jelölve van', () {
      final c = _read(p.copyWith(unitMode: OcrUnitMode.manual), '0.15');
      expect(c.issue, OcrIssue.none);
      expect(c.unit, 'µSv/h');
      expect(c.unitSource, OcrUnitSource.manual);
      expect(c.unitText, isNull);
    });

    test('váltakozó kijelző: az egység rövid ideig megmarad', () {
      final alt = p.copyWith(unitMode: OcrUnitMode.alternating);
      final memory = OcrUnitMemory();
      expect(_read(alt, '0.15', memory: memory).issue, OcrIssue.unitMissing);
      expect(_read(alt, 'µSv/h', memory: memory).issue, OcrIssue.noText);
      final c = _read(alt, '0.15',
          memory: memory, now: _now.add(const Duration(seconds: 3)));
      expect(c.issue, OcrIssue.none);
      expect(c.unitSource, OcrUnitSource.remembered);
      expect(
        _read(alt, '0.15',
                memory: memory, now: _now.add(const Duration(minutes: 1)))
            .issue,
        OcrIssue.unitMissing,
      );
    });
  });

  group('csak szám', () {
    const p = OcrProfile(name: 'x', unitMode: OcrUnitMode.manual);

    void ok(OcrProfile profile, String text, double value) {
      final c = _read(profile, text);
      expect(c.issue, OcrIssue.none, reason: text);
      expect(c.number.value, value, reason: text);
      expect(c.unit, profile.unit, reason: text);
      expect(c.unitSource, OcrUnitSource.manual, reason: text);
      expect(c.rawText, text);
    }

    test('a betűket kihagyja', () {
      for (final t in [
        '0.15',
        '0.15 µSv/h',
        '0.15µSv/h',
        '0.15 pSv/h',
        '0.15pSv/h',
        '0.15 Sv/h',
        'CH1 0.15 uSv',
        'H*(10) 0.15',
        'Cs-137 0.15',
      ]) {
        ok(p, t, 0.15);
        ok(p.copyWith(unitMode: OcrUnitMode.app), t, 0.15);
      }
    });

    test('gáz és meteorológia', () {
      const gas = OcrProfile(
        name: 'x',
        type: MeasurementType.gasMeasurement,
        quantity: 'Ammónia',
        unit: 'ppm',
        unitMode: OcrUnitMode.manual,
      );
      ok(gas, '25ppm NH3', 25);
      ok(gas.copyWith(unit: 'vol%'), 'O2 20.9 %', 20.9);
      ok(gas.copyWith(unit: '%LEL'), '12 % LEL', 12);
      expect(_read(gas, '12 %LEL').issue, OcrIssue.unitDiffers);
      ok(
        const OcrProfile(
          name: 'x',
          type: MeasurementType.meteorology,
          quantity: 'visibility_m',
          unit: 'm',
          unitMode: OcrUnitMode.manual,
        ),
        '250 m',
        250,
      );
    });

    test('félreolvasott számjegyet és szorzót nem hagy el', () {
      for (final t in ['0.1S', '0.1S/h', 'O.15', '1.2k', '1.2 k', '1.5 x10']) {
        expect(_read(p, t).issue, OcrIssue.ambiguousCharacters, reason: t);
      }
      expect(_read(p, 'OL µSv/h').issue, OcrIssue.overRange);
    });

    test('ellentmondó egységnél nem fogadja el', () {
      for (final t in ['1.2 mSv/h', '1.2mSv', '1.2 m5v/h', '120 nSv/h']) {
        expect(_read(p, t).issue, OcrIssue.unitDiffers, reason: t);
      }
    });
  });

  test('hétszegmenses: a pont mindig tizedesjel, az egységet a szöveg nézi', () {
    final p = OcrProfile.handheld(
        name: 'x', unitMode: OcrUnitMode.manual, unit: 'µSv/h');
    OcrCandidate seg(OcrProfile p, String text, [String letters = '']) =>
        interpretOcr(
          profile: p,
          values: [OcrTextResult(kSevenSegmentMethod, text, 0.9)],
          unitText: OcrTextResult('text', letters, 0.9),
          matcher: OcrUnitMatcher(p.type, p.quantity),
          now: _now,
        );
    expect(seg(p, '1.234').number.value, 1.234);
    expect(seg(p, '1.234').issue, OcrIssue.none);
    expect(seg(p.copyWith(decimalMode: OcrDecimalMode.comma), '1.5').issue,
        OcrIssue.none);
    expect(seg(p, '1.2', '1.2 µSv/h').issue, OcrIssue.none);
    expect(seg(p, '1.2', '1.Z mSv/h').issue, OcrIssue.unitDiffers);
    expect(seg(p, '015').issue, OcrIssue.missingSeparator);
  });

  test('felületi szennyezettség átváltása', () {
    const t = MeasurementType.surfaceContamination;
    expect(convertOcrValue(t, null, 'Bq/m²', 'Bq/cm²', 10000),
        closeTo(1, 1e-9));
  });

  test('megbízhatóság és várt tartomány', () {
    const p = OcrProfile(name: 'x', rangeMin: 0, rangeMax: 10);
    expect(_read(p, '0.15 µSv/h', confidence: 0.3).issue,
        OcrIssue.lowConfidence);
    expect(_read(p, '0.15 µSv/h', confidence: null).issue,
        OcrIssue.lowConfidence);
    // A tartományt a profil egységében nézi: 1 mSv/h = 1000 µSv/h.
    final c = _read(p, '1.0 mSv/h');
    expect(c.issue, OcrIssue.outOfRange);
    expect(c.number.value, 1.0);
  });

  test('két felismerő eltérése bizonytalan', () {
    const p = OcrProfile(
        name: 'x', method: OcrMethod.auto, unitMode: OcrUnitMode.manual);
    OcrCandidate both(String a, String b, {double second = 0.9}) =>
        interpretOcr(
          profile: p,
          values: [
            OcrTextResult('text', a, 0.9),
            OcrTextResult('seven_segment', b, second),
          ],
          matcher: OcrUnitMatcher(p.type, null),
          now: _now,
        );
    expect(both('0.15', '0.15').issue, OcrIssue.none);
    expect(both('0.15', '0.16').issue, OcrIssue.methodsDisagree);
    expect(both('015', '0.15').method, 'seven_segment');
    expect(both('0.15', '0.16', second: 0.2).issue, OcrIssue.none);
  });

  test('sorok összefűzése olvasási sorrendben', () {
    final r = joinOcrLines('text', const [
      OcrLine('µSv/h', 0.8, 0.7, 0.4, 0.2),
      OcrLine('0.15', 0.9, 0.1, 0.2, 0.6),
      OcrLine('BAT', 1, 0.1, 0.9, 0.08),
    ]);
    expect(r.text, '0.15 µSv/h BAT');
    expect(r.confidence, 0.8);
  });
}
