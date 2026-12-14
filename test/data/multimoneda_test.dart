import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/filtro_movimientos.dart';
import 'package:mi_balance/domain/reglas.dart';

import 'helpers.dart';

/// Escenario con una cuenta en dólares además de las de bolívares.
class ConDolares {
  ConDolares(this.e, this.usd, this.cuentaUsd);

  final Escenario e;
  final String usd;
  final String cuentaUsd;

  static Future<ConDolares> crear() async {
    final e = await Escenario.crear();
    final usd = await e.libros.crearMoneda(
      codigo: 'USD',
      nombre: 'Dólar',
      simbolo: r'$',
    );
    final cuenta = await e.cuentas.crear(
      libroId: e.libroId,
      monedaId: usd,
      nombre: 'Zelle',
      tipo: TipoCuenta.billeteraDigital,
      saldoInicial: 5000,
    );
    return ConDolares(e, usd, cuenta);
  }
}

Matcher regla(MotivoInvalido motivo) => throwsA(
      isA<ReglaIncumplida>().having((r) => r.motivo, 'motivo', motivo),
    );

void main() {
  late ConDolares d;
  late Escenario e;

  setUp(() async {
    d = await ConDolares.crear();
    e = d.e;
  });
  tearDown(() => e.db.close());

  test('el saldo total va por moneda, con la principal primero', () async {
    await e.movimientos.crear(e.gasto(1000, cuenta: d.cuentaUsd));
    final s = await e.cuentas.saldos(e.libroId);
    expect(s.totalesPorMoneda(primero: e.monedaId), {
      e.monedaId: 10000,
      d.usd: 4000,
    });
    expect(s.totalesPorMoneda(primero: e.monedaId).keys.first, e.monedaId);
    expect(s.totalDe(d.usd), 4000);
  });

  test('no se transfiere entre cuentas de monedas distintas', () async {
    expect(
      () => e.movimientos
          .crear(e.transferencia(100, de: e.efectivo, a: d.cuentaUsd)),
      regla(MotivoInvalido.transferenciaOtraMoneda),
    );
    // Entre cuentas de la misma moneda, sí.
    await e.movimientos.crear(e.transferencia(100, de: e.efectivo, a: e.banco));
  });

  test('cambiar la moneda conserva los números (sin tasas)', () async {
    await e.movimientos.crear(e.gasto(1250));
    await e.cuentas.cambiarMoneda(e.efectivo, d.usd);
    final efectivo = await e.cuentas.porId(e.efectivo);
    expect(efectivo!.monedaId, d.usd);
    expect(efectivo.saldoInicial, 10000);
    final s = await e.cuentas.saldos(e.libroId);
    expect(s.saldoDe(e.efectivo), 10000 - 1250);
  });

  test('a una moneda con menos decimales: redondea y las partes suman',
      () async {
    final clp = await e.libros.crearMoneda(
      codigo: 'CLP',
      nombre: 'Peso chileno',
      simbolo: r'$',
      decimales: 0,
    );
    await e.movimientos.crear(e.gasto(1050)); // 10,50 → 11
    await e.movimientos.crear(
      e.gasto(
        1050,
        partes: [
          DatosParte(categoriaId: e.comida, monto: 525),
          DatosParte(categoriaId: e.transporte, monto: 525),
        ],
      ),
    );
    await e.cuentas.cambiarMoneda(e.efectivo, clp);

    final s = await e.cuentas.saldos(e.libroId);
    expect(s.saldoDe(e.efectivo), 100 - 11 - 11);
    final movs = await e.db.select(e.db.movimientos).get();
    final dividido = movs.firstWhere((m) => m.dividido);
    final partes = await e.movimientos.partesDe(dividido.id);
    expect(partes.fold<int>(0, (t, p) => t + p.monto), dividido.monto);

    // De vuelta a 2 decimales: 89 → 89,00.
    await e.cuentas.cambiarMoneda(e.efectivo, e.monedaId);
    final s2 = await e.cuentas.saldos(e.libroId);
    expect(s2.saldoDe(e.efectivo), 7800);
  });

  test('si un monto quedaría en cero, no cambia nada', () async {
    final clp = await e.libros.crearMoneda(
      codigo: 'CLP',
      nombre: 'Peso chileno',
      simbolo: r'$',
      decimales: 0,
    );
    await e.movimientos.crear(e.gasto(40)); // 0,40 → 0
    expect(
      () => e.cuentas.cambiarMoneda(e.efectivo, clp),
      regla(MotivoInvalido.montoMenorQueUnidad),
    );
    final efectivo = await e.cuentas.porId(e.efectivo);
    expect(efectivo!.monedaId, e.monedaId);
    expect(efectivo.saldoInicial, 10000);
  });

  test('con transferencias la moneda no se cambia', () async {
    await e.movimientos.crear(e.transferencia(100, de: e.banco, a: e.efectivo));
    expect(
      () => e.cuentas.cambiarMoneda(e.efectivo, d.usd),
      regla(MotivoInvalido.monedaConTransferencias),
    );
    expect(
      () => e.cuentas.cambiarMoneda(e.banco, d.usd),
      regla(MotivoInvalido.monedaConTransferencias),
    );
  });

  test('resumen, totales y filtro separados por moneda', () async {
    await e.movimientos.crear(e.gasto(300));
    await e.movimientos.crear(e.ingreso(2000));
    await e.movimientos.crear(e.gasto(40, cuenta: d.cuentaUsd));
    final desde = DateTime.utc(2026, 12);
    final hasta = DateTime.utc(2027);

    final ves = await e.movimientos
        .resumen(e.libroId, desde: desde, hasta: hasta, monedaId: e.monedaId);
    expect((ves.ingresos, ves.gastos), (2000, 300));
    final usd = await e.movimientos
        .resumen(e.libroId, desde: desde, hasta: hasta, monedaId: d.usd);
    expect((usd.ingresos, usd.gastos), (0, 40));

    final t = await e.movimientos
        .observarTotales(e.libroId, FiltroMovimientos.vacio)
        .first;
    expect(t.cantidad, 3);
    expect(t.porMoneda[e.monedaId]!.gastos, 300);
    expect(t.porMoneda[d.usd]!.gastos, 40);

    final soloUsd = await e.movimientos
        .observarFiltrados(e.libroId, FiltroMovimientos(monedaId: d.usd))
        .first;
    expect(soloUsd.map((m) => m.monto), [40]);
  });

  test('reportes por categoría y por mes en una moneda', () async {
    await e.movimientos.crear(e.gasto(300));
    await e.movimientos.crear(e.gasto(40, cuenta: d.cuentaUsd));
    final periodo = Periodo.anio(2026);

    final porCategoria = await e.movimientos
        .observarPorCategoria(
          e.libroId,
          tipo: TipoMovimiento.gasto,
          periodo: periodo,
          monedaId: d.usd,
        )
        .first;
    expect([for (final c in porCategoria) c.total], [40]);

    final meses = await e.movimientos
        .observarPorMes(
          e.libroId,
          [Periodo.mes(DateTime(2026, 12))],
          monedaId: e.monedaId,
        )
        .first;
    expect(meses.single.gastos, 300);
  });

  test('una moneda en uso o principal no se elimina', () async {
    expect(
      () => e.libros.eliminarMoneda(d.usd),
      regla(MotivoInvalido.monedaEnUso),
    );
    expect(
      () => e.libros.eliminarMoneda(e.monedaId),
      regla(MotivoInvalido.monedaEnUso),
    );
    final eur =
        await e.libros.crearMoneda(codigo: 'EUR', nombre: 'Euro', simbolo: '€');
    await e.libros.eliminarMoneda(eur);
    expect(await e.libros.moneda(eur), isNull);
  });

  test('cambiar la principal no toca las cuentas', () async {
    await e.libros.fijarMonedaPrincipal(e.libroId, d.usd);
    final libro = await e.libros.libro(e.libroId);
    expect(libro!.monedaPrincipalId, d.usd);
    final efectivo = await e.cuentas.porId(e.efectivo);
    expect(efectivo!.monedaId, e.monedaId);
  });
}
