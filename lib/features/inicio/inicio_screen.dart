import 'package:flutter/material.dart';

import '../../core/widgets/empty_state.dart';
import '../../l10n/app_localizations.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.appTitle)),
      body: EmptyState(
        icon: Icons.account_balance_wallet_outlined,
        title: t.inicioVacioTitulo,
        message: t.inicioVacioMensaje,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.proximamente)),
        ),
        icon: const Icon(Icons.add),
        label: Text(t.nuevoMovimiento),
      ),
    );
  }
}
