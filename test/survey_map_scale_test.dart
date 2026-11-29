import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as image;
import 'package:rad_recon/database/database_helper.dart';
import 'package:rad_recon/l10n/app_localizations.dart';
import 'package:rad_recon/models/measurement_point.dart';
import 'package:rad_recon/models/measurement_type.dart';
import 'package:rad_recon/models/plan_calibration.dart';
import 'package:rad_recon/models/survey_session.dart';
import 'package:rad_recon/screens/survey_map_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  testWidgets('manual color scale filters points and interpolation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.runAsync(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final directory = await Directory.systemTemp.createTemp('map-scale-');
      await databaseFactory.setDatabasesPath(directory.path);
      const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(pathProvider, (call) async {
            return call.method == 'getApplicationSupportDirectory'
                ? directory.path
                : null;
          });
      SharedPreferences.setMockInitialValues({});
      final db = DatabaseHelper.instance;
      addTearDown(() async {
        await db.close();
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(pathProvider, null);
        await directory.delete(recursive: true);
      });

      final imagePath = '${directory.path}/plan.png';
      await File(imagePath)
          .writeAsBytes(image.encodePng(image.Image(width: 100, height: 100)));
      final time = DateTime(2026);
      final surveyId = await db.insertSurveySession(
        SurveySession(
          title: 'Color scale',
          startedAt: time,
          mapMode: SurveyMapMode.plan,
          planCalibration: PlanCalibration(
            imagePath: imagePath,
            widthPx: 100,
            heightPx: 100,
            originLat: 47,
            originLon: 19,
            metersPerPx: 1,
          ),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await db.insertMeasurementPoint(
          MeasurementPoint(
            surveySessionId: surveyId,
            latitude: 47 + (i == 5 ? 0 : i) * 0.0001,
            longitude: 19,
            type: i == 5
                ? MeasurementType.surfaceContamination
                : MeasurementType.countRate,
            value: i.toDouble(),
            unit: i == 5 ? 'Bq/cm²' : 'cps',
            timestamp: time.add(Duration(seconds: i)),
            createdAt: time,
            updatedAt: time,
          ),
        );
      }

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SurveyMapScreen(surveySessionId: surveyId),
        ),
      );
      for (
        var i = 0;
        i < 100 && find.byTooltip('Layers').evaluate().isEmpty;
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        await tester.pump();
      }
      expect(find.byTooltip('Layers'), findsOneWidget);

      List<Marker> markers() => tester
          .widgetList<MarkerLayer>(find.byType(MarkerLayer))
          .expand((layer) => layer.markers)
          .toList();

      Icon markerIcon(int i) {
        final marker = markers().singleWhere(
          (marker) => (marker.point.latitude - (47 + i * 0.0001)).abs() < 1e-8,
        );
        final gesture = marker.child as GestureDetector;
        return ((gesture.child! as Stack).children.first as Icon);
      }

      Future<void> openSettings() async {
        await tester.tap(find.byTooltip('Layers'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Color scale range'));
        await tester.tap(find.text('Color scale range'));
        await tester.pumpAndSettle();
      }

      Future<void> saveSettings() async {
        await tester.tap(find.widgetWithText(FilledButton, 'Save'));
        await tester.pumpAndSettle();
      }

      Future<void> closeSheet() async {
        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();
      }

      await openSettings();
      await tester.tap(find.text('Manual'));
      await tester.pump();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Lower bound'),
        '3',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Upper bound'),
        '1',
      );
      await saveSettings();
      expect(
        find.text('The upper bound must be greater than the lower bound.'),
        findsOneWidget,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Lower bound'),
        'NaN',
      );
      await saveSettings();
      expect(find.text('Enter a valid number.'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Lower bound'),
        '1,0',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Upper bound'),
        '3',
      );
      await saveSettings();
      await closeSheet();

      expect(markers(), hasLength(5));
      expect(markerIcon(0).color, Colors.grey.shade400);
      expect(markerIcon(1).color, Colors.green.shade500);
      expect(markerIcon(2).color, Color.lerp(Colors.green, Colors.red, 0.5));
      expect(markerIcon(3).color, Colors.red.shade500);
      expect(markerIcon(4).color, Colors.grey.shade400);
      expect(find.text('Outside range'), findsOneWidget);

      await tester.tap(find.byTooltip('Time filter'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Switch).first);
      await tester.pump();
      tester.widget<Slider>(find.byType(Slider)).onChanged!(4000000);
      await tester.pump();
      expect(markers(), hasLength(1));
      expect(markerIcon(4).color, Colors.grey.shade400);
      await tester.tap(find.byTooltip('Time filter'));
      await tester.pumpAndSettle();

      await openSettings();
      await tester.tap(find.text('Hide points outside the range'));
      await tester.pump();
      await saveSettings();
      await closeSheet();
      expect(markers(), hasLength(4));
      expect(markerIcon(0).color, Colors.purple);
      expect(markerIcon(1).color, Colors.green.shade500);
      expect(find.text('Outside range'), findsNothing);

      await tester.tap(find.byTooltip('Layers'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Interpolation layer'));
      await tester.pumpAndSettle();
      await closeSheet();
      bool hasInterpolation() => tester
          .widgetList<PolygonLayer>(find.byType(PolygonLayer))
          .any((layer) => layer.polygons.isNotEmpty);
      for (var i = 0; i < 100 && !hasInterpolation(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        await tester.pump();
      }
      expect(hasInterpolation(), isTrue);
      await openSettings();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Lower bound'),
        '1.5',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Upper bound'),
        '2.5',
      );
      await saveSettings();
      await closeSheet();
      await tester.pump();
      expect(hasInterpolation(), isFalse);
      expect(markers(), hasLength(2));

      await openSettings();
      await tester.tap(find.text('Automatic'));
      await tester.pump();
      await saveSettings();
      await closeSheet();
      expect(markers(), hasLength(5));
      expect(markerIcon(0).color, Colors.green.shade500);
      expect(markerIcon(4).color, Colors.red.shade500);

      await openSettings();
      await tester.tap(find.text('Manual'));
      await tester.pump();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Lower bound'),
        '-1e308',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Upper bound'),
        '1e308',
      );
      await saveSettings();
      await closeSheet();
      expect(markerIcon(0).color, Color.lerp(Colors.green, Colors.red, 0.5));

      await openSettings();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Lower bound'),
        '1',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Upper bound'),
        '3',
      );
      await saveSettings();
      await tester.tap(
        find.byWidgetPredicate((w) => w is DropdownButtonFormField),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Surface contamination (Bq/cm²)').last);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Color scale range'));
      await tester.tap(find.text('Color scale range'));
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsNothing);
      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();
      await closeSheet();
      expect(markers(), hasLength(5));

      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
