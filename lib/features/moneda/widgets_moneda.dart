import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/moneda_activa_provider.dart';
import '../../core/utils/dinero.dart';
import '../../data/local/app_database.dart';
import '../../data/repositories/libros_repository.dart';
import 'monedas_providers.dart';

/// Chips para elegir la moneda de un resumen o reporte. Solo aparece si las
/// cuentas usan más de una moneda.
class SelectorMoneda extends ConsumerWidget {
  const SelectorMoneda({
    super.key,
    required this.seleccionada,
    required this.onCambio,
    this.padding = const EdgeInsets.symmetric(horizontal: 12),
  });

  final Moneda? seleccionada;
  final ValueChanged<String> onCambio;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enUso = ref.watch(monedasEnUsoProvider);
    if (enUso.length < 2) return const SizedBox.shrink();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(
        children: [
          for (final m in enUso)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                key: Key('moneda_${m.codigo}'),
                label: Text(m.codigo),
                tooltip: m.nombre,
                selected: m.id == seleccionada?.id,
                showCheckmark: false,
                onSelected: (_) => onCambio(m.id),
              ),
            ),
        ],
      ),
    );
  }
}

/// Saldo total por moneda. La primera (la principal) se destaca en grande;
/// las demás van debajo, más pequeñas. Con una sola moneda, una cifra sin
/// código (como siempre).
class SaldosPorMoneda extends ConsumerWidget {
  const SaldosPorMoneda({
    super.key,
    required this.totales,
    required this.color,
  });

  /// Id de moneda → saldo; la primera es la que se destaca.
  final Map<String, int> totales;
  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final monedas = ref.watch(monedasPorIdProvider);
    final principal = ref.watch(monedaActivaProvider).value;

    // Sin cuentas en el total: 0 en la moneda principal.
    final lineas = [
      for (final MapEntry(key: id, value: saldo) in totales.entries)
        if (monedas[id] case final moneda?) (moneda, saldo),
    ];
    if (lineas.isEmpty && principal != null) lineas.add((principal, 0));
    if (lineas.isEmpty) return const Text('—');

    final (destacada, saldoDestacado) = lineas.first;
    final varias = lineas.length > 1;
    final grande = theme.textTheme.headlineMedium
        ?.copyWith(color: color, fontWeight: FontWeight.w600);
    final codigo = theme.textTheme.labelLarge?.copyWith(color: color);

    final cifraPrincipal = FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text(
        formatearMonto(saldoDestacado, destacada.formato),
        key: const Key('saldo_total'),
        style: grande,
      ),
    );
    if (!varias) return cifraPrincipal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          key: Key('saldo_total_${destacada.codigo}'),
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(child: cifraPrincipal),
            const SizedBox(width: 8),
            Text(destacada.codigo, style: codigo),
          ],
        ),
        Divider(height: 20, color: color.withValues(alpha: 0.25)),
        for (final (moneda, saldo) in lineas.skip(1))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              key: Key('saldo_total_${moneda.codigo}'),
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      formatearMonto(saldo, moneda.formato),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(moneda.codigo, style: codigo),
              ],
            ),
          ),
      ],
    );
  }
}
