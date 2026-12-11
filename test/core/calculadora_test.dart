import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/utils/calculadora.dart';

void main() {
  group('evaluarExpresion', () {
    test('números simples', () {
      expect(evaluarExpresion('12', 2), 1200);
      expect(evaluarExpresion('12.5', 2), 1250);
      expect(evaluarExpresion('.5', 2), 50);
      expect(evaluarExpresion('1500', 0), 1500);
    });

    test('suma y resta exactas', () {
      expect(evaluarExpresion('120+35.5', 2), 15550);
      expect(evaluarExpresion('0.1+0.2', 2), 30); // sin errores de double
      expect(evaluarExpresion('100−30.25', 2), 6975);
      expect(evaluarExpresion('10-20', 2), -1000);
    });

    test('precedencia de × y ÷', () {
      expect(evaluarExpresion('2+3×4', 2), 1400);
      expect(evaluarExpresion('20÷4+1', 2), 600);
      expect(evaluarExpresion('3*2.5', 2), 750);
      expect(evaluarExpresion('10/4', 2), 250);
    });

    test('redondea a la unidad mínima', () {
      expect(evaluarExpresion('10÷3', 2), 333);
      expect(evaluarExpresion('20÷3', 2), 667);
      expect(evaluarExpresion('0.125', 2), 13);
      expect(evaluarExpresion('10÷4', 0), 3); // 2,5 → 3
      expect(evaluarExpresion('1−1.125', 2), -13);
    });

    test('operador final se ignora; inválidos devuelven null', () {
      expect(evaluarExpresion('12+', 2), 1200);
      expect(evaluarExpresion('', 2), isNull);
      expect(evaluarExpresion('+5', 2), isNull);
      expect(evaluarExpresion('5÷0', 2), isNull);
      expect(evaluarExpresion('1..2', 2), isNull);
    });
  });

  group('aplicarTecla', () {
    String teclear(String teclas, {int decimales = 2}) {
      var e = '';
      for (final t in teclas.split(' ')) {
        e = aplicarTecla(e, t, decimales);
      }
      return e;
    }

    test('escribe números y operaciones', () {
      expect(teclear('1 2 0 + 3 5 . 5'), '120+35.5');
    });

    test('limita decimales según la moneda', () {
      expect(teclear('1 . 2 3 4'), '1.23');
      expect(teclear('1 . 5', decimales: 0), '15');
    });

    test('un operador seguido de otro lo reemplaza', () {
      expect(teclear('5 + ×'), '5×');
      expect(teclear('+'), '');
    });

    test('punto al inicio agrega cero; un solo punto por número', () {
      expect(teclear('. 5'), '0.5');
      expect(teclear('1 . . 2'), '1.2');
      expect(teclear('1 . 2 + . 5'), '1.2+0.5');
    });

    test('borrar y limpiar', () {
      expect(teclear('1 2 3 ⌫'), '12');
      expect(teclear('1 2 3 C'), '');
    });

    test('sin ceros a la izquierda', () {
      expect(teclear('0 0 7'), '7');
    });
  });

  test('expresionDesdeMonto', () {
    expect(expresionDesdeMonto(1250, 2), '12.5');
    expect(expresionDesdeMonto(1200, 2), '12');
    expect(expresionDesdeMonto(5, 2), '0.05');
    expect(expresionDesdeMonto(1500, 0), '1500');
    for (final m in [1, 99, 1250, 123456]) {
      expect(evaluarExpresion(expresionDesdeMonto(m, 2), 2), m);
    }
  });
}
