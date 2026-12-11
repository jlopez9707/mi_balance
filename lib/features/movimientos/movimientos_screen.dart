import 'package:flutter/material.dart';

import '../../core/widgets/empty_state.dart';
import '../../l10n/app_localizations.dart';

class MovimientosScreen extends StatelessWidget {
  const MovimientosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.navMovimientos)),
      body: EmptyState(
        icon: Icons.receipt_long_outlined,
        title: t.movimientosVacioTitulo,
        message: t.movimientosVacioMensaje,
      ),
    );
  }
}
