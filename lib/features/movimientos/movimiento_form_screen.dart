import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/settings/libro_activo.dart';
import '../../core/settings/sesion_provider.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/calculadora.dart';
import '../../core/utils/dinero.dart';
import '../../core/utils/dinero_entrada.dart';
import '../../core/widgets/campo_monto.dart';
import '../../core/widgets/dialogos.dart';
import '../../core/widgets/guia.dart';
import '../../core/widgets/icono_circular.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';
import '../../data/repositories/libros_repository.dart';
import '../../data/repositories/movimientos_repository.dart';
import '../../domain/enums.dart';
import '../../domain/reglas.dart';
import '../../l10n/app_localizations.dart';
import '../categorias/categorias_providers.dart';
import '../cuentas/cuentas_providers.dart';
import '../cuentas/tipo_cuenta_ui.dart';
import '../moneda/monedas_providers.dart';
import 'fila_movimiento.dart';
import 'mensajes.dart';
import 'teclado_calculadora.dart';

/// Una parte de un movimiento dividido mientras se edita.
class _Parte {
  _Parte({this.categoriaId, String monto = ''})
      : monto = TextEditingController(text: monto);

  String? categoriaId;
  final TextEditingController monto;
}

/// Crear (sin [movimientoId]) o editar un movimiento (RF-01, RF-02, RF-05,
/// RF-17, RF-19).
class MovimientoFormScreen extends ConsumerStatefulWidget {
  const MovimientoFormScreen({
    super.key,
    this.movimientoId,
    this.tipoInicial = TipoMovimiento.gasto,
  });

  final String? movimientoId;
  final TipoMovimiento tipoInicial;

  @override
  ConsumerState<MovimientoFormScreen> createState() =>
      _MovimientoFormScreenState();
}

class _MovimientoFormScreenState extends ConsumerState<MovimientoFormScreen> {
  late TipoMovimiento _tipo = widget.tipoInicial;
  String _expresion = '';
  String? _cuentaId;
  String? _cuentaDestinoId;
  String? _categoriaId;
  DateTime _fecha = DateTime.now();
  final _nota = TextEditingController();
  bool _dividir = false;
  final List<_Parte> _partes = [];
  bool _teclado = true;

  // Elementos que resalta la guía del primer movimiento.
  final _claveTipo = GlobalKey();
  final _claveMonto = GlobalKey();
  final _claveCuenta = GlobalKey();
  final _claveCategoria = GlobalKey();
  final _claveGuardar = GlobalKey();
  Movimiento? _movimiento;
  bool _cargando = true;
  bool _guardando = false;

  bool get _esNuevo => widget.movimientoId == null;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  @override
  void dispose() {
    _nota.dispose();
    for (final p in _partes) {
      p.monto.dispose();
    }
    super.dispose();
  }

  /// Pasos 2 a 6 de la guía (el 1 es el botón "+" en Inicio). Al terminarla
  /// u omitirla no vuelve a mostrarse.
  Future<void> _mostrarGuia() async {
    if (!mounted) return;
    final t = AppLocalizations.of(context);
    await mostrarGuia(
      context,
      [
        PasoGuia(
          objetivo: _claveTipo,
          titulo: t.guiaTipoTitulo,
          texto: t.guiaTipoTexto,
        ),
        PasoGuia(
          objetivo: _claveMonto,
          titulo: t.guiaMontoTitulo,
          texto: t.guiaMontoTexto,
        ),
        PasoGuia(
          objetivo: _claveCuenta,
          titulo: t.guiaCuentaTitulo,
          texto: t.guiaCuentaTexto,
        ),
        PasoGuia(
          objetivo: _claveCategoria,
          titulo: t.guiaCategoriaTitulo,
          texto: t.guiaCategoriaTexto,
        ),
        PasoGuia(
          objetivo: _claveGuardar,
          titulo: t.guiaGuardarTitulo,
          texto: t.guiaGuardarTexto,
        ),
      ],
      primerNumero: 2,
    );
    await ref.read(sesionProvider.notifier).terminarGuia();
  }

  /// Moneda de la cuenta (de origen) elegida; sin cuenta, la principal.
  Moneda? _monedaDe(String? cuentaId) {
    final cuentas = ref.watch(saldosProvider).value?.cuentas ?? const [];
    final cuenta = cuentas.where((c) => c.cuenta.id == cuentaId).firstOrNull;
    return ref.watch(monedasPorIdProvider)[cuenta?.cuenta.monedaId] ??
        ref.watch(monedaActivaProvider).value;
  }

  Future<void> _cargar() async {
    final saldos = await ref.read(saldosProvider.future);
    await ref.read(monedasProvider.future);
    final activas = saldos.cuentas.where((c) => !c.cuenta.archivada);

    if (_esNuevo) {
      final ultima = await ref
          .read(ajustesRepositoryProvider)
          .leer(ClavesAjustes.ultimaCuenta);
      final cuentaInicial =
          activas.where((c) => c.cuenta.id == ultima).firstOrNull?.cuenta.id ??
              activas.firstOrNull?.cuenta.id;
      if (!mounted) return;
      setState(() {
        _cuentaId = cuentaInicial;
        _cargando = false;
      });
      if (ref.read(sesionProvider).guiaPendiente) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _mostrarGuia());
      }
      return;
    }

    final repo = ref.read(movimientosRepositoryProvider);
    final m = await repo.porId(widget.movimientoId!);
    if (!mounted) return;
    if (m == null) {
      context.pop();
      return;
    }
    final partes = m.dividido ? await repo.partesDe(m.id) : <MovimientoParte>[];
    final cuenta = saldos.cuentas.where((c) => c.cuenta.id == m.cuentaId);
    final moneda = await ref
        .read(librosRepositoryProvider)
        .moneda(cuenta.first.cuenta.monedaId);
    if (!mounted || moneda == null) return;
    final dec = moneda.decimales;
    setState(() {
      _movimiento = m;
      _tipo = m.tipo;
      // El ajuste se edita en valor absoluto; el signo se conserva al guardar.
      _expresion = expresionDesdeMonto(m.monto.abs(), dec);
      _cuentaId = m.cuentaId;
      _cuentaDestinoId = m.cuentaDestinoId;
      _categoriaId = m.categoriaId;
      _fecha = DateTime.fromMillisecondsSinceEpoch(m.fecha);
      _nota.text = m.nota ?? '';
      _dividir = m.dividido;
      for (final p in partes) {
        _agregarParte(
          categoriaId: p.categoriaId,
          monto: CampoMonto.textoInicial(p.monto, moneda.formato),
        );
      }
      _teclado = false;
      _cargando = false;
    });
  }

  void _agregarParte({String? categoriaId, String monto = ''}) {
    final parte = _Parte(categoriaId: categoriaId, monto: monto);
    parte.monto.addListener(() => setState(() {}));
    _partes.add(parte);
  }

  void _cambiarTipo(TipoMovimiento tipo) {
    setState(() {
      _tipo = tipo;
      if (tipo == TipoMovimiento.transferencia) {
        _categoriaId = null;
        _dividir = false;
      } else {
        // Si la categoría elegida no es del nuevo tipo, se descarta.
        final c = ref
            .read(categoriasProvider(tipoCategoriaPara(tipo)!))
            .value
            ?.where((c) => c.id == _categoriaId);
        if (c == null || c.isEmpty) _categoriaId = null;
        for (final p in _partes) {
          p.categoriaId = null;
        }
        _cuentaDestinoId = null;
      }
    });
  }

  void _alternarDividir(bool valor, int decimales) {
    setState(() {
      _dividir = valor;
      if (valor && _partes.isEmpty) {
        final total = evaluarExpresion(_expresion, decimales);
        _agregarParte(
          categoriaId: _categoriaId,
          monto: total == null || total <= 0
              ? ''
              : expresionDesdeMonto(total, decimales),
        );
        _agregarParte();
      }
    });
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 366)),
    );
    if (elegida == null) return;
    setState(() {
      _fecha = DateTime(
        elegida.year,
        elegida.month,
        elegida.day,
        _fecha.hour,
        _fecha.minute,
        _fecha.second,
      );
    });
  }

  Future<void> _guardar(int decimales) async {
    final t = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();

    final calculado =
        _expresion.isEmpty ? 0 : evaluarExpresion(_expresion, decimales);
    if (calculado == null) {
      avisar(context, t.errCalculo);
      return;
    }
    final negativo =
        _tipo == TipoMovimiento.ajuste && (_movimiento?.monto ?? 0) < 0;
    final monto = negativo ? -calculado : calculado;

    final partes = <DatosParte>[];
    if (_dividir) {
      for (final p in _partes) {
        final m = parsearMontoEscrito(p.monto.text, decimales);
        if (m == null || m <= 0 || p.categoriaId == null) {
          avisar(context, t.errParteNoPositiva);
          return;
        }
        partes.add(DatosParte(categoriaId: p.categoriaId!, monto: m));
      }
    }

    final datos = DatosMovimiento(
      libroId: ref.read(libroActivoIdProvider),
      tipo: _tipo,
      fecha: _fecha,
      cuentaId: _cuentaId ?? '',
      monto: monto,
      categoriaId: _tipo == TipoMovimiento.transferencia || _dividir
          ? null
          : _categoriaId,
      cuentaDestinoId:
          _tipo == TipoMovimiento.transferencia ? _cuentaDestinoId : null,
      nota: _nota.text.trim().isEmpty ? null : _nota.text.trim(),
      partes: partes,
    );

    setState(() => _guardando = true);
    try {
      final repo = ref.read(movimientosRepositoryProvider);
      if (_esNuevo) {
        await repo.crear(datos);
      } else {
        await repo.editar(_movimiento!.id, datos);
      }
      await ref
          .read(ajustesRepositoryProvider)
          .guardar(ClavesAjustes.ultimaCuenta, datos.cuentaId);
      if (!mounted) return;
      avisar(context, t.movGuardado);
      context.pop();
    } on ReglaIncumplida catch (e) {
      if (mounted) avisar(context, mensajeRegla(e.motivo, t));
    } catch (_) {
      if (mounted) avisar(context, t.errorGuardar);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  Future<void> _eliminar() async {
    final t = AppLocalizations.of(context);
    final ok = await confirmar(
      context,
      titulo: t.movEliminarTitulo,
      mensaje: t.movEliminarMensaje,
      accion: t.eliminar,
    );
    if (!ok || !mounted) return;
    await ref.read(movimientosRepositoryProvider).eliminar(_movimiento!.id);
    if (!mounted) return;
    avisar(context, t.movEliminado);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final moneda = _monedaDe(_cuentaId);

    if (_cargando || moneda == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final formato = moneda.formato;
    final tecladoSistema = MediaQuery.viewInsetsOf(context).bottom > 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(_esNuevo ? t.movNuevo : t.movEditar),
        actions: [
          if (!_esNuevo)
            IconButton(
              tooltip: t.eliminar,
              icon: const Icon(Icons.delete_outline),
              onPressed: _guardando ? null : _eliminar,
            ),
        ],
      ),
      body: Column(
        children: [
          if (_tipo != TipoMovimiento.ajuste)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: SegmentedButton<TipoMovimiento>(
                key: _claveTipo,
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: TipoMovimiento.gasto,
                    label: Text(t.movGasto),
                  ),
                  ButtonSegment(
                    value: TipoMovimiento.ingreso,
                    label: Text(t.movIngreso),
                  ),
                  ButtonSegment(
                    value: TipoMovimiento.transferencia,
                    label: Text(t.movTransferencia),
                  ),
                ],
                selected: {_tipo},
                onSelectionChanged: (s) => _cambiarTipo(s.first),
              ),
            ),
          _Pantalla(
            key: _claveMonto,
            expresion: _expresion,
            formato: formato,
            // Con varias monedas, se aclara en cuál es el monto.
            codigoMoneda: ref.watch(monedasEnUsoProvider).length > 1
                ? moneda.codigo
                : null,
            tipo: _tipo,
            onTap: () {
              FocusScope.of(context).unfocus();
              setState(() => _teclado = true);
            },
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                ..._seccionCuentas(t),
                if (_tipo == TipoMovimiento.ingreso ||
                    _tipo == TipoMovimiento.gasto) ...[
                  if (_dividir)
                    _EditorPartes(
                      partes: _partes,
                      tipo: tipoCategoriaPara(_tipo)!,
                      total: evaluarExpresion(_expresion, formato.decimales),
                      formato: formato,
                      onCambio: () => setState(() {}),
                      onAgregar: () => setState(_agregarParte),
                      onQuitar: (p) => setState(() {
                        _partes.remove(p);
                        p.monto.dispose();
                      }),
                    )
                  else
                    _SelectorCategoria(
                      key: _claveCategoria,
                      tipo: tipoCategoriaPara(_tipo)!,
                      seleccionada: _categoriaId,
                      onChanged: (id) => setState(() => _categoriaId = id),
                    ),
                  SwitchListTile(
                    secondary: const Icon(Icons.call_split),
                    title: Text(t.movDividir),
                    value: _dividir,
                    onChanged: (v) => _alternarDividir(v, formato.decimales),
                  ),
                ],
                ListTile(
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: Text(t.movFecha),
                  trailing: Text(
                    etiquetaDia(
                      _fecha,
                      t,
                      Localizations.localeOf(context).toString(),
                    ),
                  ),
                  onTap: _elegirFecha,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: TextField(
                    controller: _nota,
                    decoration: InputDecoration(
                      labelText: t.movNota,
                      prefixIcon: const Icon(Icons.notes),
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    onTap: () => setState(() => _teclado = false),
                  ),
                ),
              ],
            ),
          ),
          if (_teclado && !tecladoSistema)
            TecladoCalculadora(
              separadorDecimal: formato.separadorDecimal,
              permitirDecimales: formato.decimales > 0,
              onTecla: (tecla) => setState(
                () => _expresion =
                    aplicarTecla(_expresion, tecla, formato.decimales),
              ),
              onOcultar: () => setState(() => _teclado = false),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: KeyedSubtree(
            key: _claveGuardar,
            child: FilledButton.icon(
              key: const Key('guardar_movimiento'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: _guardando ? null : () => _guardar(formato.decimales),
              icon: const Icon(Icons.check),
              label: Text(t.guardar),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _seccionCuentas(AppLocalizations t) {
    final saldos = ref.watch(saldosProvider).value;
    if (saldos == null) return const [];
    final monedas = ref.watch(monedasPorIdProvider);
    // Con varias monedas, cada cuenta muestra la suya.
    final variasMonedas = ref.watch(monedasEnUsoProvider).length > 1;
    String etiqueta(Cuenta c) => variasMonedas
        ? '${c.nombre} · ${monedas[c.monedaId]?.codigo ?? ''}'
        : c.nombre;
    // Activas, más las archivadas que ya use este movimiento.
    final cuentas = [
      for (final c in saldos.cuentas)
        if (!c.cuenta.archivada ||
            c.cuenta.id == _cuentaId ||
            c.cuenta.id == _cuentaDestinoId)
          c.cuenta,
    ];

    Widget chips(
      String? seleccionada,
      ValueChanged<String> onSelected, {
      String? excluir,
      String? soloMoneda,
    }) =>
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              for (final c in cuentas.where(
                (c) =>
                    c.id != excluir &&
                    (soloMoneda == null || c.monedaId == soloMoneda),
              ))
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    avatar: Icon(c.tipo.icono, size: 18),
                    label: Text(etiqueta(c)),
                    selected: c.id == seleccionada,
                    showCheckmark: false,
                    onSelected: (_) => onSelected(c.id),
                  ),
                ),
            ],
          ),
        );

    if (_tipo != TipoMovimiento.transferencia) {
      return [
        _Titulo(t.movCuenta),
        KeyedSubtree(
          key: _claveCuenta,
          child: chips(_cuentaId, (id) => setState(() => _cuentaId = id)),
        ),
      ];
    }
    // Por ahora solo se transfiere entre cuentas de la misma moneda.
    final origen = cuentas.where((c) => c.id == _cuentaId).firstOrNull;
    final destinos = cuentas.where(
      (c) => c.id != _cuentaId && c.monedaId == origen?.monedaId,
    );
    return [
      _Titulo(t.movDesde),
      chips(
        _cuentaId,
        (id) => setState(() {
          _cuentaId = id;
          final moneda = cuentas.firstWhere((c) => c.id == id).monedaId;
          final destino =
              cuentas.where((c) => c.id == _cuentaDestinoId).firstOrNull;
          if (_cuentaDestinoId == id || destino?.monedaId != moneda) {
            _cuentaDestinoId = null;
          }
        }),
      ),
      _Titulo(t.movHacia),
      if (cuentas.length < 2)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(t.movSinCuentaDestino),
        )
      else if (destinos.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            t.movSinCuentaDestinoMoneda(
              monedas[origen?.monedaId]?.codigo ?? '',
            ),
          ),
        )
      else
        chips(
          _cuentaDestinoId,
          (id) => setState(() => _cuentaDestinoId = id),
          excluir: _cuentaId,
          soloMoneda: origen?.monedaId,
        ),
      const SizedBox(height: 8),
    ];
  }
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Text(texto, style: Theme.of(context).textTheme.titleSmall),
      );
}

/// Monto grande con la operación en curso encima.
class _Pantalla extends StatelessWidget {
  const _Pantalla({
    super.key,
    required this.expresion,
    required this.formato,
    required this.tipo,
    required this.onTap,
    this.codigoMoneda,
  });

  final String expresion;
  final FormatoMoneda formato;
  final String? codigoMoneda;
  final TipoMovimiento tipo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resultado = evaluarExpresion(expresion, formato.decimales) ?? 0;
    final color = switch (tipo) {
      TipoMovimiento.ingreso => AppTheme.ingreso,
      TipoMovimiento.gasto => AppTheme.gasto,
      _ => theme.colorScheme.onSurface,
    };
    final operacion = tieneOperacion(expresion)
        ? expresion.replaceAll('.', formato.separadorDecimal)
        : '';

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              height: 20,
              child: Text(
                operacion,
                key: const Key('operacion'),
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    formatearMonto(resultado, formato),
                    key: const Key('monto'),
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (codigoMoneda != null) ...[
                    const SizedBox(width: 8),
                    Text(
                      codigoMoneda!,
                      key: const Key('monto_moneda'),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cuadrícula de categorías principales; al elegir una con subcategorías,
/// aparecen debajo para afinar.
class _SelectorCategoria extends ConsumerWidget {
  const _SelectorCategoria({
    super.key,
    required this.tipo,
    required this.seleccionada,
    required this.onChanged,
  });

  final TipoCategoria tipo;
  final String? seleccionada;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final todas = ref.watch(categoriasProvider(tipo)).value ?? const [];
    final porId = {for (final c in todas) c.id: c};
    final grupos = agruparActivas(todas);
    final elegida = porId[seleccionada];
    final padreId = elegida?.padreId ?? elegida?.id;
    final hijas = grupos.where((g) => g.$1.id == padreId).firstOrNull?.$2 ??
        const <Categoria>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Titulo(t.movCategoria),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Wrap(
            children: [
              for (final (padre, _) in grupos)
                _OpcionCategoria(
                  categoria: padre,
                  seleccionada: padre.id == padreId,
                  onTap: () => onChanged(padre.id),
                ),
              // Una categoría archivada que ya use el movimiento.
              if (elegida != null &&
                  elegida.archivada &&
                  elegida.padreId == null)
                _OpcionCategoria(
                  categoria: elegida,
                  seleccionada: true,
                  onTap: () {},
                ),
            ],
          ),
        ),
        if (hijas.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Row(
              children: [
                for (final h in hijas)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(h.nombre),
                      selected: h.id == seleccionada,
                      onSelected: (sel) => onChanged(sel ? h.id : padreId!),
                    ),
                  ),
              ],
            ),
          ),
        if (elegida != null && elegida.archivada && elegida.padreId != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Chip(
              label: Text(elegida.nombre),
              backgroundColor: theme.colorScheme.secondaryContainer,
            ),
          ),
      ],
    );
  }
}

class _OpcionCategoria extends StatelessWidget {
  const _OpcionCategoria({
    required this.categoria,
    required this.seleccionada,
    required this.onTap,
  });

  final Categoria categoria;
  final bool seleccionada;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: seleccionada ? theme.colorScheme.secondaryContainer : null,
        ),
        child: Column(
          children: [
            IconoCircular(icono: categoria.icono, color: categoria.color),
            const SizedBox(height: 4),
            Text(
              categoria.nombre,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// Partes de un movimiento dividido con lo que falta por asignar.
class _EditorPartes extends ConsumerWidget {
  const _EditorPartes({
    required this.partes,
    required this.tipo,
    required this.total,
    required this.formato,
    required this.onCambio,
    required this.onAgregar,
    required this.onQuitar,
  });

  final List<_Parte> partes;
  final TipoCategoria tipo;
  final int? total;
  final FormatoMoneda formato;
  final VoidCallback onCambio;
  final VoidCallback onAgregar;
  final ValueChanged<_Parte> onQuitar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final todas = ref.watch(categoriasProvider(tipo)).value ?? const [];
    final opciones = [
      for (final (padre, hijas) in agruparActivas(todas)) ...[
        (padre.id, padre.nombre),
        for (final h in hijas) (h.id, '${padre.nombre} › ${h.nombre}'),
      ],
    ];
    final ids = opciones.map((o) => o.$1).toSet();

    final asignado = partes.fold<int>(
      0,
      (suma, p) =>
          suma + (parsearMontoEscrito(p.monto.text, formato.decimales) ?? 0),
    );
    final diferencia = (total ?? 0) - asignado;
    final (String resumen, Color color) = diferencia == 0
        ? (t.movTodoAsignado, AppTheme.ingreso)
        : diferencia > 0
            ? (
                t.movFaltaAsignar(formatearMonto(diferencia, formato)),
                theme.colorScheme.error
              )
            : (
                t.movSobraAsignar(formatearMonto(-diferencia, formato)),
                theme.colorScheme.error
              );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Titulo(t.movCategoria),
        for (final (i, parte) in partes.indexed)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 4, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: DropdownButtonFormField<String>(
                    key: Key('parte_categoria_$i'),
                    initialValue: ids.contains(parte.categoriaId)
                        ? parte.categoriaId
                        : null,
                    isExpanded: true,
                    decoration: InputDecoration(labelText: t.movCategoria),
                    items: [
                      for (final (id, nombre) in opciones)
                        DropdownMenuItem(
                          value: id,
                          child: Text(nombre, overflow: TextOverflow.ellipsis),
                        ),
                    ],
                    onChanged: (v) {
                      parte.categoriaId = v;
                      onCambio();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: CampoMonto(
                    key: Key('parte_monto_$i'),
                    controller: parte.monto,
                    formato: formato,
                    etiqueta: t.movParteMonto,
                    permitirNegativo: false,
                  ),
                ),
                IconButton(
                  tooltip: t.movQuitarParte,
                  icon: const Icon(Icons.close),
                  onPressed: partes.length > 2 ? () => onQuitar(parte) : null,
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              TextButton.icon(
                onPressed: onAgregar,
                icon: const Icon(Icons.add),
                label: Text(t.movAgregarParte),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(
                    resumen,
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodyMedium?.copyWith(color: color),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
