import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/ocr_profile.dart';

/// Az új kamerás profil neve. Null, ha a felhasználó mégsem menti.
Future<String?> showOcrProfileNameDialog(
  BuildContext context, {
  String initial = '',
}) =>
    showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initial: initial),
    );

/// Rákérdez a profil törlésére.
Future<bool> confirmOcrProfileDelete(
    BuildContext context, OcrProfile p) async {
  final loc = AppLocalizations.of(context)!;
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(loc.ocrDeleteTitle),
      content: Text(loc.ocrDeleteBody(p.name)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(loc.cancelButton),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(loc.deleteButton),
        ),
      ],
    ),
  );
  return ok ?? false;
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});

  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _name = TextEditingController(text: widget.initial);
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() =>
          _error = AppLocalizations.of(context)!.requiredFieldError);
      return;
    }
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(loc.ocrSaveAsNew),
      content: TextField(
        controller: _name,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(
          labelText: loc.ocrProfileName,
          errorText: _error,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(loc.cancelButton),
        ),
        FilledButton(onPressed: _save, child: Text(loc.saveButton)),
      ],
    );
  }
}
