import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/dinero.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../data/repositories/libros_repository.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../../l10n/app_localizations.dart';
import '../cuentas/tipo_cuenta_ui.dart';
import '../moneda/monedas_providers.dart';
import 'movimientos_providers.dart';

/// Abre la pestaña Movimientos con [filtro] (reemplaza búsqueda y filtros).
void verHistorial(
  BuildContext context,
  WidgetRef ref,
  FiltroMovimientos filtro,
) {
  ref.read(filtroMovimientosProvider.notifier).fijar(filtro);
  context.go(Rutas.movimientos);
}

/// "Diciembre de 2026", "2026" o "2 dic – 15 dic 2026".
String etiquetaPeriodo(Periodo p, String locale) {
  switch (p.tipo) {
    case TipoPeriodo.mes:
      final texto = DateFormat.yMMMM(locale).format(p.desde);
      return texto[0].toUpperCase() + texto.substring(1);
    case TipoPeriodo.anio:
      return '${p.desde.year}';
    case TipoPeriodo.rango:
      final fin = DateFormat.yMMMd(locale).format(p.ultimoDia);
      if (p.desde == p.ultimoDia) return fin;
      return '${DateFormat.MMMd(locale).format(p.desde)} – $fin';
  }
}

String etiquetaTipoFiltro(TipoMovimiento tipo, AppLocalizations t) =>
    switch (tipo) {
      TipoMovimiento.gasto => t.filtroGastos,
      TipoMovimiento.ingreso => t.filtroIngresos,
      TipoMovimiento.transferencia => t.filtroTransferencias,
      TipoMovimiento.ajuste => t.filtroAjustes,
    };

/// Fila "‹ Diciembre de 2026 ›" para recorrer meses o años.
class SelectorPeriodo extends StatelessWidget {
  const SelectorPeriodo({
    super.key,
    required this.periodo,
    required this.onCambio,
    this.onTapEtiqueta,
    this.estilo,
  });

  final Periodo periodo;
  final ValueChanged<Periodo> onCambio;
  final VoidCallback? onTapEtiqueta;
  final TextStyle? estilo;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final etiqueta = Text(
      etiquetaPeriodo(periodo, Localizations.localeOf(context).toString()),
      style: estilo ?? Theme.of(context).textTheme.titleSmall,
      textAlign: TextAlign.center,
      overflow: TextOverflow.ellipsis,
    );
    return Row(
      children: [
        if (periodo.navegable)
          IconButton(
            tooltip: t.periodoAnterior,
            icon: const Icon(Icons.chevron_left),
            onPressed: () => onCambio(periodo.anterior()),
          ),
        Expanded(
          child: onTapEtiqueta == null
              ? etiqueta
              : InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onTapEtiqueta,
                  // Mínimo de 48 dp para tocar con comodidad (accesibilidad).
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 48),
                    child: Center(child: etiqueta),
                  ),
                ),
        ),
        if (periodo.navegable)
          IconButton(
            tooltip: t.periodoSiguiente,
            icon: const Icon(Icons.chevron_right),
            onPressed: () => onCambio(periodo.siguiente()),
          ),
      ],
    );
  }
}

/// Encima del historial cuando hay filtros: período (con flechas), chips de
/// los demás filtros y totales de lo filtrado.
class BarraFiltros extends ConsumerWidget {
  const BarraFiltros({super.key, required this.onEditar});

  final VoidCallback onEditar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final filtro = ref.watch(filtroMovimientosProvider);
    final notifier = ref.read(filtroMovimientosProvider.notifier);
    final catalogo = ref.watch(catalogoProvider);
    final monedas = ref.watch(monedasPorIdProvider);
    final totales = ref.watch(totalesFiltroProvider).value;

    final chips = <Widget>[
      if (filtro.tipos.isNotEmpty)
        _ChipFiltro(
          texto: [
            for (final tipo in TipoMovimiento.values)
              if (filtro.tipos.contains(tipo)) etiquetaTipoFiltro(tipo, t),
          ].join(', '),
          onTap: onEditar,
          onQuitar: () => notifier.fijar(filtro.copyWith(tipos: const {})),
        ),
      if (filtro.cuentaId != null)
        _ChipFiltro(
          texto: catalogo?.cuentas[filtro.cuentaId]?.nombre ?? '—',
          icono: Icons.account_balance_wallet_outlined,
          onTap: onEditar,
          onQuitar: () => notifier.fijar(filtro.copyWith(cuentaId: () => null)),
        ),
      if (filtro.categoriaId != null)
        _ChipFiltro(
          texto: catalogo?.categorias[filtro.categoriaId]?.nombre ?? '—',
          icono: Icons.category_outlined,
          onTap: onEditar,
          onQuitar: () =>
              notifier.fijar(filtro.copyWith(categoriaId: () => null)),
        ),
      if (filtro.monedaId != null)
        _ChipFiltro(
          texto: monedas[filtro.monedaId]?.codigo ?? '—',
          icono: Icons.payments_outlined,
          onTap: onEditar,
          onQuitar: () => notifier.fijar(filtro.copyWith(monedaId: () => null)),
        ),
    ];

    final periodo = filtro.periodo;
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (periodo != null)
              Row(
                children: [
                  Expanded(
                    child: SelectorPeriodo(
                      key: const Key('selector_periodo_historial'),
                      periodo: periodo,
                      onTapEtiqueta: onEditar,
                      onCambio: (p) =>
                          notifier.fijar(filtro.copyWith(periodo: () => p)),
                    ),
                  ),
                  IconButton(
                    tooltip: t.filtroQuitar,
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () =>
                        notifier.fijar(filtro.copyWith(periodo: () => null)),
                  ),
                ],
              ),
            if (chips.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Wrap(spacing: 8, runSpacing: 4, children: chips),
              ),
            if (totales != null && monedas.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
                child: _LineaTotales(totales: totales, monedas: monedas),
              ),
          ],
        ),
      ),
    );
  }
}

class _ChipFiltro extends StatelessWidget {
  const _ChipFiltro({
    required this.texto,
    required this.onTap,
    required this.onQuitar,
    this.icono,
  });

  final String texto;
  final IconData? icono;
  final VoidCallback onTap;
  final VoidCallback onQuitar;

  @override
  Widget build(BuildContext context) => InputChip(
        avatar: icono == null ? null : Icon(icono, size: 18),
        label: Text(texto, overflow: TextOverflow.ellipsis),
        onPressed: onTap,
        onDeleted: onQuitar,
        deleteButtonTooltipMessage: AppLocalizations.of(context).filtroQuitar,
      );
}

/// Cantidad e ingresos/gastos de lo filtrado; con varias monedas, una línea
/// por moneda (montos de monedas distintas no se suman).
class _LineaTotales extends StatelessWidget {
  const _LineaTotales({required this.totales, required this.monedas});

  final TotalesFiltro totales;
  final Map<String, Moneda> monedas;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final estilo = Theme.of(context).textTheme.bodyMedium;
    final porMoneda = totales.porMoneda.entries
        .where((e) => e.value.ingresos != 0 || e.value.gastos != 0)
        .toList();
    final varias = porMoneda.length > 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.filtroCantidad(totales.cantidad), style: estilo),
        for (final MapEntry(key: id, value: r) in porMoneda)
          if (monedas[id] case final moneda?)
            Wrap(
              spacing: 16,
              runSpacing: 2,
              children: [
                if (varias)
                  Text(
                    moneda.codigo,
                    style: estilo?.copyWith(fontWeight: FontWeight.w600),
                  ),
                if (r.ingresos != 0)
                  Text(
                    '+${formatearMonto(r.ingresos, moneda.formato)}',
                    key: Key('total_ingresos_filtro_${moneda.codigo}'),
                    style: estilo?.copyWith(color: AppTheme.ingreso),
                  ),
                if (r.gastos != 0)
                  Text(
                    '−${formatearMonto(r.gastos, moneda.formato)}',
                    key: Key('total_gastos_filtro_${moneda.codigo}'),
                    style: estilo?.copyWith(color: AppTheme.gasto),
                  ),
              ],
            ),
      ],
    );
  }
}

/// Hoja inferior para elegir los filtros. Devuelve el filtro elegido
/// (conserva la búsqueda escrita) o `null` si se cierra sin aplicar.
Future<FiltroMovimientos?> elegirFiltros(
  BuildContext context,
  FiltroMovimientos actual,
) =>
    showModalBottomSheet<FiltroMovimientos>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => _HojaFiltros(actual: actual),
    );

class _HojaFiltros extends ConsumerStatefulWidget {
  const _HojaFiltros({required this.actual});

  final FiltroMovimientos actual;

  @override
  ConsumerState<_HojaFiltros> createState() => _HojaFiltrosState();
}

class _HojaFiltrosState extends ConsumerState<_HojaFiltros> {
  late FiltroMovimientos _f = widget.actual;

  DateTime get _hoy =>
      DateTime.fromMillisecondsSinceEpoch(ref.read(relojProvider)());

  /// Una cuenta de otra moneda cambia también la moneda del filtro.
  void _elegirCuenta(String? id, Catalogo? catalogo) => setState(() {
        final moneda = catalogo?.cuentas[id]?.monedaId;
        _f = _f.copyWith(
          cuentaId: () => id,
          monedaId: _f.monedaId != null && moneda != null ? () => moneda : null,
        );
      });

  /// Al elegir una moneda, una cuenta de otra moneda deja de estar elegida.
  void _elegirMoneda(String? id, Catalogo? catalogo) => setState(() {
        final cuenta = catalogo?.cuentas[_f.cuentaId];
        _f = _f.copyWith(
          monedaId: () => id,
          cuentaId: id != null && cuenta != null && cuenta.monedaId != id
              ? () => null
              : null,
        );
      });

  Future<void> _elegirFechas() async {
    final hoy = _hoy;
    final p = _f.periodo;
    final rango = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(hoy.year + 5),
      initialDateRange:
          p == null ? null : DateTimeRange(start: p.desde, end: p.ultimoDia),
    );
    if (rango == null) return;
    setState(
      () => _f = _f.copyWith(
        periodo: () => Periodo.rango(rango.start, rango.end),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final catalogo = ref.watch(catalogoProvider);
    final hoy = _hoy;
    final esteMes = Periodo.mes(hoy);
    final opcionesPeriodo = <(String, Periodo?)>[
      (t.filtroTodo, null),
      (t.filtroEsteMes, esteMes),
      (t.filtroMesAnterior, esteMes.anterior()),
      (t.filtroEsteAnio, Periodo.anio(hoy.year)),
    ];
    final periodoEsRango = _f.periodo?.tipo == TipoPeriodo.rango;
    final periodoEnOpciones = opcionesPeriodo.any((o) => o.$2 == _f.periodo);

    Widget titulo(String texto) => Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 0, 8),
          child: Text(texto, style: theme.textTheme.titleSmall),
        );

    final enUso = ref.watch(monedasEnUsoProvider);
    final cuentas = [
      for (final c in catalogo?.cuentas.values ?? const <Cuenta>[])
        if (_f.monedaId == null || c.monedaId == _f.monedaId) c,
    ];
    final categorias = _categoriasOrdenadas(catalogo);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              Text(t.filtrosTitulo, style: theme.textTheme.titleLarge),
              titulo(t.filtroPeriodo),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (texto, periodo) in opcionesPeriodo)
                    ChoiceChip(
                      label: Text(texto),
                      selected: _f.periodo == periodo,
                      onSelected: (_) => setState(
                        () => _f = _f.copyWith(periodo: () => periodo),
                      ),
                    ),
                  // Un mes o año recorrido con flechas también se muestra.
                  if (_f.periodo != null && !periodoEnOpciones)
                    ChoiceChip(
                      label: Text(
                        etiquetaPeriodo(
                          _f.periodo!,
                          Localizations.localeOf(context).toString(),
                        ),
                      ),
                      selected: true,
                      onSelected:
                          periodoEsRango ? (_) => _elegirFechas() : null,
                    ),
                  ActionChip(
                    avatar: const Icon(Icons.date_range, size: 18),
                    label: Text(t.filtroElegirFechas),
                    onPressed: _elegirFechas,
                  ),
                ],
              ),
              titulo(t.filtroTipo),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tipo in TipoMovimiento.values)
                    FilterChip(
                      label: Text(etiquetaTipoFiltro(tipo, t)),
                      selected: _f.tipos.contains(tipo),
                      onSelected: (sel) => setState(
                        () => _f = _f.copyWith(
                          tipos: sel
                              ? {..._f.tipos, tipo}
                              : (_f.tipos.toSet()..remove(tipo)),
                        ),
                      ),
                    ),
                ],
              ),
              if (enUso.length > 1) ...[
                titulo(t.filtroMoneda),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(t.filtroTodas),
                      selected: _f.monedaId == null,
                      onSelected: (_) => _elegirMoneda(null, catalogo),
                    ),
                    for (final m in enUso)
                      ChoiceChip(
                        label: Text(m.codigo),
                        tooltip: m.nombre,
                        selected: _f.monedaId == m.id,
                        showCheckmark: false,
                        onSelected: (_) => _elegirMoneda(m.id, catalogo),
                      ),
                  ],
                ),
              ],
              titulo(t.filtroCuenta),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: Text(t.filtroTodas),
                    selected: _f.cuentaId == null,
                    onSelected: (_) => _elegirCuenta(null, catalogo),
                  ),
                  for (final c in cuentas)
                    ChoiceChip(
                      avatar: Icon(c.tipo.icono, size: 18),
                      label: Text(c.nombre),
                      selected: _f.cuentaId == c.id,
                      showCheckmark: false,
                      onSelected: (_) => _elegirCuenta(c.id, catalogo),
                    ),
                ],
              ),
              titulo(t.filtroCategoria),
              DropdownButtonFormField<String?>(
                key: const Key('filtro_categoria'),
                initialValue: _f.categoriaId,
                isExpanded: true,
                items: [
                  DropdownMenuItem(value: null, child: Text(t.filtroTodas)),
                  for (final c in categorias)
                    DropdownMenuItem(
                      value: c.id,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: c.padreId == null ? 0 : 20,
                        ),
                        child: Text(c.nombre, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                ],
                onChanged: (id) =>
                    setState(() => _f = _f.copyWith(categoriaId: () => id)),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Row(
              children: [
                TextButton(
                  onPressed: () => setState(
                    () => _f = FiltroMovimientos(texto: _f.texto),
                  ),
                  child: Text(t.filtroLimpiar),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    key: const Key('aplicar_filtros'),
                    onPressed: () => Navigator.pop(context, _f),
                    child: Text(t.filtroVerResultados),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Gastos y luego ingresos; cada principal seguida de sus subcategorías.
  /// Las archivadas solo si ya están elegidas.
  List<Categoria> _categoriasOrdenadas(Catalogo? catalogo) {
    if (catalogo == null) return const [];
    final todas = catalogo.categorias.values
        .where((c) => !c.archivada || c.id == _f.categoriaId)
        .toList()
      ..sort((a, b) => a.orden.compareTo(b.orden));
    final principales = todas.where((c) => c.padreId == null);
    final resultado = <Categoria>[];
    for (final tipo in [TipoCategoria.gasto, TipoCategoria.ingreso]) {
      for (final p in principales.where((c) => c.tipo == tipo)) {
        resultado
          ..add(p)
          ..addAll(todas.where((c) => c.padreId == p.id));
      }
    }
    return resultado;
  }
}
