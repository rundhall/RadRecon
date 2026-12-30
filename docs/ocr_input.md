# Camera (OCR) input

Reads the value and unit from an instrument display with the phone camera and feeds them into the existing data acquisition, next to Modbus. Everything runs on the device; no internet connection is needed.

## How it fits in

```
Modbus/TCP  ── ModbusLiveSession ─┐
                                  ├─ MeasurementInputSession ── AutoLogScreen ── averaging (value_averager)
Camera ────── OcrCameraSession ───┘        .read()                            ├─ dose, chart, alarms, displays
                                                                              └─ measurement_points ── map, export, protocol
```

`MeasurementInputSession` (`lib/services/measurement_input.dart`) is the common input. A reading is a `MeasurementReadResult`; `ModbusReadResult` is now an alias of it. The camera adds no averaging, history or export of its own.

| Step | File |
|---|---|
| Camera, lifecycle, recognition loop | `lib/services/ocr/ocr_camera_session.dart` |
| Crop, rotation, contrast, noise | `lib/services/ocr/gray_image.dart` |
| Recognizers (`OcrEngine`) | `lib/services/ocr/ocr_engine.dart`, `seven_segment.dart` |
| Number and unit interpretation | `lib/services/ocr/ocr_parser.dart`, `ocr_units.dart` |
| Stability, change detection | `lib/services/ocr/ocr_stability.dart` |
| Android text recognition (ML Kit, bundled model) | `android/.../OcrChannel.kt` |
| iOS text recognition (Apple Vision) | `ios/Runner/AppDelegate.swift`, `OcrChannel` |

To add a recognizer, implement `OcrEngine` and list it in `ocrEnginesFor`.

## Storage

Schema version 47 adds two things to the existing database:

- `ocr_profiles`: how to read a display. No measurements.
- `measurement_points.ocr_json`: the original OCR text, recognized value and unit, confidence, recognizer and manual-correction flag of the readings behind a point. It is included in the point exchange ZIP, and shortened in the CSV and Word/PDF notes.

The generic mode keeps its last settings in SharedPreferences.

## Unit modes

| Mode | Unit |
|---|---|
| Number only, app unit (default of the generic mode) | the unit set in the app, re-read on every load |
| Number only, set unit (default of a new profile) | the unit stored in the profile |
| Together, separate area, alternating | read from the display |

The number-only modes drop words and units around the number. Text that could be a misread digit or a multiplier (`0.1S`, `1.2k`) is not dropped and stays uncertain. If a known unit that contradicts the configured one is visible (mSv/h instead of µSv/h), the value is refused. The seven-segment recognizer cannot read letters: it skips a smaller unit printed after the number, and the text recognizer looks at the same area only to find a contradicting unit. When opened from a measurement point, the generic mode follows the quantity and unit of the form.

## Integrity rules

- A value is passed on only after the set number of identical consecutive readings (default 3). A unit change needs twice as many.
- Digits, letters and decimal separators are never replaced. `O.15`, `015`, `12.` or an ambiguous `1.234` is shown as uncertain.
- A decimal point that disappears while the digits stay about the same (1.23, then 124) is held back until confirmed. A real jump is passed on.
- Units are converted only by factors defined in the app. An unknown unit is never assumed; a unit that comes from the app or the profile is stored as manual.
- A value outside the optional expected range is shown and can be confirmed. It is not dropped silently.
- A reading older than about 3 seconds is not reported as current.

## Recording modes

| Mode | Points |
|---|---|
| At intervals | one per interval of the automatic logging |
| On change | one per stable change at or above the threshold |
| Combined | both |

With averaged saving or distance logging the timing of the automatic logging applies. Uncertain readings count as failed readings, like a missed Modbus answer.

## Platforms

- iOS 15.0 or later (unchanged). Vision is part of the system, no pod is added.
- Android: the minimum of the Flutter SDK in use, at least API 23 for ML Kit. The bundled model adds about 4 MB per architecture.
- Windows, macOS and Linux: the camera source is hidden.

## Limitations

- Quantities are the ones RadRecon can store: dose rate, surface contamination, count rate, gas and meteorology.
- One camera source at a time, and only while the app is in the foreground.
- The camera screens are locked to portrait. Tablets and foldables that ignore the lock may show the marked area shifted.
- The generic mode and new profiles start with the seven-segment recognizer and 60% minimum confidence. Dot matrix and graphic displays need the general recognizer.
- The seven-segment recognizer needs digits at least about 30 pixels high and one row of digits in the area.
- Camera readings are an aid. Verify them against the instrument display.
