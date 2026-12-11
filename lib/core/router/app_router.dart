import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/ajustes/ajustes_screen.dart';
import '../../features/inicio/inicio_screen.dart';
import '../../features/movimientos/movimientos_screen.dart';
import '../../features/reportes/reportes_screen.dart';
import '../../features/shell/home_shell.dart';

abstract final class Rutas {
  static const inicio = '/inicio';
  static const movimientos = '/movimientos';
  static const reportes = '/reportes';
  static const ajustes = '/ajustes';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Rutas.inicio,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rutas.inicio,
                builder: (context, state) => const InicioScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rutas.movimientos,
                builder: (context, state) => const MovimientosScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rutas.reportes,
                builder: (context, state) => const ReportesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rutas.ajustes,
                builder: (context, state) => const AjustesScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
