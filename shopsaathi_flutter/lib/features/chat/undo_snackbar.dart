import 'package:flutter/material.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/utils/formatters.dart';

void showUndoSaleSnackbar(
  BuildContext context, {
  required int totalPaise,
  required VoidCallback onUndo,
}) {
  final l10n = AppLocalizations.of(context)!;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 5),
        content: Text('${l10n.saleRecorded}: ${Formatters.inr(totalPaise)}'),
        action: SnackBarAction(
          label: l10n.undo,
          textColor: Colors.amberAccent,
          onPressed: onUndo,
        ),
      ),
    );
}
