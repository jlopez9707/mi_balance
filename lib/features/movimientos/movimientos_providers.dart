import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/libro_activo.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../../domain/saldos.dart';
import '../categorias/categorias_providers.dart';
import '../cuentas/cuentas_providers.dart';

/// Cuántos movimientos se cargan por página en el historial.
const movimientosPorPagina = 30;

/// Filtros y búsqueda del historial (RF-07).
final filtroMovimientosProvider =
    NotifierProvider<FiltroMovimientosNotifier, FiltroMovimientos>(
  FiltroMovimientosNotifier.new,
);

class FiltroMovimientosNotifier extends Notifier<FiltroMovimientos> {
  @override
  FiltroMovimientos build() => FiltroMovimientos.vacio;

  void fijar(FiltroMovimientos filtro) => state = filtro;

  void buscar(String texto) => state = state.copyWith(texto: texto);

  void limpiar() => state = FiltroMovimientos.vacio;
}

/// Cuántos movimientos del historial están cargados. Crece de a
/// [movimientosPorPagina] al llegar al final de la lista y vuelve a una
/// página al cambiar el filtro.
final limiteMovimientosProvider =
    NotifierProvider<LimiteMovimientosNotifier, int>(
  LimiteMovimientosNotifier.new,
);

class LimiteMovimientosNotifier extends Notifier<int> {
  @override
  int build() {
    ref.watch(filtroMovimientosProvider);
    return movimientosPorPagina;
  }

  void cargarMas() => state += movimientosPorPagina;
}

class PaginaMovimientos {
  const PaginaMovimientos(this.movimientos, {required this.hayMas});

  final List<Movimiento> movimientos;
  final bool hayMas;
}

/// Movimientos del libro activo que cumplen el filtro, hasta el límite
/// cargado. Pide uno de más para saber si quedan otros por cargar.
final movimientosProvider = StreamProvider<PaginaMovimientos>((ref) {
  final limite = ref.watch(limiteMovimientosProvider);
  return ref
      .watch(movimientosRepositoryProvider)
      .observarFiltrados(
        ref.watch(libroActivoIdProvider),
        ref.watch(filtroMovimientosProvider),
        limite: limite + 1,
      )
      .map(
        (movs) => PaginaMovimientos(
          movs.take(limite).toList(),
          hayMas: movs.length > limite,
        ),
      );
});

/// Cantidad y totales de lo filtrado (solo se usa con un filtro activo).
final totalesFiltroProvider = StreamProvider<TotalesFiltro>(
  (ref) => ref.watch(movimientosRepositoryProvider).observarTotales(
        ref.watch(libroActivoIdProvider),
        ref.watch(filtroMovimientosProvider),
      ),
);

/// Mes que muestra el resumen de Inicio (RF-06); empieza en el actual.
final mesResumenProvider = NotifierProvider<MesResumenNotifier, Periodo>(
  MesResumenNotifier.new,
);

class MesResumenNotifier extends Notifier<Periodo> {
  @override
  Periodo build() {
    final ahora = ref.watch(relojProvider)();
    return Periodo.mes(DateTime.fromMillisecondsSinceEpoch(ahora));
  }

  void fijar(Periodo mes) => state = mes;
}

/// Ingresos, gastos y ganancia neta del mes elegido en Inicio.
final resumenMesProvider = StreamProvider<ResumenPeriodo>((ref) {
  final mes = ref.watch(mesResumenProvider);
  return ref.watch(movimientosRepositoryProvider).observarResumen(
        ref.watch(libroActivoIdProvider),
        desde: mes.desde,
        hasta: mes.hasta,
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
