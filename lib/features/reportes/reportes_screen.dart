import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/dinero.dart';
import '../../core/widgets/colores.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/icono_circular.dart';
import '../../data/repositories/libros_repository.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../../domain/reportes.dart';
import '../../l10n/app_localizations.dart';
import '../moneda/monedas_providers.dart';
import '../movimientos/filtros_ui.dart';
import '../movimientos/movimientos_providers.dart';
import 'eje_grafico.dart';
import 'reportes_providers.dart';

/// Reportes (RF-08): torta por categoría y barras de ingresos vs. gastos por
/// mes, para un mes o un año. Tocar una categoría abre su historial.
class ReportesScreen extends ConsumerWidget {
  const ReportesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final hayMovimientos = ref.watch(hayMovimientosProvider).value;
    final formato = ref.watch(monedaReportesProvider)?.formato;

    final Widget cuerpo;
    if (hayMovimientos == null || formato == null) {
      cuerpo = const Center(child: CircularProgressIndicator());
    } else if (!hayMovimientos) {
      cuerpo = EmptyState(
        icon: Icons.pie_chart_outline,
        title: t.reportesVacioTitulo,
        message: t.reportesVacioMensaje,
      );
    } else {
      cuerpo = ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          const _CabeceraPeriodo(),
          _TarjetaCategorias(formato: formato),
          _TarjetaMeses(formato: formato),
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(t.navReportes)),
      body: cuerpo,
    );
  }
}

class _CabeceraPeriodo extends ConsumerWidget {
  const _CabeceraPeriodo();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final periodo = ref.watch(periodoReportesProvider);
    final notifier = ref.read(periodoReportesProvider.notifier);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        children: [
          _FilaTipoYMoneda(
            tipoPeriodo: SegmentedButton<TipoPeriodo>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: TipoPeriodo.mes,
                  label: Text(t.reportesMes),
                ),
                ButtonSegment(
                  value: TipoPeriodo.anio,
                  label: Text(t.reportesAnio),
                ),
              ],
              selected: {periodo.tipo},
              onSelectionChanged: (s) {
                if (s.first != periodo.tipo) notifier.alternarMesAnio();
              },
            ),
          ),
          SelectorPeriodo(
            key: const Key('selector_periodo_reportes'),
            periodo: periodo,
            onCambio: notifier.fijar,
            estilo: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}

/// Mes/Año en la mitad izquierda y, con varias monedas, sus chips en la
/// otra mitad; si no caben, debajo (decisión del autor).
class _FilaTipoYMoneda extends ConsumerWidget {
  const _FilaTipoYMoneda({required this.tipoPeriodo});

  final Widget tipoPeriodo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enUso = ref.watch(monedasEnUsoProvider);
    if (enUso.length < 2) return tipoPeriodo;
    final seleccionada = ref.watch(monedaReportesProvider);
    final elegir = ref.read(monedaReportesElegidaProvider.notifier).fijar;
    const espacio = 8.0;
    return LayoutBuilder(
      builder: (context, restricciones) {
        final ancho = restricciones.maxWidth;
        // Wrap: los chips quedan al lado si caben; si no, pasan abajo.
        return Wrap(
          key: const Key('selector_moneda_reportes'),
          spacing: espacio,
          runSpacing: espacio,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(width: (ancho - espacio) / 2, child: tipoPeriodo),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: ancho),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final (i, m) in enUso.indexed)
                      Padding(
                        padding: EdgeInsets.only(left: i == 0 ? 0 : espacio),
                        child: ChoiceChip(
                          key: Key('moneda_${m.codigo}'),
                          label: Text(m.codigo),
                          tooltip: m.nombre,
                          selected: m.id == seleccionada?.id,
                          showCheckmark: false,
                          onSelected: (_) => elegir(m.id),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Tarjeta extends StatelessWidget {
  const _Tarjeta({required this.titulo, required this.children});

  final String titulo;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(titulo, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              ...children,
            ],
          ),
        ),
      );
}

class _SinDatos extends StatelessWidget {
  const _SinDatos(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(
          texto,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
}

/// Torta por categoría principal con su leyenda (montos y porcentajes).
class _TarjetaCategorias extends ConsumerWidget {
  const _TarjetaCategorias({required this.formato});

  final FormatoMoneda formato;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tipo = ref.watch(tipoReporteProvider);
    final periodo = ref.watch(periodoReportesProvider);
    final totales = ref.watch(porCategoriaProvider).value;
    final catalogo = ref.watch(catalogoProvider);
    final locale = Localizations.localeOf(context).toString();

    final children = <Widget>[
      SegmentedButton<TipoMovimiento>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(
            value: TipoMovimiento.gasto,
            label: Text(t.filtroGastos),
          ),
          ButtonSegment(
            value: TipoMovimiento.ingreso,
            label: Text(t.filtroIngresos),
          ),
        ],
        selected: {tipo},
        onSelectionChanged: (s) =>
            ref.read(tipoReporteProvider.notifier).fijar(s.first),
      ),
    ];

    if (totales == null || catalogo == null) {
      children.add(
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    } else if (totales.isEmpty) {
      children.add(
        _SinDatos(
          tipo == TipoMovimiento.gasto
              ? t.reportesSinGastos
              : t.reportesSinIngresos,
        ),
      );
    } else {
      final total = totales.fold(0, (suma, c) => suma + c.total);
      Color colorDe(int i, String id) => Color(
            catalogo.categorias[id]?.color ??
                paletaColores[i % paletaColores.length],
          );
      final formatoPorcentaje = NumberFormat('0.0', locale);

      children.addAll([
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 64,
                  pieTouchData: PieTouchData(enabled: false),
                  sections: [
                    for (final (i, c) in totales.indexed)
                      PieChartSectionData(
                        // Solo para dibujar: los montos siguen siendo enteros.
                        value: c.total.toDouble(),
                        color: colorDe(i, c.categoriaId),
                        radius: 30,
                        showTitle: false,
                      ),
                  ],
                ),
              ),
              SizedBox(
                width: 112,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(t.reportesTotal, style: theme.textTheme.labelMedium),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        formatearMonto(total, formato),
                        key: const Key('total_categorias'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          t.reportesAyudaCategoria,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        for (final (i, c) in totales.indexed)
          _FilaCategoria(
            nombre: catalogo.categorias[c.categoriaId]?.nombre ?? '—',
            icono: catalogo.categorias[c.categoriaId]?.icono,
            color: colorDe(i, c.categoriaId),
            monto: formatearMonto(c.total, formato),
            porcentaje: t.reportesPorcentaje(
              formatoPorcentaje
                  .format(porcentajeEnDecimas(c.total, total) / 10),
            ),
            fraccion: c.total / totales.first.total,
            onTap: () => verHistorial(
              context,
              ref,
              FiltroMovimientos(
                periodo: periodo,
                tipos: {tipo},
                categoriaId: c.categoriaId,
                monedaId: ref.read(monedasEnUsoProvider).length > 1
                    ? ref.read(monedaReportesProvider)?.id
                    : null,
              ),
            ),
          ),
      ]);
    }
    return _Tarjeta(titulo: t.reportesPorCategoria, children: children);
  }
}

class _FilaCategoria extends StatelessWidget {
  const _FilaCategoria({
    required this.nombre,
    required this.icono,
    required this.color,
    required this.monto,
    required this.porcentaje,
    required this.fraccion,
    required this.onTap,
  });

  final String nombre;
  final String? icono;
  final Color color;
  final String monto;
  final String porcentaje;

  /// Largo de la barra relativo a la categoría mayor (0–1).
  final double fraccion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            IconoCircular(
              icono: icono,
              color: color.toARGB32(),
              radio: 18,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          nombre,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(monto, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: fraccion,
                            minHeight: 6,
                            color: color,
                            backgroundColor: color.withValues(alpha: 0.15),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(porcentaje, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Barras de ingresos y gastos por mes (6 meses, o los 12 del año).
class _TarjetaMeses extends ConsumerWidget {
  const _TarjetaMeses({required this.formato});

  final FormatoMoneda formato;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final meses = ref.watch(porMesProvider).value;
    final locale = Localizations.localeOf(context).toString();

    final children = <Widget>[
      Wrap(
        spacing: 16,
        children: [
          _Leyenda(color: AppTheme.ingreso, texto: t.filtroIngresos),
          _Leyenda(color: AppTheme.gasto, texto: t.filtroGastos),
        ],
      ),
    ];

    if (meses == null) {
      children.add(
        const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    } else if (meses.every((m) => m.ingresos == 0 && m.gastos == 0)) {
      children.add(_SinDatos(t.reportesSinDatosMeses));
    } else {
      final maximo =
          meses.fold(0, (m, x) => math.max(m, math.max(x.ingresos, x.gastos)));
      final muchos = meses.length > 6;
      // El eje trabaja en unidades de la moneda (no en la mínima) con un paso
      // redondo; el tope es el primer múltiplo del paso sobre el máximo.
      final unidad = math.pow(10, formato.decimales).toDouble();
      final paso = pasoEje(maximo / unidad) * unidad;
      final tope = (maximo / paso).ceil() * paso;
      final etiquetas = [
        for (var v = 0.0; v <= tope + paso / 2; v += paso)
          etiquetaEje(v / unidad, locale),
      ];
      final estiloEje = theme.textTheme.labelSmall;
      final anchoEje = etiquetas
              .map(
                (e) => (TextPainter(
                  text: TextSpan(text: e, style: estiloEje),
                  textDirection: Directionality.of(context),
                  textScaler: MediaQuery.textScalerOf(context),
                )..layout())
                    .width,
              )
              .fold(0.0, math.max) +
          12;
      final etiquetaMes =
          muchos ? DateFormat('MMMMM', locale) : DateFormat.MMM(locale);

      BarChartRodData barra(int monto, Color color) => BarChartRodData(
            // Solo para dibujar: los montos siguen siendo enteros.
            toY: monto.toDouble(),
            color: color,
            width: muchos ? 7 : 12,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
          );

      children.addAll([
        const SizedBox(height: 16),
        SizedBox(
          height: 220,
          child: BarChart(
            key: const Key('grafico_meses'),
            BarChartData(
              maxY: tope,
              minY: 0,
              alignment: BarChartAlignment.spaceAround,
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                drawVerticalLine: false,
                horizontalInterval: paso,
                getDrawingHorizontalLine: (_) => FlLine(
                  color: theme.colorScheme.outlineVariant,
                  strokeWidth: 1,
                ),
              ),
              barTouchData: BarTouchData(
                touchTooltipData: BarTouchTooltipData(
                  getTooltipColor: (_) => theme.colorScheme.inverseSurface,
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                  getTooltipItem: (grupo, i, rod, j) => BarTooltipItem(
                    formatearMonto(
                      j == 0 ? meses[i].ingresos : meses[i].gastos,
                      formato,
                    ),
                    TextStyle(color: theme.colorScheme.onInverseSurface),
                  ),
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: paso,
                    reservedSize: anchoEje,
                    getTitlesWidget: (valor, meta) => SideTitleWidget(
                      meta: meta,
                      child: Text(
                        etiquetaEje(valor / unidad, locale),
                        style: estiloEje,
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    getTitlesWidget: (valor, meta) => SideTitleWidget(
                      meta: meta,
                      child: Text(
                        etiquetaMes.format(meses[valor.toInt()].mes.desde),
                        style: theme.textTheme.labelSmall,
                      ),
                    ),
                  ),
                ),
              ),
              barGroups: [
                for (final (i, m) in meses.indexed)
                  BarChartGroupData(
                    x: i,
                    barsSpace: 3,
                    barRods: [
                      barra(m.ingresos, AppTheme.ingreso),
                      barra(m.gastos, AppTheme.gasto),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ]);
    }
    return _Tarjeta(titulo: t.reportesIngresosVsGastos, children: children);
  }
}

class _Leyenda extends StatelessWidget {
  const _Leyenda({required this.color, required this.texto});

  final Color color;
  final String texto;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 6),
          Text(texto, style: Theme.of(context).textTheme.bodySmall),
        ],
      );
}
