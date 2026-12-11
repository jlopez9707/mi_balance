import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/enums.dart';

import 'helpers.dart';

void main() {
  late Escenario e;

  setUp(() async => e = await Escenario.crear());
  tearDown(() => e.db.close());

  test('archivar una categoría principal archiva sus subcategorías', () async {
    final mercado = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Mercado',
      padreId: e.comida,
    );
    await e.categorias.archivar(e.comida);
    expect((await e.categorias.porId(mercado))!.archivada, isTrue);
  });

  test('restaurar una subcategoría restaura su principal', () async {
    final mercado = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Mercado',
      padreId: e.comida,
    );
    await e.categorias.archivar(e.comida);
    await e.categorias.archivar(mercado, archivada: false);
    expect((await e.categorias.porId(mercado))!.archivada, isFalse);
    expect((await e.categorias.porId(e.comida))!.archivada, isFalse);
  });

  test('restaurar la principal no restaura las subcategorías', () async {
    final mercado = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Mercado',
      padreId: e.comida,
    );
    await e.categorias.archivar(e.comida);
    await e.categorias.archivar(e.comida, archivada: false);
    expect((await e.categorias.porId(mercado))!.archivada, isTrue);
  });

  test('lo nuevo va al final de la lista', () async {
    final otra = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Nueva',
    );
    final transporte = await e.categorias.porId(e.transporte);
    expect((await e.categorias.porId(otra))!.orden, transporte!.orden + 1);

    final banco = await e.cuentas.porId(e.banco);
    final ahorros = await e.cuentas.crear(
      libroId: e.libroId,
      monedaId: e.monedaId,
      nombre: 'Ahorros',
      tipo: TipoCuenta.banco,
    );
    expect((await e.cuentas.porId(ahorros))!.orden, banco!.orden + 1);
  });
}
