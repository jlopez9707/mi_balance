import 'enums.dart';
import 'filtro_movimientos.dart';

/// Total de una categoría principal en un período (sus subcategorías y las
/// partes de movimientos divididos incluidas).
class TotalCategoria {
  const TotalCategoria({required this.categoriaId, required this.total});

  final String categoriaId;
  final int total;
}

/// Un ingreso o gasto con su fecha, para agrupar por mes.
class MontoFechado {
  const MontoFechado({
    required this.fecha,
    required this.tipo,
    required this.monto,
  });

  final DateTime fecha;
  final TipoMovimiento tipo;
  final int monto;
}

class TotalesMes {
  const TotalesMes({
    required this.mes,
    required this.ingresos,
    required this.gastos,
  });

  final Periodo mes;
  final int ingresos;
  final int gastos;

  int get neto => ingresos - gastos;
}

/// Meses del gráfico de barras: los 6 que terminan en el mes elegido, o los
/// 12 del año elegido. Un rango libre usa los meses que toca (máx. 12).
List<Periodo> mesesDelGrafico(Periodo p) {
  switch (p.tipo) {
    case TipoPeriodo.mes:
      return [
        for (var i = 5; i >= 0; i--)
          Periodo.mes(DateTime(p.desde.year, p.desde.month - i)),
      ];
    case TipoPeriodo.anio:
      return [
        for (var m = 1; m <= 12; m++) Periodo.mes(DateTime(p.desde.year, m)),
      ];
    case TipoPeriodo.rango:
      final meses = <Periodo>[];
      var mes = Periodo.mes(p.desde);
      while (mes.desde.isBefore(p.hasta) && meses.length < 12) {
        meses.add(mes);
        mes = mes.siguiente();
      }
      return meses;
  }
}

/// Ingresos y gastos de cada mes de [meses] (transferencias y ajustes no
/// cuentan). Los montos fuera de esos meses se ignoran.
List<TotalesMes> agruparPorMes(
  Iterable<MontoFechado> montos,
  List<Periodo> meses,
) {
  final ingresos = List.filled(meses.length, 0);
  final gastos = List.filled(meses.length, 0);
  for (final m in montos) {
    final i = meses.indexWhere(
      (mes) => !m.fecha.isBefore(mes.desde) && m.fecha.isBefore(mes.hasta),
    );
    if (i < 0) continue;
    switch (m.tipo) {
      case TipoMovimiento.ingreso:
        ingresos[i] += m.monto;
      case TipoMovimiento.gasto:
        gastos[i] += m.monto;
      case TipoMovimiento.transferencia || TipoMovimiento.ajuste:
        break;
    }
  }
  return [
    for (var i = 0; i < meses.length; i++)
      TotalesMes(mes: meses[i], ingresos: ingresos[i], gastos: gastos[i]),
  ];
}

/// Porcentaje en décimas (125 = 12,5 %), redondeado y calculado con enteros.
int porcentajeEnDecimas(int parte, int total) {
  if (total == 0) return 0;
  return (parte * 2000 + total) ~/ (total * 2);
}
