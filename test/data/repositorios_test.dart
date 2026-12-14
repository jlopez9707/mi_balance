import 'package:mi_balance/data/local/app_database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/data/repositories/resultado_borrado.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/reglas.dart';

import 'helpers.dart';

Matcher incumple(MotivoInvalido motivo) => throwsA(
      isA<ReglaIncumplida>().having((e) => e.motivo, 'motivo', motivo),
    );

void main() {
  late Escenario e;

  setUp(() async => e = await Escenario.crear());
  tearDown(() => e.db.close());

  group('saldos', () {
    test('saldo inicial sin movimientos', () async {
      final s = await e.cuentas.saldos(e.libroId);
      expect(s.saldoDe(e.efectivo), 10000);
      expect(s.saldoDe(e.banco), 0);
      expect(s.totalDe(e.monedaId), 10000);
    });

    test('ingresos, gastos y transferencias', () async {
      await e.movimientos.crear(e.ingreso(50000)); // banco +500
      await e.movimientos.crear(e.gasto(2500)); // efectivo −25
      await e.movimientos.crear(e.gasto(1500)); // efectivo −15
      await e.movimientos
          .crear(e.transferencia(20000, de: e.banco, a: e.efectivo));

      final s = await e.cuentas.saldos(e.libroId);
      expect(s.saldoDe(e.efectivo), 10000 - 2500 - 1500 + 20000);
      expect(s.saldoDe(e.banco), 50000 - 20000);
      expect(s.totalDe(e.monedaId), 10000 + 50000 - 2500 - 1500);
    });

    test('las cuentas fuera del total no suman al total', () async {
      await e.cuentas.editar(e.efectivo, incluirEnTotal: false);
      await e.movimientos.crear(e.ingreso(3000));
      final s = await e.cuentas.saldos(e.libroId);
      expect(s.saldoDe(e.efectivo), 10000);
      expect(s.totalDe(e.monedaId), 3000);
    });

    test('un ajuste negativo corrige el saldo', () async {
      await e.movimientos.crear(
        DatosMovimiento(
          libroId: e.libroId,
          tipo: TipoMovimiento.ajuste,
          fecha: DateTime.utc(2026, 12, 10),
          cuentaId: e.efectivo,
          monto: -700,
        ),
      );
      final s = await e.cuentas.saldos(e.libroId);
      expect(s.saldoDe(e.efectivo), 9300);
    });

    test('observarSaldos emite de nuevo al registrar un movimiento', () async {
      final emisiones = e.cuentas
          .observarSaldos(e.libroId)
          .map((s) => s.totalDe(e.monedaId))
          .take(2)
          .toList();
      await Future<void>.delayed(Duration.zero);
      await e.movimientos.crear(e.gasto(1000));
      expect(await emisiones, [10000, 9000]);
    });
  });

  group('ajuste de saldo', () {
    test('registra la diferencia con signo y no toca el saldo inicial',
        () async {
      await e.movimientos.crear(e.gasto(2500)); // efectivo 100 − 25 = 75

      final subir = await e.movimientos.ajustarSaldo(
        libroId: e.libroId,
        cuentaId: e.efectivo,
        saldoNuevo: 20000,
      );
      expect(subir, 12500);
      expect((await e.cuentas.saldos(e.libroId)).saldoDe(e.efectivo), 20000);

      final bajar = await e.movimientos.ajustarSaldo(
        libroId: e.libroId,
        cuentaId: e.efectivo,
        saldoNuevo: 5000,
      );
      expect(bajar, -15000);
      expect((await e.cuentas.saldos(e.libroId)).saldoDe(e.efectivo), 5000);

      expect((await e.cuentas.porId(e.efectivo))!.saldoInicial, 10000);
    });

    test('sin cambio no crea movimiento y no cuenta en la ganancia', () async {
      final igual = await e.movimientos.ajustarSaldo(
        libroId: e.libroId,
        cuentaId: e.efectivo,
        saldoNuevo: 10000,
      );
      expect(igual, 0);
      expect(await e.db.select(e.db.movimientos).get(), isEmpty);

      await e.movimientos.ajustarSaldo(
        libroId: e.libroId,
        cuentaId: e.efectivo,
        saldoNuevo: 30000,
      );
      final r = await e.movimientos.resumen(
        e.libroId,
        desde: DateTime.utc(2000),
        hasta: DateTime.utc(2100),
      );
      expect(r.ingresos, 0);
      expect(r.gananciaNeta, 0);
    });
  });

  group('resumen del período', () {
    test('ganancia neta del mes, sin transferencias ni otros meses', () async {
      await e.movimientos.crear(e.ingreso(80000));
      await e.movimientos.crear(e.gasto(12000));
      await e.movimientos
          .crear(e.transferencia(5000, de: e.banco, a: e.efectivo));
      await e.movimientos
          .crear(e.gasto(99999, fecha: DateTime.utc(2026, 11, 30)));

      final r = await e.movimientos.resumen(
        e.libroId,
        desde: DateTime.utc(2026, 12),
        hasta: DateTime.utc(2027),
      );
      expect(r.ingresos, 80000);
      expect(r.gastos, 12000);
      expect(r.gananciaNeta, 68000);
    });
  });

  group('movimientos', () {
    test('editar cambia el saldo', () async {
      final id = await e.movimientos.crear(e.gasto(1000));
      await e.movimientos.editar(id, e.gasto(4000, cuenta: e.banco));
      final s = await e.cuentas.saldos(e.libroId);
      expect(s.saldoDe(e.efectivo), 10000);
      expect(s.saldoDe(e.banco), -4000);
    });

    test('eliminar es lógico y deja de contar', () async {
      final id = await e.movimientos.crear(e.gasto(1000));
      await e.movimientos.eliminar(id);

      expect(await e.movimientos.porId(id), isNull);
      final fila = await (e.db.select(e.db.movimientos)
            ..where((m) => m.id.equals(id)))
          .getSingle();
      expect(fila.eliminadoEn, isNotNull);
      expect((await e.cuentas.saldos(e.libroId)).saldoDe(e.efectivo), 10000);
    });

    test('dividido: guarda partes y descuenta el total', () async {
      final id = await e.movimientos.crear(
        e.gasto(
          3000,
          partes: [
            DatosParte(categoriaId: e.comida, monto: 2000),
            DatosParte(categoriaId: e.transporte, monto: 1000),
          ],
        ),
      );
      final mov = await e.movimientos.porId(id);
      expect(mov!.dividido, isTrue);
      expect(mov.categoriaId, isNull);
      final partes = await e.movimientos.partesDe(id);
      expect(partes.map((p) => p.monto), unorderedEquals([2000, 1000]));
      expect((await e.cuentas.saldos(e.libroId)).saldoDe(e.efectivo), 7000);
    });

    test('al editar un dividido se reemplazan las partes', () async {
      final id = await e.movimientos.crear(
        e.gasto(
          3000,
          partes: [
            DatosParte(categoriaId: e.comida, monto: 2000),
            DatosParte(categoriaId: e.transporte, monto: 1000),
          ],
        ),
      );
      await e.movimientos.editar(id, e.gasto(3000, categoria: e.comida));
      expect(await e.movimientos.partesDe(id), isEmpty);
      expect((await e.movimientos.porId(id))!.dividido, isFalse);
    });

    test('rechaza categoría de otro tipo', () async {
      expect(
        () => e.movimientos.crear(e.gasto(100, categoria: e.sueldo)),
        incumple(MotivoInvalido.categoriaDeOtroTipo),
      );
    });

    test('rechaza cuenta inexistente', () async {
      expect(
        () => e.movimientos.crear(e.gasto(100, cuenta: 'no-existe')),
        incumple(MotivoInvalido.referenciaNoEncontrada),
      );
    });

    test('la base rechaza montos inválidos aunque se salte el repositorio',
        () async {
      expect(
        () => e.db.into(e.db.movimientos).insert(
              MovimientosCompanion.insert(
                id: 'x',
                creadoEn: 0,
                actualizadoEn: 0,
                libroId: e.libroId,
                tipo: TipoMovimiento.gasto,
                fecha: 0,
                cuentaId: e.efectivo,
                monto: -5,
              ),
            ),
        throwsA(anything),
      );
    });
  });

  group('archivar en vez de borrar (regla 4)', () {
    test('cuenta sin movimientos se elimina; con movimientos se archiva',
        () async {
      final vacia = await e.cuentas.crear(
        libroId: e.libroId,
        monedaId: e.monedaId,
        nombre: 'Vacía',
        tipo: TipoCuenta.otro,
      );
      expect(await e.cuentas.eliminar(vacia), ResultadoBorrado.eliminado);
      expect(await e.cuentas.porId(vacia), isNull);

      await e.movimientos.crear(e.gasto(100));
      expect(await e.cuentas.eliminar(e.efectivo), ResultadoBorrado.archivado);
      final archivada = await e.cuentas.porId(e.efectivo);
      expect(archivada!.archivada, isTrue);
      final activas = await e.cuentas.observar(e.libroId).first;
      expect(activas.map((c) => c.id), isNot(contains(e.efectivo)));
    });

    test('categoría usada solo en una parte también se archiva', () async {
      await e.movimientos.crear(
        e.gasto(
          3000,
          partes: [
            DatosParte(categoriaId: e.comida, monto: 2000),
            DatosParte(categoriaId: e.transporte, monto: 1000),
          ],
        ),
      );
      expect(
        await e.categorias.eliminar(e.transporte),
        ResultadoBorrado.archivado,
      );
    });

    test('categoría con subcategorías se archiva', () async {
      await e.categorias.crear(
        libroId: e.libroId,
        tipo: TipoCategoria.gasto,
        nombre: 'Mercado',
        padreId: e.comida,
      );
      expect(await e.categorias.eliminar(e.comida), ResultadoBorrado.archivado);
    });
  });

  group('subcategorías', () {
    test('un solo nivel y del mismo tipo', () async {
      final mercado = await e.categorias.crear(
        libroId: e.libroId,
        tipo: TipoCategoria.gasto,
        nombre: 'Mercado',
        padreId: e.comida,
      );
      expect(
        () => e.categorias.crear(
          libroId: e.libroId,
          tipo: TipoCategoria.gasto,
          nombre: 'Frutas',
          padreId: mercado,
        ),
        incumple(MotivoInvalido.subcategoriaDeSubcategoria),
      );
      expect(
        () => e.categorias.crear(
          libroId: e.libroId,
          tipo: TipoCategoria.ingreso,
          nombre: 'Bono',
          padreId: e.comida,
        ),
        incumple(MotivoInvalido.categoriaDeOtroTipo),
      );
    });
  });
}
