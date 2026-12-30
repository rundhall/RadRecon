import 'dart:async';

import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';
import '../l10n/modbus_quantity_labels.dart';
import '../models/gas_reading.dart';
import '../models/modbus_reading.dart';
import '../services/ocr/ocr_units.dart';
import '../models/measurement_type.dart';
import '../models/ocr_profile.dart';
import '../services/measurement_input.dart';
import '../services/ocr/ocr_camera_session.dart';
import '../services/ocr/ocr_generic_profile.dart';
import '../widgets/ocr_camera_panel.dart';
import '../widgets/ocr_profile_name_dialog.dart';
import 'ocr_profile_edit_screen.dart';
import 'ocr_profile_list_screen.dart';

/// Egyszeri kamerás leolvasás eredménye a mérésrögzítő űrlapnak.
class OcrScanResult {
  const OcrScanResult(this.profile, this.reading);

  final OcrProfile profile;
  final MeasurementReadResult reading;
}

/// Egy érték leolvasása a műszer kijelzőjéről. Az első stabil értéknél a
/// leolvasás megáll, és az érték nyugodtan átvehető; új leolvasás gombra
/// indul. Csak stabil vagy kézzel megerősített érték vehető át.
class OcrScanScreen extends StatefulWidget {
  const OcrScanScreen({
    super.key,
    this.instrumentId,
    required this.type,
    this.quantity,
    this.unit,
  });

  /// Az űrlapon kiválasztott műszer: ha van hozzá profil, azzal indul.
  final int? instrumentId;
  final MeasurementType type;

  /// Az űrlapon kiválasztott gáz és egység; az általános mód ezt követi.
  final String? quantity;
  final String? unit;

  @override
  State<OcrScanScreen> createState() => _OcrScanScreenState();
}

class _OcrScanScreenState extends State<OcrScanScreen> {
  List<OcrProfile> _profiles = const [];

  /// Az általános mód mentett beállításai, az űrlaphoz igazítás nélkül.
  OcrProfile? _stored;

  /// Az eredeti felismerő beállításai, amíg a másik csak próba.
  OcrProfile? _beforeSwitch;
  OcrProfile? _selected;
  OcrCameraSession? _session;

  /// A húzás közbeni módosítások csak a végén íródnak ki.
  Timer? _saveTimer;
  OcrProfile? _unsaved;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _flush();
    unawaited(_session?.close());
    super.dispose();
  }

  Future<void> _load() async {
    final loc = AppLocalizations.of(context)!;
    final all = await _fetch();
    if (!mounted) return;
    final generic = all.first;
    final saved = all.skip(1);
    final id = widget.instrumentId;
    final own = id == null
        ? const <OcrProfile>[]
        : [
            for (final p in saved)
              if (p.instrumentId == id) p,
          ];
    final first = own.where((p) => p.type == widget.type).firstOrNull ??
        own.firstOrNull ??
        generic;
    setState(() {
      _profiles = all;
      _selected = first;
      final session = OcrCameraSession(first, loc, holdOnStable: true);
      _session = session;
      unawaited(session.start());
    });
  }

  /// Az általános mód, utána a mentett profilok.
  Future<List<OcrProfile>> _fetch() async {
    final name = AppLocalizations.of(context)!.ocrGeneric;
    final saved = await DatabaseHelper.instance.getOcrProfiles();
    final stored = await OcrGenericProfile.load(name);
    _stored = stored;
    return [_forForm(stored), ...saved];
  }

  /// A mostani beállítások mentése új profilként. A leolvasott érték megmarad.
  Future<void> _saveAsNew() async {
    final p = _selected;
    if (p == null) return;
    final loc = AppLocalizations.of(context)!;
    final instruments = await DatabaseHelper.instance.getInstruments();
    if (!mounted) return;
    final instrumentId = widget.instrumentId;
    final instrument = instrumentId == null
        ? null
        : instruments.where((i) => i.id == instrumentId).firstOrNull;
    final name = await showOcrProfileNameDialog(
      context,
      initial: p.id == null ? instrument?.name ?? '' : loc.ocrCopyName(p.name),
    );
    if (name == null || !mounted) return;
    _flush();
    _beforeSwitch = null;
    final id = await DatabaseHelper.instance
        .saveOcrProfile(p.asNewProfile(name, instrumentId: instrument?.id));
    if (!mounted) return;
    final all = await _fetch();
    if (!mounted) return;
    final created = all.firstWhere((e) => e.id == id);
    setState(() {
      _profiles = all;
      _selected = created;
    });
    _session?.adoptSaved(created);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(loc.ocrProfileSaved)));
  }

  /// A profilok listája: új, szerkesztés, másolás, törlés.
  Future<void> _manage() async {
    final p = _selected;
    if (p == null || !await _releaseCamera() || !mounted) return;
    final before = {for (final e in _profiles) e.id};
    await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => const OcrProfileListScreen()));
    if (!mounted) return;
    final all = await _fetch();
    if (!mounted) return;
    // A most felvett profil, különben az eddigi, ha még megvan.
    _reopen(
      all,
      all.where((e) => !before.contains(e.id)).firstOrNull ??
          all.where((e) => e.id == p.id).firstOrNull ??
          all.first,
    );
  }

  /// A megnyíló képernyő saját kamerát használ, addig ez elengedi.
  Future<bool> _releaseCamera() async {
    final session = _session;
    if (session == null) return false;
    _flush();
    setState(() => _session = null);
    await session.close();
    return true;
  }

  void _reopen(List<OcrProfile> all, OcrProfile selected) {
    final next = OcrCameraSession(selected, AppLocalizations.of(context)!,
        holdOnStable: true);
    setState(() {
      _profiles = all;
      _selected = selected;
      _beforeSwitch = null;
      _session = next;
    });
    unawaited(next.start());
  }

  /// Az általános mód az űrlap mennyiségét olvassa, különben a szám más
  /// mennyiségként kerülne vissza.
  OcrProfile _forForm(OcrProfile p) {
    final type = widget.type;
    if (!kModbusMeasurableTypes.contains(type)) return p;
    final quantity = widget.quantity ??
        (p.type == type ? p.quantity : null) ??
        switch (type) {
          MeasurementType.meteorology => kModbusMeteoUnits.keys.first,
          MeasurementType.gasMeasurement => gasSpecies.first.name,
          _ => null,
        };
    final changed = p.type != type || p.quantity != quantity;
    if (!changed && p.unitMode != OcrUnitMode.app) return p;
    final formUnit = widget.unit;
    final adapted = p.copyWith(
      type: type,
      quantity: quantity,
      clearQuantity: quantity == null,
      unit: formUnit != null && ocrUnitsFor(type, quantity).contains(formUnit)
          ? formUnit
          : ocrAppUnitFor(type, quantity),
    );
    // A tartomány, a tizedesek és az írásmódok a másik mennyiségé voltak.
    return changed
        ? adapted.copyWith(
            clearRange: true, clearDecimals: true, unitAliases: const {})
        : adapted;
  }

  /// Próba a másik felismerővel. Csak akkor marad meg, ha beválik.
  void _tryOther() {
    final p = _selected;
    if (p == null) return;
    _beforeSwitch ??= p;
    final next = p.withOtherMethod();
    final i = _profiles.indexWhere((e) => identical(e, p));
    setState(() {
      _selected = next;
      if (i >= 0) _profiles = [..._profiles]..[i] = next;
    });
    _session?.updateProfile(next);
  }

  void _select(OcrProfile p) {
    _flush();
    _beforeSwitch = null;
    setState(() => _selected = p);
    _session?.updateProfile(p);
  }

  /// A kijelölt terület mentése, hogy legközelebb ne kelljen újra igazítani.
  void _saveProfile(OcrProfile p) {
    final i = _profiles.indexWhere((e) => identical(e, _selected));
    setState(() {
      _selected = p;
      if (i >= 0) _profiles = [..._profiles]..[i] = p;
    });
    _unsaved = p;
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 600), _flush);
  }

  void _flush() {
    _saveTimer?.cancel();
    _saveTimer = null;
    var p = _unsaved;
    _unsaved = null;
    if (p == null) return;
    final before = _beforeSwitch;
    if (before != null) {
      p = p.copyWith(
        method: before.method,
        minConfidence: before.minConfidence,
        unitMode: before.unitMode,
      );
    }
    if (p.id != null) {
      unawaited(DatabaseHelper.instance.saveOcrProfile(p));
      return;
    }
    // Itt csak a kijelölt terület és a felismerő változik, a mennyiség nem.
    final stored = (_stored ?? p).copyWith(
      valueRoi: p.valueRoi,
      unitRoi: p.unitRoi,
      method: p.method,
      minConfidence: p.minConfidence,
      unitMode: p.unitMode,
    );
    _stored = stored;
    unawaited(OcrGenericProfile.save(stored));
  }

  Future<void> _settings() async {
    final p = _selected;
    if (p == null || !await _releaseCamera() || !mounted) return;
    final saved = await Navigator.of(context).push<OcrProfile>(
      MaterialPageRoute(
        builder: (_) => OcrProfileEditScreen(profile: p, generic: p.id == null),
      ),
    );
    if (!mounted) return;
    if (saved == null) {
      final before = _beforeSwitch;
      _reopen(_profiles, p);
      _beforeSwitch = before;
      return;
    }
    // Új profilként is elmenthette, ezért a lista is frissül.
    final all = await _fetch();
    if (!mounted) return;
    if (saved.id == null) {
      // Az itt választott mennyiség marad, akkor is, ha az űrlapé más.
      _reopen([saved, ...all.skip(1)], saved);
    } else {
      _reopen(all, all.firstWhere((e) => e.id == saved.id, orElse: () => all.first));
    }
  }

  Future<void> _use() async {
    final session = _session;
    if (session == null) return;
    final result = await session.read();
    if (!mounted) return;
    if (!result.success) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result.errorMessage ?? '')));
      return;
    }
    if (_beforeSwitch != null) {
      // Ezzel a felismerővel sikerült: legközelebb ezzel indul.
      _beforeSwitch = null;
      _saveProfile(session.profile);
      _flush();
    }
    Navigator.of(context).pop(OcrScanResult(session.profile, result));
  }

  Future<void> _correct() async {
    final session = _session;
    if (session == null) return;
    final candidate = session.candidate;
    final edited =
        await showOcrCorrectionDialog(context, session.profile, candidate);
    if (edited == null || !mounted) return;
    final result = session.correct(edited.$1, edited.$2, candidate);
    if (result == null) return;
    Navigator.of(context).pop(OcrScanResult(session.profile, result));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = _session;
    final selected = _selected;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.ocrScanTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            tooltip: loc.ocrSettingsTitle,
            onPressed: session == null ? null : _settings,
          ),
        ],
      ),
      body: session == null || selected == null
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
                    child: Row(children: [
                      Expanded(
                        child: DropdownButtonFormField<OcrProfile>(
                      key: ObjectKey(selected),
                      initialValue: selected,
                      isExpanded: true,
                      decoration: InputDecoration(
                          labelText: loc.ocrProfile, isDense: true),
                      items: [
                        for (final p in _profiles)
                          DropdownMenuItem(
                            value: p,
                            child: Text(
                              '${p.name} · '
                              '${modbusChannelLabel(loc, p.channel, p.type.label(context))}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (p) {
                        if (p != null) _select(p);
                      },
                        ),
                      ),
                      PopupMenuButton<VoidCallback>(
                        tooltip: loc.ocrProfiles,
                        onSelected: (action) => action(),
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: _saveAsNew,
                            child: Row(children: [
                              const Icon(Icons.save_as_outlined),
                              const SizedBox(width: 8),
                              Flexible(child: Text(loc.ocrSaveAsNew)),
                            ]),
                          ),
                          PopupMenuItem(
                            value: _manage,
                            child: Row(children: [
                              const Icon(Icons.list_alt),
                              const SizedBox(width: 8),
                              Flexible(child: Text(loc.ocrProfiles)),
                            ]),
                          ),
                        ],
                      ),
                    ]),
                  ),
                  Expanded(
                    child: OcrAimPanel(
                      session: session,
                      onRoiChanged: (v, u) {
                        final p = selected.copyWith(valueRoi: v, unitRoi: u);
                        _saveProfile(p);
                        session.updateProfile(p);
                      },
                      onCorrect: _correct,
                      onTryOther: _tryOther,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: ListenableBuilder(
                      listenable: session,
                      // Mindkét gomb mindig a helyén van, csak szürkül.
                      builder: (context, _) => Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: session.isHeld
                                  ? session.resumeReading
                                  : null,
                              icon: const Icon(Icons.refresh),
                              label: Text(loc.ocrReadAgain),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: session.isHeld ? _use : null,
                              icon: const Icon(Icons.check),
                              label: Text(loc.ocrUseValue),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
