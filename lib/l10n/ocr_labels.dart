import '../models/ocr_profile.dart';
import '../models/ocr_reading.dart';
import '../services/ocr/ocr_camera_session.dart';
import '../services/ocr/ocr_parser.dart';
import 'app_localizations.dart';

String ocrStatusLabel(AppLocalizations loc, OcrStatus s) => switch (s) {
      OcrStatus.starting => loc.ocrStatusStarting,
      OcrStatus.searching => loc.ocrStatusSearching,
      OcrStatus.confirming => loc.ocrStatusConfirming,
      OcrStatus.stable => loc.ocrStatusStable,
      OcrStatus.uncertain => loc.ocrStatusUncertain,
      OcrStatus.unknownUnit => loc.ocrStatusUnknownUnit,
      OcrStatus.invalid => loc.ocrStatusInvalid,
      OcrStatus.paused => loc.ocrStatusPaused,
      OcrStatus.cameraError => loc.ocrStatusCameraError,
      OcrStatus.engineError => loc.ocrStatusEngineError,
    };

String ocrIssueLabel(AppLocalizations loc, OcrIssue i) => switch (i) {
      OcrIssue.none => '',
      OcrIssue.noText || OcrIssue.noNumber => loc.ocrIssueNoNumber,
      OcrIssue.multipleNumbers => loc.ocrIssueMultiple,
      OcrIssue.ambiguousCharacters => loc.ocrIssueAmbiguous,
      OcrIssue.incomplete => loc.ocrIssueIncomplete,
      OcrIssue.ambiguousSeparator ||
      OcrIssue.separatorMismatch =>
        loc.ocrIssueSeparator,
      OcrIssue.missingSeparator ||
      OcrIssue.decimalsMismatch ||
      OcrIssue.separatorLost =>
        loc.ocrIssueSeparatorMissing,
      OcrIssue.overRange => loc.ocrIssueOverRange,
      OcrIssue.unitMissing => loc.ocrIssueUnitMissing,
      OcrIssue.unitUnknown ||
      OcrIssue.unitUnsupported ||
      OcrIssue.unitConflict =>
        loc.ocrIssueUnitUnknown,
      OcrIssue.unitDiffers => loc.ocrIssueUnitDiffers,
      OcrIssue.outOfRange => loc.ocrIssueOutOfRange,
      OcrIssue.lowConfidence => loc.ocrIssueLowConfidence,
      OcrIssue.methodsDisagree => loc.ocrIssueDisagree,
    };

String ocrMethodLabel(AppLocalizations loc, OcrMethod m) => switch (m) {
      OcrMethod.auto => loc.ocrMethodAuto,
      OcrMethod.general => loc.ocrMethodGeneral,
      OcrMethod.sevenSegment => loc.ocrMethodSevenSegment,
    };

String ocrDisplayLabel(AppLocalizations loc, OcrDisplayType t) => switch (t) {
      OcrDisplayType.lcd => 'LCD',
      OcrDisplayType.led => 'LED',
      OcrDisplayType.dotMatrix => loc.ocrDisplayDotMatrix,
      OcrDisplayType.other => loc.ocrDisplayOther,
    };

String ocrUnitModeLabel(AppLocalizations loc, OcrUnitMode m) => switch (m) {
      OcrUnitMode.app => loc.ocrUnitApp,
      OcrUnitMode.together => loc.ocrUnitTogether,
      OcrUnitMode.separate => loc.ocrUnitSeparate,
      OcrUnitMode.alternating => loc.ocrUnitAlternating,
      OcrUnitMode.manual => loc.ocrUnitManual,
    };

String ocrDecimalLabel(AppLocalizations loc, OcrDecimalMode m) => switch (m) {
      OcrDecimalMode.auto => loc.ocrDecimalAuto,
      OcrDecimalMode.dot => loc.ocrDecimalDot,
      OcrDecimalMode.comma => loc.ocrDecimalComma,
      OcrDecimalMode.none => loc.ocrDecimalNone,
    };

String ocrAcquisitionLabel(AppLocalizations loc, OcrAcquisitionMode m) =>
    switch (m) {
      OcrAcquisitionMode.time => loc.ocrModeTime,
      OcrAcquisitionMode.change => loc.ocrModeChange,
      OcrAcquisitionMode.combined => loc.ocrModeCombined,
    };

/// A jegyzőkönyvbe kerülő megjegyzés egy kamerával leolvasott ponthoz.
String ocrTraceNote(AppLocalizations loc, OcrTrace trace) {
  final c = trace.minConfidence;
  final confidence = c == null ? '–' : '${(c * 100).round()}%';
  if (trace.total > 1) {
    return loc.ocrNoteAveraged(trace.total, confidence);
  }
  final r = trace.readings.first;
  return r.corrected
      ? loc.ocrNoteCorrected(r.rawText)
      : loc.ocrNoteRead(r.rawText, confidence);
}
