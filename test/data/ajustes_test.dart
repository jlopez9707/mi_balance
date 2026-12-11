import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/settings/theme_mode_provider.dart';
import 'package:mi_balance/data/providers.dart';
import 'package:mi_balance/data/repositories/ajustes_repository.dart';
import 'package:mi_balance/data/repositories/libros_repository.dart';
import 'package:mi_balance/domain/enums.dart';

import 'helpers.dart';

void main() {
  test('guardar dos veces la misma clave actualiza el valor', () async {
    final db = baseEnMemoria();
    addTearDown(db.close);
    final ajustes = AjustesRepository(db, reloj: relojFalso());

    expect(await ajustes.leer('x'), isNull);
    await ajustes.guardar('x', '1');
    await ajustes.guardar('x', '2');
    expect(await ajustes.leer('x'), '2');
    expect(await db.select(db.ajustes).get(), hasLength(1));
  });

  test('el tema elegido sobrevive a reabrir la app', () async {
    final db = baseEnMemoria();
    addTearDown(db.close);

    final c1 = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    expect(c1.read(themeModeProvider), ThemeMode.system);
    await c1.read(themeModeProvider.notifier).set(ThemeMode.dark);
    c1.dispose();

    // Simula el arranque de main.dart.
    final tema = await cargarTemaGuardado(AjustesRepository(db));
    final c2 = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        temaInicialProvider.overrideWithValue(tema),
      ],
    );
    addTearDown(c2.dispose);
    expect(c2.read(themeModeProvider), ThemeMode.dark);
  });

  test('editar la moneda no toca los montos', () async {
    final e = await Escenario.crear();
    addTearDown(e.db.close);
    await e.movimientos.crear(e.gasto(1250));

    await e.libros.editarMoneda(
      e.monedaId,
      simbolo: r'$',
      decimales: 2,
      posicionSimbolo: PosicionSimbolo.despues,
    );
    final moneda = await e.libros.moneda(e.monedaId);
    expect(moneda!.formato.simbolo, r'$');
    expect((await e.cuentas.saldos(e.libroId)).saldoDe(e.efectivo), 8750);
  });
}
