import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/utils/dinero.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';
import '../cuentas/cuentas_providers.dart';
import '../cuentas/cuentas_screen.dart';
import '../movimientos/movimientos_providers.dart';

/// "¿Dónde está mi dinero?": saldo total y desglose por cuenta.
/// (Resumen del mes: Etapa 5.)
class InicioScreen extends ConsumerWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final saldos = ref.watch(saldosProvider).value;
    final hayMovimientos = ref.watch(hayMovimientosProvider).value;
    final formato = ref.watch(monedaActivaProvider).value?.formato;

    return Scaffold(
      appBar: AppBar(title: Text(t.appTitle)),
      body: saldos == null || formato == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 96),
              children: [
                Card(
                  margin: const EdgeInsets.all(16),
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.cuentasTotal,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            formatearMonto(saldos.total, formato),
                            key: const Key('saldo_total'),
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: theme.colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          t.ajustesCuentas,
                          style: theme.textTheme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(Rutas.cuentas),
                        child: Text(t.inicioAdministrar),
                      ),
                    ],
                  ),
                ),
                for (final c
                    in saldos.cuentas.where((c) => !c.cuenta.archivada))
                  FilaCuenta(item: c, formato: formato, desdeInicio: true),
                // Aviso de primer uso (RF-26) hasta registrar algo.
                if (hayMovimientos == false)
                  Card(
                    margin: const EdgeInsets.all(16),
                    child: ListTile(
                      leading: Icon(
                        Icons.lightbulb_outline,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(t.inicioVacioTitulo),
                      subtitle: Text(t.inicioVacioMensaje),
                    ),
                  ),
              ],
            ),
    );
  }
}
