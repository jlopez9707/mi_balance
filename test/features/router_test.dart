import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/router/app_router.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';

void main() {
  const nueva = Sesion();
  const vioBienvenida = Sesion(bienvenidaVista: true);
  const configurada = Sesion(libroActivoId: 'libro', bienvenidaVista: true);

  test('sin configurar va a la bienvenida y luego al asistente', () {
    expect(redirigirSegunSesion(nueva, Rutas.inicio), Rutas.bienvenida);
    expect(redirigirSegunSesion(nueva, Rutas.bienvenida), isNull);
    expect(
      redirigirSegunSesion(vioBienvenida, Rutas.inicio),
      Rutas.configuracion,
    );
    expect(redirigirSegunSesion(vioBienvenida, Rutas.configuracion), isNull);
    expect(redirigirSegunSesion(nueva, Rutas.tutorial), Rutas.bienvenida);
  });

  test('configurada no vuelve al asistente, pero sí abre el tutorial', () {
    expect(redirigirSegunSesion(configurada, Rutas.inicio), isNull);
    final destino = redirigirSegunSesion(configurada, Rutas.configuracion);
    expect(destino, Rutas.inicio);
    expect(redirigirSegunSesion(configurada, Rutas.bienvenida), Rutas.inicio);
    expect(redirigirSegunSesion(configurada, Rutas.tutorial), isNull);
  });
}
