import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/database/database_helper.dart';
import 'package:rad_recon/models/instrument.dart';
import 'package:rad_recon/models/measurement_point.dart';
import 'package:rad_recon/models/measurement_type.dart';
import 'package:rad_recon/models/ocr_profile.dart';
import 'package:rad_recon/models/survey_session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// A kamerás mérés a meglévő adatbázisba kerül, és a régi (v46) adatbázis
/// adatvesztés nélkül frissül.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final db = DatabaseHelper.instance;
  late Directory directory;

  setUp(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    directory = await Directory.systemTemp.createTemp('radrecon-ocr-');
    await databaseFactory.setDatabasesPath(directory.path);
    messenger.setMockMethodCallHandler(
      pathProvider,
      (call) async => call.method == 'getApplicationSupportDirectory'
          ? directory.path
          : null,
    );
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    await db.close();
    messenger.setMockMethodCallHandler(pathProvider, null);
    await directory.delete(recursive: true);
  });

  Future<int> addPoint({String? ocrJson}) async {
    final now = DateTime(2026, 12, 30);
    final survey = await db.insertSurveySession(
        SurveySession(title: 'Test', startedAt: now));
    await db.insertMeasurementPoint(MeasurementPoint(
      surveySessionId: survey,
      latitude: 47,
      longitude: 19,
      type: MeasurementType.doseRate,
      value: 0.15,
      unit: 'µSv/h',
      timestamp: now,
      createdAt: now,
      updatedAt: now,
      ocrJson: ocrJson,
    ));
    return survey;
  }

  test('profil: felvétel, módosítás, másolat, törlés, műszer törlése', () async {
    final instrument =
        await db.insertInstrument(const Instrument(name: 'Mérő'));
    final id = await db.saveOcrProfile(
        OcrProfile(name: 'A', instrumentId: instrument));
    var all = await db.getOcrProfiles();
    expect(all.single.id, id);
    expect(all.single.instrumentId, instrument);

    expect(await db.saveOcrProfile(all.single.copyWith(name: 'B')), id);
    await db.saveOcrProfile(all.single.copyWith(clearId: true, name: 'C'));
    all = await db.getOcrProfiles();
    expect(all.map((p) => p.name), ['B', 'C']);

    await db.deleteInstrument(instrument);
    all = await db.getOcrProfiles();
    expect(all.every((p) => p.instrumentId == null), isTrue);

    await db.deleteOcrProfile(id);
    expect((await db.getOcrProfiles()).single.name, 'C');
  });

  test('az eredeti OCR-adat a mérési ponttal tárolódik', () async {
    final survey = await addPoint(ocrJson: '{"profile":"A"}');
    final point = (await db.getMeasurementPoints(survey)).single;
    expect(point.value, 0.15);
    expect(point.ocrJson, '{"profile":"A"}');
  });

  test('v46-os adatbázis frissítése megtartja a pontokat', () async {
    final survey = await addPoint();
    final raw = await db.database;
    await raw.execute('DROP TABLE ocr_profiles');
    await raw.execute('ALTER TABLE measurement_points DROP COLUMN ocr_json');
    await raw.execute('PRAGMA user_version = 46');
    await db.close();

    final point = (await db.getMeasurementPoints(survey)).single;
    expect(point.value, 0.15);
    expect(point.ocrJson, isNull);
    expect(await db.getOcrProfiles(), isEmpty);
    await db.saveOcrProfile(const OcrProfile(name: 'A'));
  });
}
