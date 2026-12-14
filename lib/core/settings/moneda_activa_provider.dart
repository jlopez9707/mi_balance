import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import 'sesion_provider.dart';

/// Libro activo; se actualiza al cambiar su moneda principal.
final libroActivoProvider = StreamProvider<Libro?>((ref) {
  final libroId = ref.watch(sesionProvider.select((s) => s.libroActivoId));
  if (libroId == null) return Stream.value(null);
  return ref.watch(librosRepositoryProvider).observarLibro(libroId);
});

/// Moneda principal del libro activo (la de las cuentas nuevas); se
/// actualiza al editarla o al elegir otra como principal.
final monedaActivaProvider = StreamProvider<Moneda?>((ref) {
  final monedaId = ref.watch(
    libroActivoProvider.select((l) => l.value?.monedaPrincipalId),
  );
  if (monedaId == null) {
    // Mientras carga el libro, sigue cargando (no "sin moneda").
    if (ref.watch(libroActivoProvider).isLoading) return const Stream.empty();
    return Stream.value(null);
  }
  return ref.watch(librosRepositoryProvider).observarMoneda(monedaId);
});

/// Todas las monedas vigentes, en el orden en que se crearon.
final monedasProvider = StreamProvider<List<Moneda>>(
  (ref) => ref.watch(librosRepositoryProvider).observarMonedas(),
);

/// Monedas por id (vacío mientras cargan).
final monedasPorIdProvider = Provider<Map<String, Moneda>>(
  (ref) => {
    for (final m in ref.watch(monedasProvider).value ?? const <Moneda>[])
      m.id: m,
  },
);
