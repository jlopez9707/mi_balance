import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/utils/dinero.dart';
import 'package:mi_balance/domain/enums.dart';

void main() {
  const bs = FormatoMoneda(simbolo: 'Bs.');
  const usd = FormatoMoneda(
    simbolo: r'$',
    separadorMiles: ',',
    separadorDecimal: '.',
  );
  const sinDecimales = FormatoMoneda(
    simbolo: 'COP',
    decimales: 0,
    posicionSimbolo: PosicionSimbolo.despues,
  );

  group('formatearMonto', () {
    test('formato venezolano', () {
      expect(formatearMonto(123456, bs), 'Bs. 1.234,56');
      expect(formatearMonto(5, bs), 'Bs. 0,05');
      expect(formatearMonto(0, bs), 'Bs. 0,00');
      expect(formatearMonto(100000000, bs), 'Bs. 1.000.000,00');
    });

    test('negativos', () {
      expect(formatearMonto(-1250, bs), '-Bs. 12,50');
    });

    test('otros formatos', () {
      expect(formatearMonto(123456, usd), r'$ 1,234.56');
      expect(formatearMonto(1500000, sinDecimales), '1.500.000 COP');
      expect(formatearMonto(1250, bs, conSimbolo: false), '12,50');
    });
  });

  group('parsearMonto', () {
    test('textos válidos', () {
      expect(parsearMonto('12,50', bs), 1250);
      expect(parsearMonto('1.234,5', bs), 123450);
      expect(parsearMonto('Bs. 1.234,56', bs), 123456);
      expect(parsearMonto('7', bs), 700);
      expect(parsearMonto(',5', bs), 50);
      expect(parsearMonto('-3,10', bs), -310);
      expect(parsearMonto('1,234.56', usd), 123456);
      expect(parsearMonto('1.500.000', sinDecimales), 1500000);
    });

    test('textos inválidos', () {
      expect(parsearMonto('', bs), isNull);
      expect(parsearMonto('abc', bs), isNull);
      expect(parsearMonto('1,234', bs), isNull); // 3 decimales
      expect(parsearMonto('5,5', sinDecimales), isNull);
    });

    test('ida y vuelta', () {
      for (final m in [0, 1, 99, 100, 123456789, -42]) {
        expect(parsearMonto(formatearMonto(m, bs), bs), m);
      }
    });
  });
}
