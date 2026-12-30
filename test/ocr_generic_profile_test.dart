import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/models/dose_rate_unit.dart';
import 'package:rad_recon/models/ocr_profile.dart';
import 'package:rad_recon/services/dose_unit_controller.dart';
import 'package:rad_recon/services/ocr/ocr_generic_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(() => DoseUnitController.unit.value = DoseRateUnit.defaultUnit);

  test('alapból csak szám, az app egységével', () async {
    SharedPreferences.setMockInitialValues({});
    DoseUnitController.unit.value = DoseRateUnit.nSvH;
    final p = await OcrGenericProfile.load('x');
    expect(p.unitMode, OcrUnitMode.app);
    expect(p.unit, 'nSv/h');
    expect(p.method, OcrMethod.sevenSegment);
    expect(p.minConfidence, 0.6);
  });

  test('alaphelyzet: a műszer és a mennyiség marad, a leolvasás visszaáll', () {
    const p = OcrProfile(
      id: 7,
      name: 'Műszer',
      instrumentId: 3,
      unit: 'mSv/h',
      valueRoi: OcrRoi(0.2, 0.3, 0.4, 0.2),
      method: OcrMethod.general,
      decimals: 2,
      rangeMax: 10,
      denoise: true,
    );
    final r = p.withDefaults(unitMode: OcrUnitMode.manual, unit: p.unit);
    expect((r.id, r.name, r.instrumentId, r.unit), (7, 'Műszer', 3, 'mSv/h'));
    expect(r.method, OcrMethod.sevenSegment);
    expect(r.valueRoi.toJson(), OcrProfile.defaultValueRoi.toJson());
    expect((r.decimals, r.rangeMax, r.denoise), (null, null, false));
  });

  test('mentés új profilként: rögzített egység, meglévő műszer marad', () {
    final generic = OcrProfile.handheld(
        name: 'x', unitMode: OcrUnitMode.app, unit: 'nSv/h');
    final a = generic.asNewProfile('A', instrumentId: 3);
    expect((a.id, a.name, a.instrumentId), (null, 'A', 3));
    expect((a.unitMode, a.unit), (OcrUnitMode.manual, 'nSv/h'));
    final b = a.copyWith(id: 5).asNewProfile('B', instrumentId: 4);
    expect((b.id, b.instrumentId), (null, 3));
  });

  test('a kijelölt terület mozgatása és méretezése', () {
    const r = OcrRoi(0.2, 0.4, 0.4, 0.2);
    void near(OcrRoi a, List<double> b) {
      for (var i = 0; i < 4; i++) {
        expect(a.toJson()[i], closeTo(b[i], 1e-9));
      }
    }

    near(r.moved(0.1, -0.1), [0.3, 0.3, 0.4, 0.2]);
    near(r.moved(1, 1), [0.6, 0.8, 0.4, 0.2]);
    // A szemközti sarok a helyén marad, a legkisebb méretnél is.
    near(r.withCorner(atLeft: true, atTop: true, dx: 0.1, dy: 0.1),
        [0.3, 0.5, 0.3, 0.1]);
    near(r.withCorner(atLeft: true, atTop: true, dx: 1, dy: 1),
        [0.56, 0.56, 0.04, 0.04]);
    near(r.withCorner(atLeft: false, atTop: false, dx: 1, dy: 1),
        [0.2, 0.4, 0.8, 0.6]);
    near(r.scaled(0.5), [0.3, 0.45, 0.2, 0.1]);
  });

  test('váltás a másik felismerőre és vissza', () {
    final p = OcrProfile.handheld(
        name: 'x', unitMode: OcrUnitMode.app, unit: 'µSv/h');
    final other = p.withOtherMethod();
    expect(other.method, OcrMethod.general);
    expect(other.minConfidence, 0.5);
    expect(other.unitMode, OcrUnitMode.app);
    expect(other.withOtherMethod().method, OcrMethod.sevenSegment);

    // A hétszegmenses nem olvas egységet a szám mellől.
    const beside = OcrProfile(name: 'x', unit: 'mSv/h');
    expect(beside.withOtherMethod().unitMode, OcrUnitMode.manual);
    expect(beside.withOtherMethod().unit, 'mSv/h');
  });

  test('a korábbi beállítás területe megmarad, a módja átáll', () async {
    const old = OcrProfile(name: 'x', valueRoi: OcrRoi(0.2, 0.3, 0.4, 0.2));
    SharedPreferences.setMockInitialValues(
        {'ocr_generic_profile_v1': jsonEncode(old.toJson())});
    final p = await OcrGenericProfile.load('x');
    expect(p.unitMode, OcrUnitMode.app);
    expect(p.method, OcrMethod.sevenSegment);
    expect(p.valueRoi.toJson(), old.valueRoi.toJson());

    // Amit a felhasználó ezután választ, az marad.
    await OcrGenericProfile.save(p.copyWith(unitMode: OcrUnitMode.together));
    expect((await OcrGenericProfile.load('x')).unitMode, OcrUnitMode.together);
  });
}
