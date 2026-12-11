import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../l10n/app_localizations.dart';
import '../movimientos/boton_nuevo_movimiento.dart';

/// Contenedor con la barra de navegación inferior.
///
/// Inicio, Movimientos y Reportes conservan su estado al cambiar de pestaña.
/// Ajustes no: al salir de ella desde un submenú, vuelve a su pantalla
/// principal (sus submenús son tareas cortas).
///
/// El botón "+" vive aquí (no en cada pestaña) para que quede fijo al
/// deslizar entre Inicio, Movimientos y Reportes; en Ajustes se oculta.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _indiceAjustes = 3;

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
    return Scaffold(
      body: navigationShell,
      floatingActionButton: navigationShell.currentIndex == _indiceAjustes
          ? null
          : const BotonNuevoMovimiento(),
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
    );
  }
}
