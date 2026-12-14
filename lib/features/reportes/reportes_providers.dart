import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/libro_activo.dart';
import '../../data/providers.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../../domain/reportes.dart';
import '../moneda/monedas_providers.dart';

/// Período de los reportes: un mes o un año (empieza en el mes actual).
final periodoReportesProvider =
    NotifierProvider<PeriodoReportesNotifier, Periodo>(
  PeriodoReportesNotifier.new,
);

class PeriodoReportesNotifier extends Notifier<Periodo> {
  DateTime get _hoy =>
      DateTime.fromMillisecondsSinceEpoch(ref.read(relojProvider)());

  @override
  Periodo build() => Periodo.mes(
        DateTime.fromMillisecondsSinceEpoch(ref.watch(relojProvider)()),
      );

  void fijar(Periodo periodo) => state = periodo;

  /// Mes ↔ año: del mes se pasa a su año; del año, al mes actual si es este
  /// año o a diciembre si es otro.
  void alternarMesAnio() {
    if (state.tipo == TipoPeriodo.mes) {
      state = Periodo.anio(state.desde.year);
      return;
    }
    final hoy = _hoy;
    final anio = state.desde.year;
    state = Periodo.mes(anio == hoy.year ? hoy : DateTime(anio, 12));
  }
}

/// Gastos o ingresos en el gráfico por categoría.
final tipoReporteProvider =
    NotifierProvider<TipoReporteNotifier, TipoMovimiento>(
  TipoReporteNotifier.new,
);

class TipoReporteNotifier extends Notifier<TipoMovimiento> {
  @override
  TipoMovimiento build() => TipoMovimiento.gasto;

  void fijar(TipoMovimiento tipo) => state = tipo;
}

final porCategoriaProvider = StreamProvider<List<TotalCategoria>>(
  (ref) => ref.watch(movimientosRepositoryProvider).observarPorCategoria(
        ref.watch(libroActivoIdProvider),
        tipo: ref.watch(tipoReporteProvider),
        periodo: ref.watch(periodoReportesProvider),
        monedaId: ref.watch(monedaReportesProvider.select((m) => m?.id)),
      ),
);

final porMesProvider = StreamProvider<List<TotalesMes>>(
  (ref) => ref.watch(movimientosRepositoryProvider).observarPorMes(
        ref.watch(libroActivoIdProvider),
        mesesDelGrafico(ref.watch(periodoReportesProvider)),
        monedaId: ref.watch(monedaReportesProvider.select((m) => m?.id)),
      ),
);
