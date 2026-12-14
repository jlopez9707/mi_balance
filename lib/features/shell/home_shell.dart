import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/sesion_provider.dart';
import '../../core/widgets/guia.dart';
import '../../l10n/app_localizations.dart';
import '../moneda/monedas_providers.dart';
import '../movimientos/boton_nuevo_movimiento.dart';
import '../movimientos/movimientos_providers.dart';
import '../reportes/reportes_providers.dart';

/// Contenedor con la barra de navegación inferior.
///
/// Inicio, Movimientos y Reportes conservan sus pantallas al cambiar de
/// pestaña (pero no sus filtros: ver abajo).
/// Ajustes no: al salir de ella desde un submenú, vuelve a su pantalla
/// principal (sus submenús son tareas cortas).
///
/// El botón "+" vive aquí (no en cada pestaña) para que quede fijo al
/// deslizar entre Inicio, Movimientos y Reportes; en Ajustes se oculta.
/// Con la guía pendiente, Inicio empieza resaltándolo (sigue en el formulario).
///
/// Atrás en la raíz de una pestaña lleva a Inicio; en Inicio hay que
/// presionarlo dos veces seguidas para salir de la app.
///
/// Al salir de una pestaña, sus elecciones vuelven al inicio (decisión del
/// autor): el mes y la moneda del resumen de Inicio, los filtros y la
/// búsqueda del historial, y el período, tipo y moneda de los reportes.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  static const _indiceAjustes = 3;

  static const _raices = [
    Rutas.inicio,
    Rutas.movimientos,
    Rutas.reportes,
    Rutas.ajustes,
  ];

  /// Tiempo para el segundo "atrás" que cierra la app.
  static const _esperaSalir = Duration(seconds: 2);

  final _claveBoton = GlobalKey();
  bool _guiaEnCurso = false;
  Timer? _salirPendiente;

  @override
  void dispose() {
    _salirPendiente?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(HomeShell anterior) {
    super.didUpdateWidget(anterior);
    final antes = anterior.navigationShell.currentIndex;
    if (antes != navigationShell.currentIndex) {
      // Fuera de la construcción: Riverpod no deja cambiar estado durante ella.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _reiniciarPestana(antes);
      });
    }
  }

  void _reiniciarPestana(int indice) {
    switch (indice) {
      case 0:
        ref
          ..invalidate(mesResumenProvider)
          ..invalidate(monedaResumenElegidaProvider);
      case 1:
        ref.invalidate(filtroMovimientosProvider);
      case 2:
        ref
          ..invalidate(periodoReportesProvider)
          ..invalidate(tipoReporteProvider)
          ..invalidate(monedaReportesElegidaProvider);
    }
  }

  /// Atrás en la raíz de una pestaña (dentro de un submenú, el submenú se
  /// cierra solo: este método no se llama).
  void _alPresionarAtras() {
    if (navigationShell.currentIndex != 0) {
      _irA(context, 0);
      return;
    }
    if (_salirPendiente?.isActive ?? false) {
      _salirPendiente!.cancel();
      SystemNavigator.pop();
      return;
    }
    _salirPendiente = Timer(_esperaSalir, () {});
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).salirPresionaOtraVez),
          duration: _esperaSalir,
        ),
      );
  }

  StatefulNavigationShell get navigationShell => widget.navigationShell;

  String get _ruta =>
      GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;

  /// Primer paso de la guía: el botón "+". "Probar" abre el formulario,
  /// donde la guía continúa (paso 2 de 6).
  void _quizasMostrarGuia() {
    if (_guiaEnCurso || !ref.read(sesionProvider).guiaPendiente) return;
    if (_ruta != Rutas.inicio) return;
    _guiaEnCurso = true;
    // Deja terminar la entrada de la pantalla antes de medir el botón.
    Future<void>.delayed(const Duration(milliseconds: 400), () async {
      if (!mounted || _ruta != Rutas.inicio) {
        _guiaEnCurso = false;
        return;
      }
      final t = AppLocalizations.of(context);
      final resultado = await mostrarGuia(
        context,
        [
          PasoGuia(
            objetivo: _claveBoton,
            titulo: t.guiaBotonTitulo,
            texto: t.guiaBotonTexto,
          ),
        ],
        totalPasos: 6,
        textoFinal: t.guiaProbar,
      );
      if (!mounted) return;
      if (resultado == ResultadoGuia.completada) {
        await context.push(Rutas.movimientoNuevo());
      } else {
        await ref.read(sesionProvider.notifier).terminarGuia();
      }
      _guiaEnCurso = false;
    });
  }

  void _irA(BuildContext context, int indice) {
    final actual = navigationShell.currentIndex;
    final ruta =
        GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;
    final enSubmenuDeAjustes = actual == _indiceAjustes &&
        indice != _indiceAjustes &&
        ruta != Rutas.ajustes;

    if (enSubmenuDeAjustes) {
      // Primero Ajustes vuelve a su raíz; en el siguiente cuadro se cambia
      // de pestaña (la animación de cierre queda fuera de la vista).
      context.go(Rutas.ajustes);
      final shell = navigationShell;
      WidgetsBinding.instance
          .addPostFrameCallback((_) => shell.goBranch(indice));
      return;
    }
    navigationShell.goBranch(indice, initialLocation: indice == actual);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    if (ref.watch(sesionProvider.select((s) => s.guiaPendiente))) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _quizasMostrarGuia();
      });
    }
    return PopScope(
      // Solo se intercepta en la raíz de una pestaña.
      canPop: !_raices.contains(_ruta),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _alPresionarAtras();
      },
      child: Scaffold(
        body: navigationShell,
        floatingActionButton: navigationShell.currentIndex == _indiceAjustes
            ? null
            : KeyedSubtree(
                key: _claveBoton,
                child: const BotonNuevoMovimiento(),
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (i) => _irA(context, i),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: t.navInicio,
            ),
            NavigationDestination(
              icon: const Icon(Icons.receipt_long_outlined),
              selectedIcon: const Icon(Icons.receipt_long),
              label: t.navMovimientos,
            ),
            NavigationDestination(
              icon: const Icon(Icons.pie_chart_outline),
              selectedIcon: const Icon(Icons.pie_chart),
              label: t.navReportes,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings),
              label: t.navAjustes,
            ),
          ],
        ),
      ),
    );
  }
}
