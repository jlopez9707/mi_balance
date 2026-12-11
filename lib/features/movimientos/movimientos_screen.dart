import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/moneda_activa_provider.dart';
import '../../core/widgets/empty_state.dart';
import '../../data/local/app_database.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';
import 'fila_movimiento.dart';
import 'filtros_ui.dart';
import 'movimientos_providers.dart';

/// Historial agrupado por día, de [movimientosPorPagina] en
/// [movimientosPorPagina]: al acercarse al final se cargan más solos.
/// Con búsqueda (nota y categoría) y filtros (RF-07).
class MovimientosScreen extends ConsumerStatefulWidget {
  const MovimientosScreen({super.key});

  @override
  ConsumerState<MovimientosScreen> createState() => _MovimientosScreenState();
}

class _MovimientosScreenState extends ConsumerState<MovimientosScreen> {
  /// Distancia al final (px) a la que se piden más movimientos.
  static const _margenCarga = 600.0;

  final _busqueda = TextEditingController();
  bool _buscando = false;
  Timer? _espera;

  @override
  void dispose() {
    _espera?.cancel();
    _busqueda.dispose();
    super.dispose();
  }

  /// Espera a que se deje de escribir para no consultar en cada tecla.
  void _alEscribir(String texto) {
    _espera?.cancel();
    _espera = Timer(
      const Duration(milliseconds: 300),
      () => ref.read(filtroMovimientosProvider.notifier).buscar(texto),
    );
  }

  void _cerrarBusqueda() {
    _espera?.cancel();
    _busqueda.clear();
    ref.read(filtroMovimientosProvider.notifier).buscar('');
    setState(() => _buscando = false);
  }

  Future<void> _editarFiltros() async {
    final nuevo =
        await elegirFiltros(context, ref.read(filtroMovimientosProvider));
    if (nuevo != null) {
      ref.read(filtroMovimientosProvider.notifier).fijar(nuevo);
    }
  }

  void _limpiarTodo() {
    _cerrarBusqueda();
    ref.read(filtroMovimientosProvider.notifier).limpiar();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final filtro = ref.watch(filtroMovimientosProvider);
    // Si el filtro cambia desde fuera (p. ej. desde Inicio), el campo de
    // búsqueda se pone al día.
    ref.listen(filtroMovimientosProvider, (anterior, nuevo) {
      if (_espera?.isActive ?? false) return;
      if (nuevo.texto == _busqueda.text) return;
      _busqueda.text = nuevo.texto;
      if (nuevo.texto.isEmpty) setState(() => _buscando = false);
    });
    final pagina = ref.watch(movimientosProvider);
    final catalogo = ref.watch(catalogoProvider);
    final formato = ref.watch(monedaActivaProvider).value?.formato;
    final datos = pagina.value;

    Widget cuerpo;
    if (datos == null || catalogo == null || formato == null) {
      cuerpo = const Center(child: CircularProgressIndicator());
    } else if (datos.movimientos.isEmpty && filtro.activo) {
      cuerpo = EmptyState(
        icon: Icons.search_off,
        title: t.filtroSinResultadosTitulo,
        message: t.filtroSinResultadosMensaje,
        action: TextButton(
          onPressed: _limpiarTodo,
          child: Text(t.filtroLimpiar),
        ),
      );
    } else if (datos.movimientos.isEmpty) {
      cuerpo = EmptyState(
        icon: Icons.receipt_long_outlined,
        title: t.movimientosVacioTitulo,
        message: t.movimientosVacioMensaje,
      );
    } else {
      // Lista plana: encabezados de día y movimientos.
      final filas = <Object>[
        for (final (dia, movs) in agruparPorDia(datos.movimientos)) ...[
          dia,
          ...movs,
        ],
      ];
      cuerpo = NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (datos.hayMas &&
              !pagina.isLoading &&
              n.metrics.extentAfter < _margenCarga) {
            ref.read(limiteMovimientosProvider.notifier).cargarMas();
          }
          return false;
        },
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: filas.length + (datos.hayMas ? 1 : 0),
          itemBuilder: (context, i) {
            if (i == filas.length) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final fila = filas[i];
            return fila is DateTime
                ? EncabezadoDia(fila)
                : FilaMovimiento(
                    movimiento: fila as Movimiento,
                    catalogo: catalogo,
                    formato: formato,
                  );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: _buscando
            ? TextField(
                key: const Key('campo_busqueda'),
                controller: _busqueda,
                autofocus: true,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: t.movBuscar,
                  border: InputBorder.none,
                ),
                onChanged: _alEscribir,
                onSubmitted: (texto) {
                  _espera?.cancel();
                  ref.read(filtroMovimientosProvider.notifier).buscar(texto);
                },
              )
            : Text(t.navMovimientos),
        actions: [
          if (_buscando)
            IconButton(
              tooltip: t.movCerrarBusqueda,
              icon: const Icon(Icons.close),
              onPressed: _cerrarBusqueda,
            )
          else
            IconButton(
              tooltip: t.movBuscar,
              icon: const Icon(Icons.search),
              onPressed: () => setState(() => _buscando = true),
            ),
          IconButton(
            key: const Key('boton_filtros'),
            tooltip: t.movFiltrar,
            icon: Badge(
              isLabelVisible: filtro.cantidad > 0,
              label: Text('${filtro.cantidad}'),
              child: const Icon(Icons.filter_list),
            ),
            onPressed: _editarFiltros,
          ),
        ],
      ),
      body: Column(
        children: [
          if (filtro.activo) BarraFiltros(onEditar: _editarFiltros),
          Expanded(child: cuerpo),
        ],
      ),
    );
  }
}
