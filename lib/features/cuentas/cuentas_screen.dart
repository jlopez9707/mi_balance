import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/dinero.dart';
import '../../core/widgets/icono_circular.dart';
import '../../data/repositories/cuentas_repository.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';
import 'cuentas_providers.dart';
import 'tipo_cuenta_ui.dart';

class CuentasScreen extends ConsumerWidget {
  const CuentasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final saldos = ref.watch(saldosProvider);
    final formato = ref.watch(monedaActivaProvider).value?.formato;

    return Scaffold(
      appBar: AppBar(title: Text(t.ajustesCuentas)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go(Rutas.cuentaNueva),
        icon: const Icon(Icons.add),
        label: Text(t.cuentasNueva),
      ),
      body: switch ((saldos, formato)) {
        (AsyncData(:final value), final FormatoMoneda f) =>
          _Lista(saldos: value, formato: f),
        (AsyncError(), _) => Center(child: Text(t.errorGuardar)),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Lista extends StatelessWidget {
  const _Lista({required this.saldos, required this.formato});

  final SaldosLibro saldos;
  final FormatoMoneda formato;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final activas = saldos.cuentas.where((c) => !c.cuenta.archivada).toList();
    final archivadas = saldos.cuentas.where((c) => c.cuenta.archivada).toList();

    return ListView(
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
                Text(
                  formatearMonto(saldos.total, formato),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        for (final c in activas) FilaCuenta(item: c, formato: formato),
        if (archivadas.isNotEmpty)
          ExpansionTile(
            title: Text(t.archivadas(archivadas.length)),
            children: [
              for (final c in archivadas) FilaCuenta(item: c, formato: formato),
            ],
          ),
      ],
    );
  }
}

/// Cuenta con icono, tipo y saldo. Al tocarla abre su edición.
class FilaCuenta extends StatelessWidget {
  const FilaCuenta({
    super.key,
    required this.item,
    required this.formato,
    this.desdeInicio = false,
  });

  final CuentaConSaldo item;
  final FormatoMoneda formato;

  /// Desde Inicio se abre en pantalla completa (sin cambiar a Ajustes).
  final bool desdeInicio;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final cuenta = item.cuenta;
    final detalles = [
      cuenta.tipo.etiqueta(t),
      if (cuenta.archivada) t.cuentaArchivadaEtiqueta,
      if (!cuenta.incluirEnTotal) t.cuentaFueraDelTotal,
    ];
    return ListTile(
      leading: IconoCircular(
        icono: cuenta.icono ?? cuenta.tipo.claveIcono,
        color: cuenta.color,
      ),
      title: Text(cuenta.nombre),
      subtitle: Text(detalles.join(' · ')),
      trailing: Text(
        formatearMonto(item.saldo, formato),
        style: theme.textTheme.titleMedium?.copyWith(
          color: item.saldo < 0 ? AppTheme.gasto : null,
        ),
      ),
      onTap: () => desdeInicio
          ? context.push(Rutas.cuentaDesdeInicio(cuenta.id))
          : context.go(Rutas.cuenta(cuenta.id)),
    );
  }
}
