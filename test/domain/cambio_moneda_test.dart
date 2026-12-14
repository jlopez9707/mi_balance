import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/cambio_moneda.dart';
import 'package:mi_balance/domain/reglas.dart';

void main() {
  test('mismos decimales: el monto no cambia', () {
    expect(reescalarMonto(12345, 2, 2), 12345);
  });

  test('más decimales: se conserva el número', () {
    expect(reescalarMonto(1000, 0, 2), 100000); // 1.000 → 1.000,00
    expect(reescalarMonto(-25, 0, 2), -2500);
  });

  test('menos decimales: redondea a la mitad alejándose de cero', () {
    expect(reescalarMonto(1049, 2, 0), 10); // 10,49 → 10
    expect(reescalarMonto(1050, 2, 0), 11); // 10,50 → 11
    expect(reescalarMonto(-1050, 2, 0), -11);
    expect(reescalarMonto(40, 2, 0), 0);
  });

  test('las partes siguen sumando el total reescalado', () {
    // 10,50 = 3,50 + 3,50 + 3,50 → 11 (cada parte redondea a 4: sobra −1).
    final total = reescalarMonto(1050, 2, 0);
    final partes = reescalarPartes([350, 350, 350], total, 2, 0);
    expect(partes.fold<int>(0, (s, p) => s + p), total);
    expect(partes, [3, 4, 4]);
  });

  test('un monto que quedaría en cero no es válido', () {
    expect(
      () => validarMontoReescalado(40, 0),
      throwsA(isA<ReglaIncumplida>()),
    );
    validarMontoReescalado(0, 0); // un saldo inicial en 0 sí
  });
}
