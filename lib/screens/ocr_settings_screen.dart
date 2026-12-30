import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';
import '../models/ocr_profile.dart';
import '../services/ocr/ocr_generic_profile.dart';
import 'ocr_profile_edit_screen.dart';

/// Kamera beállítás a főmenüből: az általános mód és a mentett profilok közt
/// egy választóval lehet váltani.
class OcrSettingsScreen extends StatefulWidget {
  const OcrSettingsScreen({super.key});

  @override
  State<OcrSettingsScreen> createState() => _OcrSettingsScreenState();
}

class _OcrSettingsScreenState extends State<OcrSettingsScreen> {
  List<OcrProfile> _profiles = const [];
  OcrProfile? _selected;
  int _tab = 0;

  /// Minden váltás új szerkesztőt nyit, hogy a mezők is frissüljenek.
  int _opened = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _open(null, 0));
  }

  /// A megadott azonosítójú profil, null esetén az általános mód.
  Future<void> _open(int? id, int tab) async {
    final name = AppLocalizations.of(context)!.ocrGeneric;
    final generic = await OcrGenericProfile.load(name);
    final saved = await DatabaseHelper.instance.getOcrProfiles();
    if (!mounted) return;
    setState(() {
      _profiles = [generic, ...saved];
      _selected = _profiles.firstWhere((p) => p.id == id,
          orElse: () => generic);
      _tab = tab;
      _opened++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    if (selected == null) {
      return Scaffold(
        appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.ocrSettingsTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return OcrProfileEditScreen(
      key: ValueKey(_opened),
      profile: selected,
      generic: selected.id == null,
      profiles: _profiles,
      initialTab: _tab,
      onOpenProfile: _open,
    );
  }
}
