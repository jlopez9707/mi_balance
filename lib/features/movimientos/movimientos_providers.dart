import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/libro_activo.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../../domain/saldos.dart';
import '../categorias/categorias_providers.dart';
import '../cuentas/cuentas_providers.dart';
import '../moneda/monedas_providers.dart';

/// Cuántos movimientos se cargan por página en el historial.
const movimientosPorPagina = 30;

/// Filtros y búsqueda del historial (RF-07).
final filtroMovimientosProvider =
    NotifierProvider<FiltroMovimientosNotifier, FiltroMovimientos>(
  FiltroMovimientosNotifier.new,
);

/// Empieza sin filtros; vuelve a eso al limpiar y al salir de la pestaña.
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

/// Ingresos, gastos y ganancia neta del mes elegido en Inicio, en la
/// moneda elegida (monedas distintas no se suman).
final resumenMesProvider = StreamProvider<ResumenPeriodo>((ref) {
  final mes = ref.watch(mesResumenProvider);
  return ref.watch(movimientosRepositoryProvider).observarResumen(
        ref.watch(libroActivoIdProvider),
        desde: mes.desde,
        hasta: mes.hasta,
        monedaId: ref.watch(monedaResumenProvider.select((m) => m?.id)),
      );
});

/// ¿El libro activo tiene movimientos? (para los avisos de primer uso)
final hayMovimientosProvider = StreamProvider<bool>(
  (ref) => ref
      .watch(movimientosRepositoryProvider)
      .observarHayMovimientos(ref.watch(libroActivoIdProvider)),
);

/// Cuentas, categorías y monedas por id, para mostrar movimientos.
class Catalogo {
  Catalogo({
    required this.cuentas,
    required this.categorias,
    required this.monedas,
  }) : variasMonedas = {for (final c in cuentas.values) c.monedaId}.length > 1;

  final Map<String, Cuenta> cuentas;
  final Map<String, Categoria> categorias;
  final Map<String, Moneda> monedas;

  /// ¿Las cuentas usan más de una moneda? (entonces se muestra el código)
  final bool variasMonedas;

  /// Moneda de la cuenta (un movimiento se muestra en la de su cuenta).
  Moneda? monedaDe(String cuentaId) => monedas[cuentas[cuentaId]?.monedaId];
}

final catalogoProvider = Provider<Catalogo?>((ref) {
  final gastos = ref.watch(categoriasProvider(TipoCategoria.gasto)).value;
  final ingresos = ref.watch(categoriasProvider(TipoCategoria.ingreso)).value;
  final saldos = ref.watch(saldosProvider).value;
  final monedas = ref.watch(monedasPorIdProvider);
  if (gastos == null || ingresos == null || saldos == null || monedas.isEmpty) {
    return null;
  }
  return Catalogo(
    cuentas: {for (final c in saldos.cuentas) c.cuenta.id: c.cuenta},
    categorias: _porId([...gastos, ...ingresos]),
    monedas: monedas,
  );
});

Map<String, Categoria> _porId(List<Categoria> categorias) =>
    {for (final c in categorias) c.id: c};
