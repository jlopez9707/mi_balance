import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/dinero.dart';
import '../../data/providers.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../cuentas/cuentas_providers.dart';
import '../cuentas/cuentas_screen.dart';
import '../moneda/monedas_providers.dart';
import '../moneda/widgets_moneda.dart';
import '../movimientos/filtros_ui.dart';
import '../movimientos/movimientos_providers.dart';
import '../respaldo/respaldo_acciones.dart';
import '../respaldo/respaldo_providers.dart';

/// "¿Dónde está mi dinero?": saldo total, resumen del mes (RF-06) y desglose
/// por cuenta. Tocar el resumen o una cuenta abre el historial filtrado.
class InicioScreen extends ConsumerWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final saldos = ref.watch(saldosProvider).value;
    final hayMovimientos = ref.watch(hayMovimientosProvider).value;
    final principal = ref.watch(monedaActivaProvider).value;
    final monedas = ref.watch(monedasPorIdProvider);

    return Scaffold(
      appBar: AppBar(title: Text(t.appTitle)),
      body: saldos == null || principal == null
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
                        SaldosPorMoneda(
                          totales:
                              saldos.totalesPorMoneda(primero: principal.id),
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ],
                    ),
                  ),
                ),
                if (hayMovimientos == true) const _RecordatorioRespaldo(),
                const _ResumenMes(),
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
                  FilaCuenta(
                    item: c,
                    moneda: monedas[c.cuenta.monedaId] ?? principal,
                    onTap: () => verHistorial(
                      context,
                      ref,
                      FiltroMovimientos(cuentaId: c.cuenta.id),
                    ),
                  ),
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

/// Ingresos, gastos y ganancia neta del mes, con flechas para cambiar de mes.
class _ResumenMes extends ConsumerWidget {
  const _ResumenMes();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final mes = ref.watch(mesResumenProvider);
    final resumen = ref.watch(resumenMesProvider).value;
    final moneda = ref.watch(monedaResumenProvider);
    if (moneda == null) return const SizedBox.shrink();
    final formato = moneda.formato;
    final variasMonedas = ref.watch(monedasEnUsoProvider).length > 1;

    void ver({Set<TipoMovimiento> tipos = const {}}) => verHistorial(
          context,
          ref,
          FiltroMovimientos(
            periodo: mes,
            tipos: tipos,
            monedaId: variasMonedas ? moneda.id : null,
          ),
        );

    final ganancia = resumen?.gananciaNeta ?? 0;
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
        child: Column(
          children: [
            SelectorPeriodo(
              key: const Key('selector_mes_inicio'),
              periodo: mes,
              onCambio: ref.read(mesResumenProvider.notifier).fijar,
              onTapEtiqueta: ver,
            ),
            SelectorMoneda(
              key: const Key('selector_moneda_inicio'),
              seleccionada: moneda,
              onCambio: ref.read(monedaResumenElegidaProvider.notifier).fijar,
            ),
            Row(
              children: [
                _Cifra(
                  key: const Key('resumen_ingresos'),
                  etiqueta: t.resumenIngresos,
                  monto: resumen?.ingresos,
                  formato: formato,
                  color: AppTheme.ingreso,
                  onTap: () => ver(tipos: const {TipoMovimiento.ingreso}),
                ),
                _Cifra(
                  key: const Key('resumen_gastos'),
                  etiqueta: t.resumenGastos,
                  monto: resumen?.gastos,
                  formato: formato,
                  color: AppTheme.gasto,
                  onTap: () => ver(tipos: const {TipoMovimiento.gasto}),
                ),
                _Cifra(
                  key: const Key('resumen_ganancia'),
                  etiqueta: t.resumenGanancia,
                  monto: resumen?.gananciaNeta,
                  formato: formato,
                  color: ganancia < 0 ? AppTheme.gasto : null,
                  onTap: ver,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Cifra extends StatelessWidget {
  const _Cifra({
    super.key,
    required this.etiqueta,
    required this.monto,
    required this.formato,
    required this.onTap,
    this.color,
  });

  final String etiqueta;
  final int? monto;
  final FormatoMoneda formato;
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                etiqueta,
                style: theme.textTheme.labelMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  monto == null ? '—' : formatearMonto(monto!, formato),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Con el modo "Teléfono + respaldo", recuerda respaldar cada semana.
class _RecordatorioRespaldo extends ConsumerWidget {
  const _RecordatorioRespaldo();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final estado = ref.watch(estadoRespaldoProvider).value;
    final ahora =
        DateTime.fromMillisecondsSinceEpoch(ref.watch(relojProvider)());
    if (estado == null || !estado.debeRecordar(ahora)) {
      return const SizedBox.shrink();
    }
    final dias = estado.diasDesdeUltimo(ahora);
    return Card(
      key: const Key('recordatorio_respaldo'),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      color: theme.colorScheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.backup_outlined,
                  color: theme.colorScheme.onTertiaryContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.recordatorioRespaldoTitulo,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.onTertiaryContainer,
                        ),
                      ),
                      Text(
                        dias == null
                            ? t.recordatorioRespaldoNunca
                            : t.recordatorioRespaldoDias(dias),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onTertiaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => AccionesRespaldo(context, ref).posponer(),
                  child: Text(t.recordatorioMasTarde),
                ),
                TextButton(
                  onPressed: () => context.go(Rutas.respaldo),
                  child: Text(t.recordatorioRespaldar),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
