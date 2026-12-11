import 'package:flutter/material.dart';

import '../../core/widgets/empty_state.dart';
import '../../l10n/app_localizations.dart';

class ReportesScreen extends StatelessWidget {
  const ReportesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.navReportes)),
      body: EmptyState(
        icon: Icons.pie_chart_outline,
        title: t.reportesVacioTitulo,
        message: t.reportesVacioMensaje,
      ),
    );
  }
}
