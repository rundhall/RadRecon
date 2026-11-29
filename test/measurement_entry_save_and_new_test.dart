import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/database/database_helper.dart';
import 'package:rad_recon/l10n/app_localizations.dart';
import 'package:rad_recon/models/hardware_button.dart';
import 'package:rad_recon/models/plan_calibration.dart';
import 'package:rad_recon/models/survey_session.dart';
import 'package:rad_recon/screens/measurement_entry_screen.dart';
import 'package:rad_recon/services/hardware_buttons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  testWidgets('save and new validates, saves each point and reports changes', (
    tester,
  ) async {
    await tester.runAsync(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final directory = await Directory.systemTemp.createTemp('radrecon-test-');
      await databaseFactory.setDatabasesPath(directory.path);
      const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(pathProvider, (call) async {
            if (call.method == 'getApplicationSupportDirectory') {
              return directory.path;
            }
            return null;
          });
      SharedPreferences.setMockInitialValues({});
      final db = DatabaseHelper.instance;
      addTearDown(() async {
        await db.close();
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(pathProvider, null);
        await directory.delete(recursive: true);
      });
      final surveyId = await db.insertSurveySession(
        SurveySession(
          title: 'Test',
          startedAt: DateTime(2026),
          mapMode: SurveyMapMode.plan,
          planCalibration: const PlanCalibration(
            imagePath: 'plan.png',
            widthPx: 100,
            heightPx: 100,
            originLat: 47,
            originLon: 19,
            metersPerPx: 1,
          ),
        ),
      );
      bool? result;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) {
                return TextButton(
                  onPressed: () async {
                    result = await Navigator.of(context).push<bool>(
                      MaterialPageRoute(
                        builder: (_) =>
                            MeasurementEntryScreen(surveySessionId: surveyId),
                      ),
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final saveAndNew = find.byTooltip('Save and new point');
      expect(saveAndNew, findsOneWidget);
      await tester.tap(saveAndNew);
      await tester.pumpAndSettle();
      expect(await db.getMeasurementPoints(surveyId), isEmpty);
      expect(find.text('New measurement point'), findsOneWidget);
      ScaffoldMessenger.of(tester.element(saveAndNew)).clearSnackBars();
      await tester.pumpAndSettle();

      Future<void> fillPoint(String latitude, String value) async {
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Latitude'),
          latitude,
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Longitude'),
          '19',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Measured value'),
          value,
        );
      }

      Future<void> waitForNewForm() async {
        for (var i = 0; i < 100; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          await tester.pump();
          final finder = find.widgetWithText(TextFormField, 'Latitude');
          if (finder.evaluate().isNotEmpty &&
              tester.widget<TextFormField>(finder).controller!.text.isEmpty) {
            return;
          }
        }
        fail('The new measurement form did not open');
      }

      await fillPoint('47', '1');
      await tester.tap(saveAndNew);
      await waitForNewForm();
      await tester.pumpAndSettle();
      expect((await db.getMeasurementPoints(surveyId)).length, 1);
      expect(find.widgetWithText(TextFormField, '47'), findsNothing);
      ScaffoldMessenger.of(tester.element(saveAndNew)).clearSnackBars();
      await tester.pumpAndSettle();

      await fillPoint('48', '2');
      await tester.scrollUntilVisible(
        find.text('Save and new point'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(
        find.widgetWithText(OutlinedButton, 'Save and new point'),
      );
      await waitForNewForm();
      await tester.pumpAndSettle();
      final points = await db.getMeasurementPoints(surveyId);
      expect(points.length, 2);
      expect(points.map((point) => point.latitude), containsAll([47, 48]));

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(result, isTrue);

      result = null;
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await fillPoint('49', '3');
      expect(HardwareButtons.dispatch(ButtonCommand.saveAndNewPoint), isTrue);
      expect(HardwareButtons.dispatch(ButtonCommand.saveAndNewPoint), isTrue);
      await waitForNewForm();
      await tester.pumpAndSettle();
      expect(HardwareButtons.dispatch(ButtonCommand.discardPoint), isTrue);
      expect(HardwareButtons.dispatch(ButtonCommand.discardPoint), isTrue);
      await tester.pumpAndSettle();
      expect(result, isTrue);
      expect((await db.getMeasurementPoints(surveyId)).length, 3);

      result = null;
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await fillPoint('50', '4');
      await tester.tap(find.byTooltip('Save'));
      for (var i = 0; i < 100 && result == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        await tester.pump();
      }
      await tester.pumpAndSettle();
      expect(result, isTrue);
      expect((await db.getMeasurementPoints(surveyId)).length, 4);

      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
