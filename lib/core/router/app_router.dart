import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/enums.dart';
import '../../features/ajustes/ajustes_screen.dart';
import '../../features/categorias/categoria_form_screen.dart';
import '../../features/categorias/categorias_screen.dart';
import '../../features/cuentas/cuenta_form_screen.dart';
import '../../features/cuentas/cuentas_screen.dart';
import '../../features/inicio/inicio_screen.dart';
import '../../features/moneda/moneda_screen.dart';
import '../../features/moneda/monedas_screen.dart';
import '../../features/movimientos/movimiento_form_screen.dart';
import '../../features/movimientos/movimientos_screen.dart';
import '../../features/respaldo/respaldo_screen.dart';
import '../../features/onboarding/bienvenida_screen.dart';
import '../../features/onboarding/configuracion_screen.dart';
import '../../features/reportes/reportes_screen.dart';
import '../../features/shell/home_shell.dart';
import '../../features/shell/paginas_deslizables.dart';
import '../settings/sesion_provider.dart';

abstract final class Rutas {
  static const bienvenida = '/bienvenida';
  static const configuracion = '/configuracion';
  static const tutorial = '/tutorial';
  static const inicio = '/inicio';
  static String movimientoNuevo([
    TipoMovimiento tipo = TipoMovimiento.gasto,
  ]) =>
      '/movimiento/nuevo?tipo=${tipo.name}';
  static String movimiento(String id) => '/movimiento/$id';
  static const movimientos = '/movimientos';
  static const reportes = '/reportes';
  static const ajustes = '/ajustes';
  static const monedas = '/ajustes/monedas';
  static const monedaNueva = '/ajustes/monedas/nueva';
  static String moneda(String id) => '/ajustes/monedas/$id';
  static const respaldo = '/ajustes/respaldo';
  static const cuentas = '/ajustes/cuentas';
  static const cuentaNueva = '/ajustes/cuentas/nueva';
  static String cuenta(String id) => '/ajustes/cuentas/$id';
  static const categorias = '/ajustes/categorias';
  static String categoriaNueva(TipoCategoria tipo, {String? padreId}) => Uri(
        path: '/ajustes/categorias/nueva',
        queryParameters: {
          'tipo': tipo.name,
          if (padreId != null) 'padre': padreId,
        },
      ).toString();
  static String categoria(String id) => '/ajustes/categorias/$id';
}

/// Sin configurar → bienvenida (si no se vio) o asistente.
/// Ya configurada → nunca vuelve a la bienvenida/asistente.
String? redirigirSegunSesion(Sesion sesion, String ubicacion) {
  final enConfiguracion =
      ubicacion == Rutas.bienvenida || ubicacion == Rutas.configuracion;
  if (!sesion.configurada) {
    if (enConfiguracion) return null;
    return sesion.bienvenidaVista ? Rutas.configuracion : Rutas.bienvenida;
  }
  return enConfiguracion ? Rutas.inicio : null;
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final cambios = ValueNotifier(0);
  ref.listen(sesionProvider, (anterior, siguiente) => cambios.value++);

  final router = GoRouter(
    initialLocation: Rutas.inicio,
    refreshListenable: cambios,
    redirect: (context, state) =>
        redirigirSegunSesion(ref.read(sesionProvider), state.matchedLocation),
    routes: [
      GoRoute(
        path: Rutas.bienvenida,
        builder: (context, state) => const BienvenidaScreen(),
      ),
      GoRoute(
        path: Rutas.configuracion,
        builder: (context, state) => const ConfiguracionScreen(),
      ),
      // Fuera de la barra inferior: pantalla completa.
      GoRoute(
        path: '/movimiento/nuevo',
        builder: (context, state) => MovimientoFormScreen(
          tipoInicial: TipoMovimiento.values
                  .asNameMap()[state.uri.queryParameters['tipo']] ??
              TipoMovimiento.gasto,
        ),
      ),
      GoRoute(
        path: '/movimiento/:id',
        builder: (context, state) =>
            MovimientoFormScreen(movimientoId: state.pathParameters['id']),
      ),
      GoRoute(
        path: Rutas.tutorial,
        builder: (context, state) => const BienvenidaScreen(esTutorial: true),
      ),
      StatefulShellRoute(
        builder: (context, state, shell) => HomeShell(navigationShell: shell),
        navigatorContainerBuilder: (context, shell, children) =>
            PaginasDeslizables(
          shell: shell,
          rutasRaiz: const [
            Rutas.inicio,
            Rutas.movimientos,
            Rutas.reportes,
            Rutas.ajustes,
          ],
          children: children,
        ),
        branches: [
          StatefulShellBranch(
            preload: true,
            routes: [
              GoRoute(
                path: Rutas.inicio,
                builder: (context, state) => const InicioScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            preload: true,
            routes: [
              GoRoute(
                path: Rutas.movimientos,
                builder: (context, state) => const MovimientosScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            preload: true,
            routes: [
              GoRoute(
                path: Rutas.reportes,
                builder: (context, state) => const ReportesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            preload: true,
            routes: [
              GoRoute(
                path: Rutas.ajustes,
                builder: (context, state) => const AjustesScreen(),
                routes: [
                  GoRoute(
                    path: 'monedas',
                    builder: (context, state) => const MonedasScreen(),
                    routes: [
                      GoRoute(
                        path: 'nueva',
                        builder: (context, state) => const MonedaScreen(),
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (context, state) => MonedaScreen(
                          monedaId: state.pathParameters['id'],
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'respaldo',
                    builder: (context, state) => const RespaldoScreen(),
                  ),
                  GoRoute(
                    path: 'cuentas',
                    builder: (context, state) => const CuentasScreen(),
                    routes: [
                      GoRoute(
                        path: 'nueva',
                        builder: (context, state) => const CuentaFormScreen(),
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (context, state) => CuentaFormScreen(
                          cuentaId: state.pathParameters['id'],
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'categorias',
                    builder: (context, state) => const CategoriasScreen(),
                    routes: [
                      GoRoute(
                        path: 'nueva',
                        builder: (context, state) => CategoriaFormScreen(
                          tipo: TipoCategoria.values.asNameMap()[
                                  state.uri.queryParameters['tipo']] ??
                              TipoCategoria.gasto,
                          padreId: state.uri.queryParameters['padre'],
                        ),
                      ),
                      GoRoute(
                        path: ':id',
                        builder: (context, state) => CategoriaFormScreen(
                          categoriaId: state.pathParameters['id'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    cambios.dispose();
  });
  return router;
});
