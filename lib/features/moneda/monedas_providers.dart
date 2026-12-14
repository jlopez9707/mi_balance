import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/moneda_activa_provider.dart';
import '../../data/local/app_database.dart';
import '../cuentas/cuentas_providers.dart';

/// Monedas que usa alguna cuenta (archivadas incluidas): la principal
/// primero y luego en el orden de las cuentas. Con más de una aparece el
/// selector de moneda en el resumen, los reportes y los filtros.
final monedasEnUsoProvider = Provider<List<Moneda>>((ref) {
  final porId = ref.watch(monedasPorIdProvider);
  final principal = ref.watch(monedaActivaProvider).value;
  final cuentas = ref.watch(saldosProvider).value?.cuentas ?? const [];
  final ids = <String>{
    if (principal != null &&
        cuentas.any((c) => c.cuenta.monedaId == principal.id))
      principal.id,
    for (final c in cuentas) c.cuenta.monedaId,
  };
  return [
    for (final id in ids)
      if (porId[id] != null) porId[id]!,
  ];
});

/// Moneda que se muestra cuando el usuario no eligió otra (o la elegida
/// dejó de usarse): la principal si está en uso, si no la primera en uso.
Moneda? resolverMoneda(
  List<Moneda> enUso, {
  required String? elegida,
  required Moneda? principal,
}) =>
    enUso.where((m) => m.id == elegida).firstOrNull ??
    enUso.where((m) => m.id == principal?.id).firstOrNull ??
    enUso.firstOrNull ??
    principal;

/// Moneda elegida en un selector (null = la predeterminada).
class MonedaElegidaNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void fijar(String monedaId) => state = monedaId;
}

/// Moneda del resumen del mes en Inicio.
final monedaResumenElegidaProvider =
    NotifierProvider<MonedaElegidaNotifier, String?>(MonedaElegidaNotifier.new);

/// Moneda de los reportes.
final monedaReportesElegidaProvider =
    NotifierProvider<MonedaElegidaNotifier, String?>(MonedaElegidaNotifier.new);

final monedaResumenProvider = Provider<Moneda?>(
  (ref) => resolverMoneda(
    ref.watch(monedasEnUsoProvider),
    elegida: ref.watch(monedaResumenElegidaProvider),
    principal: ref.watch(monedaActivaProvider).value,
  ),
);

final monedaReportesProvider = Provider<Moneda?>(
  (ref) => resolverMoneda(
    ref.watch(monedasEnUsoProvider),
    elegida: ref.watch(monedaReportesElegidaProvider),
    principal: ref.watch(monedaActivaProvider).value,
  ),
);
