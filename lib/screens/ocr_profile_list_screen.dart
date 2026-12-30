import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';
import '../l10n/modbus_quantity_labels.dart';
import '../l10n/ocr_labels.dart';
import '../models/measurement_type.dart';
import '../models/ocr_profile.dart';
import '../services/ocr/ocr_units.dart';
import '../widgets/ocr_profile_name_dialog.dart';
import 'ocr_profile_edit_screen.dart';

/// Kamerás műszerprofilok: létrehozás, szerkesztés, másolás, törlés.
class OcrProfileListScreen extends StatefulWidget {
  const OcrProfileListScreen({super.key});

  @override
  State<OcrProfileListScreen> createState() => _OcrProfileListScreenState();
}

class _OcrProfileListScreenState extends State<OcrProfileListScreen> {
  List<OcrProfile>? _profiles;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final all = await DatabaseHelper.instance.getOcrProfiles();
    if (mounted) setState(() => _profiles = all);
  }

  Future<void> _edit(OcrProfile profile) async {
    final saved = await Navigator.of(context).push<OcrProfile>(
      MaterialPageRoute(builder: (_) => OcrProfileEditScreen(profile: profile)),
    );
    if (saved != null) await _reload();
  }

  Future<void> _duplicate(OcrProfile p) async {
    final loc = AppLocalizations.of(context)!;
    await DatabaseHelper.instance.saveOcrProfile(
        p.copyWith(clearId: true, name: loc.ocrCopyName(p.name)));
    await _reload();
  }

  Future<void> _delete(OcrProfile p) async {
    final id = p.id;
    if (id == null || !await confirmOcrProfileDelete(context, p)) return;
    await DatabaseHelper.instance.deleteOcrProfile(id);
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final profiles = _profiles;
    return Scaffold(
      appBar: AppBar(title: Text(loc.ocrProfiles)),
      body: profiles == null
          ? const Center(child: CircularProgressIndicator())
          : profiles.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(loc.ocrProfilesEmpty,
                        textAlign: TextAlign.center),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: profiles.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final p = profiles[index];
                    final maker = [p.manufacturer, p.model]
                        .where((s) => s.isNotEmpty)
                        .join(' ');
                    return ListTile(
                      leading: const Icon(Icons.photo_camera_outlined),
                      title: Text(p.name),
                      subtitle: Text([
                        if (maker.isNotEmpty) maker,
                        '${modbusChannelLabel(loc, p.channel, p.type.label(context))}'
                            ' (${p.unit})',
                        ocrMethodLabel(loc, p.method),
                      ].join(' · ')),
                      onTap: () => _edit(p),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.copy),
                            tooltip: loc.ocrDuplicate,
                            onPressed: () => _duplicate(p),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: loc.deleteButton,
                            onPressed: () => _delete(p),
                          ),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(OcrProfile.handheld(
          name: '',
          unitMode: OcrUnitMode.manual,
          unit: ocrAppUnitFor(MeasurementType.doseRate),
        )),
        icon: const Icon(Icons.add),
        label: Text(loc.ocrNewProfile),
      ),
    );
  }
}
