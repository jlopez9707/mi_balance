import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';
import 'package:mi_balance/data/repositories/ajustes_repository.dart';
import 'package:mi_balance/data/repositories/configuracion_repository.dart';
import 'package:mi_balance/data/repositories/cuentas_repository.dart';
import 'package:mi_balance/data/repositories/libros_repository.dart';
import 'package:mi_balance/domain/enums.dart';

import 'helpers.dart';

void main() {
  test('completar crea todo y deja la app configurada', () async {
    final db = baseEnMemoria();
    addTearDown(db.close);
    final ajustes = AjustesRepository(db);

    expect((await cargarSesion(ajustes)).configurada, isFalse);

    final libroId = await ConfiguracionRepository(db).completar(
      const DatosConfiguracionInicial(
        codigoMoneda: 'VES',
        nombreMoneda: 'Bolívar',
        simbolo: 'Bs.',
        decimales: 2,
        posicionSimbolo: PosicionSimbolo.antes,
        separadorMiles: '.',
        separadorDecimal: ',',
        nombreLibro: 'Personal',
        nombreCuenta: 'Efectivo',
        tipoCuenta: TipoCuenta.efectivo,
        saldoInicial: 25000,
        categorias: [
          CategoriaInicial(tipo: TipoCategoria.gasto, nombre: 'Comida'),
          CategoriaInicial(tipo: TipoCategoria.ingreso, nombre: 'Sueldo'),
        ],
      ),
    );

    final sesion = await cargarSesion(ajustes);
    expect(sesion.libroActivoId, libroId);
    expect(sesion.bienvenidaVista, isTrue);

    final libros = LibrosRepository(db);
    final libro = await libros.libro(libroId);
    expect(libro!.tipo, TipoLibro.personal);
    final moneda = await libros.moneda(libro.monedaPrincipalId);
    expect(moneda!.codigo, 'VES');

    final saldos = await CuentasRepository(db).saldos(libroId);
    expect(saldos.cuentas.single.cuenta.nombre, 'Efectivo');
    expect(saldos.totalDe(libro.monedaPrincipalId), 25000);
    expect(await db.select(db.categorias).get(), hasLength(2));
  });
}
