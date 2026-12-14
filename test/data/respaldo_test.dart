import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/data/repositories/respaldo_repository.dart';
import 'package:mi_balance/domain/enums.dart';

import 'helpers.dart';

Matcher invalido(MotivoRespaldoInvalido motivo) => throwsA(
      isA<RespaldoInvalido>().having((e) => e.motivo, 'motivo', motivo),
    );

Uint8List bytesDe(Object json) =>
    Uint8List.fromList(utf8.encode(jsonEncode(json)));

void main() {
  late Escenario e;
  late RespaldoRepository respaldo;

  setUp(() async {
    e = await Escenario.crear();
    respaldo = RespaldoRepository(e.db, reloj: e.reloj);
  });
  tearDown(() => e.db.close());

  test('exportar y restaurar en otra base deja los mismos datos y saldos',
      () async {
    await e.movimientos.crear(e.gasto(2500));
    await e.movimientos.crear(
      e.gasto(
        1000,
        partes: [
          DatosParte(categoriaId: e.comida, monto: 400),
          DatosParte(categoriaId: e.transporte, monto: 600),
        ],
      ),
    );
    final borrado = await e.movimientos.crear(e.ingreso(9999));
    await e.movimientos.eliminar(borrado);
    await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Restaurantes',
      padreId: e.comida,
    );
    await e.libros.fijarLibroActivo(e.libroId);
    final saldosAntes = await e.cuentas.saldos(e.libroId);

    final bytes = await respaldo.exportar();

    // Otra base (otro teléfono) con datos distintos que se reemplazan.
    final otro = await Escenario.crear();
    addTearDown(otro.db.close);
    await otro.movimientos.crear(otro.gasto(777));
    final rOtro = RespaldoRepository(otro.db, reloj: otro.reloj);
    final contenido = rOtro.leer(bytes);
    expect(contenido.movimientos, 2); // el eliminado no cuenta
    expect(contenido.cuentas, 2);
    await rOtro.restaurar(contenido);

    final saldosDespues = await otro.cuentas.saldos(e.libroId);
    expect(
      saldosDespues.totalesPorMoneda(),
      saldosAntes.totalesPorMoneda(),
    );
    expect(
      saldosDespues.saldoDe(e.efectivo),
      saldosAntes.saldoDe(e.efectivo),
    );
    expect(await otro.db.select(otro.db.movimientos).get(), hasLength(3));
    expect(await otro.db.select(otro.db.movimientoPartes).get(), hasLength(2));
    expect(
      await otro.db.ajustesDao.leer('libro_activo_id'),
      e.libroId,
    );
    // Las filas son idénticas: un segundo respaldo da el mismo contenido.
    final reexportado =
        jsonDecode(utf8.decode(await rOtro.exportar())) as Map<String, Object?>;
    final original = jsonDecode(utf8.decode(bytes)) as Map<String, Object?>;
    expect(reexportado['tablas'], original['tablas']);
  });

  test('sin libro activo en el respaldo, se usa el primer libro', () async {
    // El escenario de prueba no guarda el libro activo en `ajustes`.
    expect(await e.db.ajustesDao.leer('libro_activo_id'), isNull);
    final contenido = respaldo.leer(await respaldo.exportar());
    await respaldo.restaurar(contenido);
    expect(await e.db.ajustesDao.leer('libro_activo_id'), e.libroId);
  });

  group('archivos inválidos', () {
    test('no es JSON o no es de Mi Balance', () {
      expect(
        () => respaldo.leer(Uint8List.fromList([0xFF, 0xD8, 0x00])),
        invalido(MotivoRespaldoInvalido.noEsRespaldo),
      );
      expect(
        () => respaldo.leer(bytesDe({'app': 'otra'})),
        invalido(MotivoRespaldoInvalido.noEsRespaldo),
      );
    });

    test('de una versión más nueva', () async {
      final json = jsonDecode(utf8.decode(await respaldo.exportar()))
          as Map<String, Object?>;
      json['esquema'] = 99;
      expect(
        () => respaldo.leer(bytesDe(json)),
        invalido(MotivoRespaldoInvalido.versionNueva),
      );
    });

    test('columna desconocida (no se acepta SQL en los nombres)', () async {
      final json = jsonDecode(utf8.decode(await respaldo.exportar()))
          as Map<String, dynamic>;
      (json['tablas']['monedas'] as List).first['nombre) VALUES (1); --'] = 1;
      expect(
        () => respaldo.leer(bytesDe(json)),
        invalido(MotivoRespaldoInvalido.danado),
      );
    });

    test('referencias rotas: no cambia nada', () async {
      await e.movimientos.crear(e.gasto(100));
      final json = jsonDecode(utf8.decode(await respaldo.exportar()))
          as Map<String, dynamic>;
      (json['tablas']['movimientos'] as List).first['cuenta_id'] = 'no-existe';
      final contenido = respaldo.leer(bytesDe(json));

      await expectLater(
        respaldo.restaurar(contenido),
        invalido(MotivoRespaldoInvalido.danado),
      );
      expect(await e.db.select(e.db.movimientos).get(), hasLength(1));
      expect(await e.db.select(e.db.cuentas).get(), hasLength(2));
    });
  });
}
