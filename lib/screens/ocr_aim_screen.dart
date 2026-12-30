import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/ocr_profile.dart';
import '../services/ocr/ocr_camera_session.dart';
import '../widgets/ocr_camera_panel.dart';

/// Futó mérés közben a kijelölt terület igazítása, a mérés leállítása nélkül.
/// A módosított profilt adja vissza, vagy null-t, ha nem változott.
class OcrAimScreen extends StatelessWidget {
  const OcrAimScreen({
    super.key,
    required this.session,
    required this.onProfileChanged,
  });

  final OcrCameraSession session;
  final ValueChanged<OcrProfile> onProfileChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(loc.ocrAim)),
      body: SafeArea(
        child: OcrAimPanel(
          session: session,
          onRoiChanged: (v, u) {
            final p = session.profile.copyWith(valueRoi: v, unitRoi: u);
            session.updateProfile(p);
            onProfileChanged(p);
          },
          onCorrect: () => unawaited(correctAndSubmit(context, session)),
        ),
      ),
    );
  }
}

/// Kézi javítás a futó mérésnek.
Future<void> correctAndSubmit(
    BuildContext context, OcrCameraSession session) async {
  final candidate = session.candidate;
  final result =
      await showOcrCorrectionDialog(context, session.profile, candidate);
  if (result == null) return;
  session.submit(result.$1, result.$2, candidate);
}
