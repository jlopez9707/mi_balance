import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/utils/dinero_entrada.dart';

void main() {
  test('acepta coma o punto como decimal', () {
    expect(parsearMontoEscrito('12,5', 2), 1250);
    expect(parsearMontoEscrito('12.5', 2), 1250);
    expect(parsearMontoEscrito(' 300 ', 2), 30000);
    expect(parsearMontoEscrito('-40,25', 2), -4025);
    expect(parsearMontoEscrito('1500', 0), 1500);
  });

  test('rechaza separadores de miles y textos inválidos', () {
    expect(parsearMontoEscrito('1.234,56', 2), isNull);
    expect(parsearMontoEscrito('12,345', 2), isNull);
    expect(parsearMontoEscrito('abc', 2), isNull);
    expect(parsearMontoEscrito('', 2), isNull);
    expect(parsearMontoEscrito('2,5', 0), isNull);
  });
}
