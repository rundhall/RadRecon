import 'dart:async';

import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';
import '../l10n/domain_labels.dart';
import '../l10n/modbus_quantity_labels.dart';
import '../l10n/ocr_labels.dart';
import '../models/gas_reading.dart';
import '../models/instrument.dart';
import '../models/measurement_type.dart';
import '../models/modbus_reading.dart';
import '../models/ocr_profile.dart';
import '../services/number_input.dart';
import '../services/ocr/ocr_camera_session.dart';
import '../services/ocr/ocr_generic_profile.dart';
import '../services/ocr/ocr_hint.dart';
import '../services/ocr/ocr_units.dart';
import '../widgets/ocr_camera_panel.dart';
import '../widgets/ocr_profile_name_dialog.dart';
import '../widgets/quantity_field.dart';

/// Kamerás profil szerkesztése: az első lapon a beállítások, az előnézetben
/// élő képen jelölhetők ki a területek. A kamera csak az előnézethez indul el.
///
/// Mentéskor a mentett profillal tér vissza.
class OcrProfileEditScreen extends StatefulWidget {
  const OcrProfileEditScreen({
    super.key,
    required this.profile,
    this.generic = false,
    this.profiles = const [],
    this.initialTab = 0,
    this.onOpenProfile,
  });

  final OcrProfile profile;

  /// Az általános (profil nélküli) mód beállításai: név és műszer nélkül.
  final bool generic;

  /// A választóban felkínált profilok, köztük a [profile].
  final List<OcrProfile> profiles;
  final int initialTab;

  /// Másik profil megnyitása ugyanitt (azonosító, lap). Ha adott, a képernyő
  /// tetején profilválasztó és törlés is van.
  final void Function(int? id, int tab)? onOpenProfile;

  @override
  State<OcrProfileEditScreen> createState() => _OcrProfileEditScreenState();
}

class _OcrProfileEditScreenState extends State<OcrProfileEditScreen>
    with SingleTickerProviderStateMixin {
  static const _previewTab = 1;

  late final _tabs = TabController(
      length: 2, initialIndex: widget.initialTab, vsync: this)
    ..addListener(_onTab);
  bool _started = false;
  late OcrProfile _p = widget.profile;
  OcrCameraSession? _session;
  List<Instrument> _instruments = const [];
  bool _saving = false;

  /// A megnyitáskori állapot, és a választó újraépítése mégsem esetén.
  late final String _opened;
  int _pickerBuild = 0;

  late final _name = TextEditingController(text: _p.name);
  late final _manufacturer = TextEditingController(text: _p.manufacturer);
  late final _model = TextEditingController(text: _p.model);
  late final _decimals =
      TextEditingController(text: _p.decimals?.toString() ?? '');
  late final _min = TextEditingController(text: _number(_p.rangeMin));
  late final _max = TextEditingController(text: _number(_p.rangeMax));
  late final _change =
      TextEditingController(text: _number(_p.changeThreshold));

  static String _number(double? v) =>
      v == null ? '' : QuantityField.formatNumber(v);

  @override
  void initState() {
    super.initState();
    _opened = _signature();
    unawaited(_loadInstruments());
  }

  String _signature() => '${[
        _p.toMap(),
        for (final c in [
          _name,
          _manufacturer,
          _model,
          _decimals,
          _min,
          _max,
          _change,
        ])
          c.text,
      ]}';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_session != null) return;
    final session = OcrCameraSession(_p, AppLocalizations.of(context)!);
    _session = session;
    if (widget.initialTab == _previewTab) {
      _started = true;
      unawaited(session.start());
    }
  }

  void _onTab() {
    final session = _session;
    if (session == null) return;
    final preview = _tabs.index == _previewTab;
    if (preview && !_started) {
      _started = true;
      unawaited(session.start());
    } else if (_started) {
      session.setPaused(!preview);
    }
    if (preview) FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _tabs.dispose();
    unawaited(_session?.close());
    for (final c in [
      _name,
      _manufacturer,
      _model,
      _decimals,
      _min,
      _max,
      _change,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadInstruments() async {
    final all = await DatabaseHelper.instance.getInstruments();
    if (mounted) setState(() => _instruments = all);
  }

  void _update(OcrProfile p) {
    setState(() => _p = p);
    _session?.updateProfile(p);
  }

  /// Alaphelyzet. Csak mentéskor lesz végleges, ezért nem kérdez vissza.
  void _reset() {
    final p = _p.withDefaults(
      unitMode: widget.generic ? OcrUnitMode.app : OcrUnitMode.manual,
      unit: widget.generic ? ocrAppUnitFor(_p.type, _p.quantity) : _p.unit,
    );
    for (final c in [_decimals, _min, _max]) {
      c.clear();
    }
    _change.text = _number(p.changeThreshold);
    _update(p);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context)!.ocrResetDone)));
  }

  void _setMethod(OcrProfile p, OcrMethod m) => _update(p.copyWith(
        method: m,
        unitMode: m == OcrMethod.sevenSegment && !p.unitMode.isNumberOnly
            ? OcrUnitMode.separate
            : p.unitMode,
        // A kézzel átállított küszöb marad.
        minConfidence: p.minConfidence == p.method.defaultConfidence
            ? m.defaultConfidence
            : p.minConfidence,
      ));

  void _setType(MeasurementType type) {
    final quantity = switch (type) {
      MeasurementType.meteorology => kModbusMeteoUnits.keys.first,
      MeasurementType.gasMeasurement => gasSpecies.first.name,
      _ => null,
    };
    _setQuantity(type, quantity);
  }

  void _setQuantity(MeasurementType type, String? quantity) {
    final units = ocrUnitsFor(type, quantity);
    final unit = _p.unitMode == OcrUnitMode.app
        ? ocrAppUnitFor(type, quantity)
        : units.contains(_p.unit)
        ? _p.unit
        : type == MeasurementType.doseRate
            ? 'µSv/h'
            : units.first;
    _update(_p.copyWith(
      type: type,
      quantity: quantity,
      clearQuantity: quantity == null,
      unit: unit,
      unitAliases: const {},
    ));
  }

  /// A szöveges mezők érvényesítése. Null, ha valamelyik hibás.
  OcrProfile? _collect() {
    final loc = AppLocalizations.of(context)!;
    String? error;
    double? optional(TextEditingController c) {
      if (c.text.trim().isEmpty) return null;
      final v = parseDecimal(c.text);
      if (v == null) error = loc.numberRequiredError;
      return v;
    }

    final name = widget.generic ? widget.profile.name : _name.text.trim();
    if (name.isEmpty) error = loc.requiredFieldError;
    final min = optional(_min);
    final max = optional(_max);
    final change = optional(_change) ?? 0;
    if (min != null && max != null && min >= max) error = loc.ocrRangeInvalid;
    final decimals =
        _decimals.text.trim().isEmpty ? null : int.tryParse(_decimals.text.trim());
    if (_decimals.text.trim().isNotEmpty &&
        (decimals == null || decimals < 0 || decimals > 6)) {
      error = loc.numberRequiredError;
    }
    if (change < 0) error = loc.numberRequiredError;
    final message = error;
    if (message != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
      return null;
    }
    return _p.copyWith(
      name: name,
      manufacturer: _manufacturer.text.trim(),
      model: _model.text.trim(),
      decimals: decimals,
      clearDecimals: decimals == null,
      rangeMin: min,
      rangeMax: max,
      clearRange: true,
      changeThreshold: change,
    );
  }

  Future<void> _save() async {
    final saved = await _persist();
    if (saved != null && mounted) Navigator.of(context).pop(saved);
  }

  /// Mentés kilépés nélkül. Null, ha valamelyik mező hibás.
  Future<OcrProfile?> _persist() async {
    final p = _collect();
    if (p == null || _saving) return null;
    setState(() => _saving = true);
    if (widget.generic) {
      await OcrGenericProfile.save(p);
      return p;
    }
    final id = await DatabaseHelper.instance.saveOcrProfile(p);
    return p.copyWith(id: id);
  }

  /// Váltás másik profilra; a nem mentett módosításra rákérdez.
  Future<void> _switchTo(int? id) async {
    final open = widget.onOpenProfile;
    if (open == null || _saving || id == widget.profile.id) return;
    if (_signature() != _opened) {
      final loc = AppLocalizations.of(context)!;
      final save = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(loc.ocrUnsavedTitle),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(loc.cancelButton),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(loc.ocrDiscard),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(loc.saveButton),
            ),
          ],
        ),
      );
      if (!mounted) return;
      final stay = save == null || (save && await _persist() == null);
      if (!mounted) return;
      if (stay) {
        // A választó ugorjon vissza a nyitott profilra.
        setState(() => _pickerBuild++);
        return;
      }
    }
    open(id, _tabs.index);
  }

  Future<void> _delete() async {
    final id = widget.profile.id;
    if (id == null || _saving) return;
    if (!await confirmOcrProfileDelete(context, widget.profile)) return;
    if (!mounted) return;
    setState(() => _saving = true);
    await DatabaseHelper.instance.deleteOcrProfile(id);
    widget.onOpenProfile?.call(null, 0);
  }

  Widget _picker(AppLocalizations loc) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 4, 4),
        child: Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<int?>(
                key: ValueKey(_pickerBuild),
                initialValue: widget.profile.id,
                isExpanded: true,
                decoration: InputDecoration(
                    labelText: loc.ocrProfile, isDense: true),
                items: [
                  for (final p in widget.profiles)
                    DropdownMenuItem<int?>(
                      value: p.id,
                      child: Text(p.name,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: _saving ? null : _switchTo,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: loc.deleteButton,
              // Az általános mód nem törölhető, csak alaphelyzetbe állítható.
              onPressed: widget.generic || _saving ? null : _delete,
            ),
          ],
        ),
      );

  /// Az általános beállítások mentése külön műszerprofilként.
  Future<void> _saveAsNew() async {
    final p = _collect();
    if (p == null || _saving) return;
    final loc = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final name = await showOcrProfileNameDialog(context);
    if (name == null || !mounted) return;
    setState(() => _saving = true);
    final created = p.asNewProfile(name);
    final id = await DatabaseHelper.instance.saveOcrProfile(created);
    messenger.showSnackBar(SnackBar(content: Text(loc.ocrProfileSaved)));
    if (!mounted) return;
    final open = widget.onOpenProfile;
    if (open != null) {
      open(id, _tabs.index);
    } else {
      Navigator.of(context).pop(created.copyWith(id: id));
    }
  }

  Future<void> _addAlias() async {
    final result = await showDialog<(String, String)>(
      context: context,
      builder: (_) =>
          _AliasDialog(units: ocrUnitsFor(_p.type, _p.quantity)),
    );
    if (result == null || !mounted) return;
    _update(_p.copyWith(
        unitAliases: {..._p.unitAliases, result.$1: result.$2}));
  }

  Widget _dropdown<T>({
    required String label,
    required T value,
    required List<T> values,
    required String Function(T) text,
    required ValueChanged<T> onChanged,
    String? helper,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: DropdownButtonFormField<T>(
          key: ValueKey('$label-$value-${values.length}'),
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: label,
            helperText: helper,
            helperMaxLines: 4,
          ),
          items: [
            for (final v in values)
              DropdownMenuItem<T>(value: v, child: Text(text(v))),
          ],
          onChanged: (v) {
            if (v is T) onChanged(v);
          },
        ),
      );

  Widget _field(TextEditingController c, String label,
          {bool number = false, String? helper}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: c,
          keyboardType: number
              ? const TextInputType.numberWithOptions(
                  decimal: true, signed: true)
              : null,
          decoration: InputDecoration(
              labelText: label, helperText: helper, helperMaxLines: 4),
        ),
      );

  Widget _slider(String label, double value, double min, double max,
          int divisions, String text, ValueChanged<double> onChanged) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: $text'),
          Slider(
            value: value.clamp(min, max).toDouble(),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ],
      );

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 8),
        child: Text(text, style: Theme.of(context).textTheme.titleSmall),
      );

  Widget _settings(AppLocalizations loc) {
    final p = _p;
    final units = ocrUnitsFor(p.type, p.quantity);
    final quantities = switch (p.type) {
      MeasurementType.meteorology => kModbusMeteoUnits.keys.toList(),
      MeasurementType.gasMeasurement => [for (final g in gasSpecies) g.name],
      _ => const <String>[],
    };
    final instrumentId =
        _instruments.any((i) => i.id == p.instrumentId) ? p.instrumentId : null;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (!widget.generic) ...[
          _field(_name, loc.ocrProfileName),
          _field(_manufacturer, loc.ocrManufacturer),
          _field(_model, loc.ocrModel),
          _dropdown<int?>(
            label: loc.instrumentLabel,
            helper: loc.ocrInstrumentHelper,
            value: instrumentId,
            values: [null, for (final i in _instruments) i.id],
            text: (id) => id == null
                ? '–'
                : _instruments.firstWhere((i) => i.id == id).name,
            onChanged: (id) => _update(
                p.copyWith(instrumentId: id, clearInstrument: id == null)),
          ),
        ],
        _dropdown<MeasurementType>(
          label: loc.modbusQuantityLabel,
          value: p.type,
          values: kModbusMeasurableTypes,
          text: (t) => t.label(context),
          onChanged: _setType,
        ),
        if (quantities.isNotEmpty)
          _dropdown<String>(
            label: loc.modbusChannelQuantityLabel,
            value: quantities.contains(p.quantity)
                ? p.quantity!
                : quantities.first,
            values: quantities,
            text: (q) => p.type == MeasurementType.meteorology
                ? modbusMeteoLabel(loc, q)
                : localizedGasName(loc, q),
            onChanged: (q) => _setQuantity(p.type, q),
          ),
        _title(loc.ocrRoiUnit),
        _dropdown<OcrUnitMode>(
          label: loc.ocrUnitPlace,
          value: p.unitMode,
          values: [
            for (final m in OcrUnitMode.values)
              // Mentett profilnál az egység rögzített: a műszer kijelzője nem
              // változik, ha az appban másik egységet állítanak be.
              if ((widget.generic || m != OcrUnitMode.app) &&
                  (p.method != OcrMethod.sevenSegment ||
                      m == OcrUnitMode.separate ||
                      m.isNumberOnly))
                m,
          ],
          text: (m) => ocrUnitModeLabel(loc, m),
          helper: p.unitMode.isNumberOnly ? loc.ocrNumberOnlyHelper : null,
          onChanged: (m) => _update(p.copyWith(
            unitMode: m,
            unit: m == OcrUnitMode.app
                ? ocrAppUnitFor(p.type, p.quantity)
                : p.unit,
          )),
        ),
        if (p.unitMode == OcrUnitMode.app)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InputDecorator(
              decoration: InputDecoration(labelText: loc.ocrConfiguredUnit),
              child: Text(p.unit),
            ),
          )
        else
          _dropdown<String>(
            label: loc.ocrConfiguredUnit,
            helper:
                p.unitMode.isNumberOnly ? null : loc.ocrConfiguredUnitHelper,
            value: units.contains(p.unit) ? p.unit : units.first,
            values: units,
            text: (u) => u,
            onChanged: (u) => _update(p.copyWith(unit: u)),
          ),
        if (!p.unitMode.isNumberOnly) ...[
          Text(loc.ocrAliasHelper,
              style: Theme.of(context).textTheme.bodySmall),
          Wrap(
            spacing: 8,
            children: [
              for (final e in p.unitAliases.entries)
                InputChip(
                  label: Text('${e.key} → ${e.value}'),
                  onDeleted: () => _update(p.copyWith(
                      unitAliases: {...p.unitAliases}..remove(e.key))),
                ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 18),
                label: Text(loc.ocrAliasAdd),
                onPressed: _addAlias,
              ),
            ],
          ),
        ],
        _title(loc.ocrSectionRecognition),
        _dropdown<OcrDisplayType>(
          label: loc.ocrDisplayType,
          value: p.displayType,
          values: OcrDisplayType.values,
          text: (t) => ocrDisplayLabel(loc, t),
          onChanged: (t) => _setMethod(
            p.copyWith(displayType: t),
            // Pontmátrixos kijelzőn nincsenek szegmensek.
            t == OcrDisplayType.dotMatrix ? OcrMethod.general : p.method,
          ),
        ),
        _dropdown<OcrMethod>(
          label: loc.ocrMethod,
          helper: loc.ocrMethodHelper,
          value: p.method,
          values: OcrMethod.values,
          text: (m) => ocrMethodLabel(loc, m),
          // A hétszegmenses felismerő betűt nem olvas: az egység külön
          // területről vagy a beállításból jön.
          onChanged: (m) => _setMethod(p, m),
        ),
        // Az egész appra szól, ezért mentés nélkül is azonnal érvényes.
        ValueListenableBuilder<bool>(
          valueListenable: OcrHint.enabled,
          builder: (context, enabled, _) => SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(loc.ocrHintSwitch),
            subtitle: Text(loc.ocrHintSwitchHelper),
            value: enabled,
            onChanged: OcrHint.setEnabled,
          ),
        ),
        _dropdown<OcrDecimalMode>(
          label: loc.ocrDecimalSeparator,
          value: p.decimalMode,
          values: OcrDecimalMode.values,
          text: (m) => ocrDecimalLabel(loc, m),
          onChanged: (m) => _update(p.copyWith(decimalMode: m)),
        ),
        _field(_decimals, loc.ocrDecimals,
            number: true, helper: loc.ocrDecimalsHelper),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: _field(_min, '${loc.ocrRangeMin} (${p.unit})',
                    number: true)),
            const SizedBox(width: 12),
            Expanded(
                child: _field(_max, '${loc.ocrRangeMax} (${p.unit})',
                    number: true)),
          ],
        ),
        _slider(
          loc.ocrMinConfidence,
          p.minConfidence,
          0,
          1,
          20,
          '${(p.minConfidence * 100).round()}%',
          (v) => _update(p.copyWith(minConfidence: v)),
        ),
        _slider(
          loc.ocrStableFrames,
          p.stableFrames.toDouble(),
          1,
          10,
          9,
          '${p.stableFrames}',
          (v) => _update(p.copyWith(stableFrames: v.round())),
        ),
        _slider(
          loc.ocrFrequency,
          p.recognitionsPerSecond,
          0.5,
          10,
          19,
          '${QuantityField.formatNumber(p.recognitionsPerSecond)}/s',
          (v) => _update(p.copyWith(recognitionsPerSecond: v)),
        ),
        Text(loc.ocrFrequencyHelper,
            style: Theme.of(context).textTheme.bodySmall),
        _title(loc.ocrSectionImage),
        _dropdown<int>(
          label: loc.ocrRotation,
          value: p.rotation,
          values: const [0, 1, 2, 3],
          text: (r) => '${r * 90}°',
          onChanged: (r) => _update(p.copyWith(rotation: r)),
        ),
        _slider(
          loc.ocrBrightness,
          p.brightness,
          -0.5,
          0.5,
          20,
          '${(p.brightness * 100).round()}%',
          (v) => _update(p.copyWith(brightness: v)),
        ),
        _slider(
          loc.ocrContrast,
          p.contrast,
          0.5,
          3,
          25,
          '${(p.contrast * 100).round()}%',
          (v) => _update(p.copyWith(contrast: v)),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(loc.ocrDenoise),
          value: p.denoise,
          onChanged: (v) => _update(p.copyWith(denoise: v)),
        ),
        _title(loc.ocrAcquisitionMode),
        _dropdown<OcrAcquisitionMode>(
          label: loc.ocrAcquisitionMode,
          helper: loc.ocrAcquisitionHelper,
          value: p.acquisitionMode,
          values: OcrAcquisitionMode.values,
          text: (m) => ocrAcquisitionLabel(loc, m),
          onChanged: (m) => _update(p.copyWith(acquisitionMode: m)),
        ),
        if (p.acquisitionMode != OcrAcquisitionMode.time) ...[
          _field(_change, loc.ocrChangeThreshold,
              number: true, helper: loc.ocrChangeHelper),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(p.unit)),
              const ButtonSegment(value: true, label: Text('%')),
            ],
            selected: {p.changeIsPercent},
            onSelectionChanged: (s) =>
                _update(p.copyWith(changeIsPercent: s.first)),
          ),
        ],
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: _saving ? null : _reset,
          icon: const Icon(Icons.settings_backup_restore),
          label: Text(loc.ocrReset),
        ),
        if (widget.generic) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _saving ? null : _saveAsNew,
            icon: const Icon(Icons.save_as_outlined),
            label: Text(loc.ocrSaveAsNew),
          ),
        ],
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(loc.saveButton),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final session = _session!;
    return Scaffold(
        appBar: AppBar(
          title: Text(
              widget.generic || widget.onOpenProfile != null
                  ? loc.ocrSettingsTitle
                  : loc.ocrProfileTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.save),
              tooltip: loc.saveButton,
              onPressed: _saving ? null : _save,
            ),
          ],
          bottom: TabBar(
            controller: _tabs,
            tabs: [
              Tab(text: loc.ocrTabSettings),
              Tab(text: loc.ocrTabCamera),
            ],
          ),
        ),
        body: SafeArea(
          // Húzással a kijelölt terület mozog, nem a lap.
          child: Column(children: [
            if (widget.onOpenProfile != null) _picker(loc),
            Expanded(child: TabBarView(
            controller: _tabs,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _settings(loc),
              OcrAimPanel(
                session: session,
                onRoiChanged: (v, u) =>
                    _update(_p.copyWith(valueRoi: v, unitRoi: u)),
                onTryOther: () => _update(_p.withOtherMethod()),
              ),
            ],
            )),
          ]),
        ),
    );
  }
}

/// Egy felismert írásmód hozzárendelése egy támogatott egységhez.
class _AliasDialog extends StatefulWidget {
  const _AliasDialog({required this.units});

  final List<String> units;

  @override
  State<_AliasDialog> createState() => _AliasDialogState();
}

class _AliasDialogState extends State<_AliasDialog> {
  final _text = TextEditingController();
  String? _unit;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(loc.ocrAliasAdd),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _text,
            autofocus: true,
            autocorrect: false,
            decoration: InputDecoration(labelText: loc.ocrAliasText),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _unit,
            isExpanded: true,
            decoration: InputDecoration(labelText: loc.ocrRoiUnit),
            items: [
              for (final u in widget.units)
                DropdownMenuItem(value: u, child: Text(u)),
            ],
            onChanged: (u) => setState(() => _unit = u),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(loc.cancelButton),
        ),
        FilledButton(
          onPressed: () {
            final text = _text.text.trim();
            final unit = _unit;
            if (text.isEmpty || unit == null) return;
            Navigator.of(context).pop((text, unit));
          },
          child: Text(loc.okButton),
        ),
      ],
    );
  }
}
