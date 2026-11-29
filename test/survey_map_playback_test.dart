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
  testWidgets('moment playback restarts and uses the full survey color scale', (
    tester,
  ) async {
    await tester.runAsync(() async {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      final directory = await Directory.systemTemp.createTemp('map-playback-');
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
      final imagePath = '${directory.path}/plan.png';
      await File(imagePath)
          .writeAsBytes(image.encodePng(image.Image(width: 100, height: 100)));
      final start = DateTime(2026, 1, 1, 0, 0, 0, 0, 123);
      final surveyId = await db.insertSurveySession(
        SurveySession(
          title: 'Playback',
          startedAt: start,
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
      for (var i = 0; i < 3; i++) {
        final time = start.add(
          Duration(seconds: i * 10, microseconds: i == 2 ? 789 : 0),
        );
        await db.insertMeasurementPoint(
          MeasurementPoint(
            surveySessionId: surveyId,
            latitude: 47 + i * 0.0001,
            longitude: 19,
            type: MeasurementType.countRate,
            value: (i + 1).toDouble(),
            unit: 'cps',
            timestamp: time,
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
        i < 100 && find.byTooltip('Time filter').evaluate().isEmpty;
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        await tester.pump();
      }
      expect(find.byTooltip('Time filter'), findsOneWidget);
      await tester.tap(find.byTooltip('Time filter'));
      await tester.pump();
      await tester.tap(find.byType(Switch));
      await tester.pump();

      Color markerColor() {
        final layers = tester.widgetList<MarkerLayer>(find.byType(MarkerLayer));
        final markers = layers.expand((layer) => layer.markers).toList();
        expect(markers, hasLength(1));
        final gesture = markers.single.child as GestureDetector;
        final stack = gesture.child! as Stack;
        return (stack.children.first as Icon).color!;
      }

      expect(markerColor(), Colors.red.shade500);
      expect(find.text('1.0'), findsOneWidget);
      expect(find.text('3.0'), findsOneWidget);
      await tester.drag(find.byType(Slider), const Offset(-1000, 0));
      await tester.pump();
      expect(markerColor(), Colors.green.shade500);
      await tester.drag(find.byType(Slider), const Offset(1000, 0));
      await tester.pump();
      expect(markerColor(), Colors.red.shade500);
      await tester.tap(find.byTooltip('Play'));
      await tester.pump();
      expect(tester.widget<Slider>(find.byType(Slider)).value, 0);
      expect(markerColor(), Colors.green.shade500);

      await tester.tap(find.byTooltip('One time step forward'));
      await tester.pump();
      expect(markerColor(), Color.lerp(Colors.green, Colors.red, 0.5));
      await tester.tap(find.byTooltip('One time step forward'));
      await tester.pump();
      expect(markerColor(), Colors.red.shade500);
      await tester.tap(find.byTooltip('Play'));
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 450));
      await tester.pump();
      expect(find.byTooltip('Play'), findsOneWidget);
      expect(markerColor(), Colors.red.shade500);
      await tester.tap(find.byTooltip('Play'));
      await tester.pump();
      expect(markerColor(), Colors.green.shade500);
      await tester.tap(find.byType(Switch));
      await tester.pump();
      final range = tester.widget<RangeSlider>(find.byType(RangeSlider));
      expect(range.values.start, 0);
      expect(range.values.end, 20000789);
      expect(find.text('3 points in the selected period'), findsOneWidget);

      range.onChanged!(RangeValues(10000000, range.values.end));
      await tester.pump();
      expect(find.text('1.0'), findsOneWidget);
      expect(find.text('3.0'), findsOneWidget);
      tester.widget<RangeSlider>(find.byType(RangeSlider)).onChanged!(
        const RangeValues(10000000, 10000000),
      );
      await tester.pump();
      expect(markerColor(), Color.lerp(Colors.green, Colors.red, 0.5));
      tester.widget<RangeSlider>(find.byType(RangeSlider)).onChanged!(
        RangeValues(10000000, range.values.end),
      );
      await tester.pump();
      await tester.tap(find.byTooltip('Play'));
      await tester.pump();
      final replayRange = tester.widget<RangeSlider>(find.byType(RangeSlider));
      expect(replayRange.values.start, 10000000);
      expect(replayRange.values.end, replayRange.values.start);
      replayRange.onChanged!(const RangeValues(0, 10000000));
      await tester.pump();
      await tester.drag(find.byType(RangeSlider), const Offset(1000, 0));
      await tester.pump();
      expect(find.text('3 points in the selected period'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
