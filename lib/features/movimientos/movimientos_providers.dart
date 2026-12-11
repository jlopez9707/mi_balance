import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/libro_activo.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../domain/enums.dart';
import '../categorias/categorias_providers.dart';
import '../cuentas/cuentas_providers.dart';

/// Cuántos movimientos se cargan por página en el historial.
const movimientosPorPagina = 30;

/// Cuántos movimientos del historial están cargados. Crece de a
/// [movimientosPorPagina] al llegar al final de la lista.
final limiteMovimientosProvider =
    NotifierProvider<LimiteMovimientosNotifier, int>(
  LimiteMovimientosNotifier.new,
);

class LimiteMovimientosNotifier extends Notifier<int> {
  @override
  int build() => movimientosPorPagina;

  void cargarMas() => state += movimientosPorPagina;
}

class PaginaMovimientos {
  const PaginaMovimientos(this.movimientos, {required this.hayMas});

  final List<Movimiento> movimientos;
  final bool hayMas;
}

/// Movimientos más recientes del libro activo, hasta el límite cargado.
/// Pide uno de más para saber si quedan otros por cargar.
final movimientosProvider = StreamProvider<PaginaMovimientos>((ref) {
  final limite = ref.watch(limiteMovimientosProvider);
  return ref
      .watch(movimientosRepositoryProvider)
      .observarRecientes(ref.watch(libroActivoIdProvider), limite: limite + 1)
      .map(
        (movs) => PaginaMovimientos(
          movs.take(limite).toList(),
          hayMas: movs.length > limite,
        ),
      );
});

/// ¿El libro activo tiene movimientos? (para los avisos de primer uso)
final hayMovimientosProvider = StreamProvider<bool>(
  (ref) => ref
      .watch(movimientosRepositoryProvider)
      .observarHayMovimientos(ref.watch(libroActivoIdProvider)),
);

/// Cuentas y categorías por id, para mostrar movimientos.
class Catalogo {
  const Catalogo({required this.cuentas, required this.categorias});

  final Map<String, Cuenta> cuentas;
  final Map<String, Categoria> categorias;
}

final catalogoProvider = Provider<Catalogo?>((ref) {
  final gastos = ref.watch(categoriasProvider(TipoCategoria.gasto)).value;
  final ingresos = ref.watch(categoriasProvider(TipoCategoria.ingreso)).value;
  final saldos = ref.watch(saldosProvider).value;
  if (gastos == null || ingresos == null || saldos == null) return null;
  return Catalogo(
    cuentas: {for (final c in saldos.cuentas) c.cuenta.id: c.cuenta},
    categorias: _porId([...gastos, ...ingresos]),
  );
});

Map<String, Categoria> _porId(List<Categoria> categorias) =>
    {for (final c in categorias) c.id: c};
