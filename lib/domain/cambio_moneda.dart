/// Cambiar la moneda de una cuenta **no aplica tasas**: el número se conserva
/// (100 Bs. → 100 $). Como los montos se guardan en unidad mínima, si las
/// monedas tienen distintos decimales hay que reescalarlos.
library;

import 'reglas.dart';

/// [monto] en unidad mínima de una moneda con [decimalesOrigen] decimales,
/// expresado con [decimalesDestino] (mismo número visible). Al quitar
/// decimales redondea a la mitad alejándose de cero (1,50 → 2; −1,50 → −2).
int reescalarMonto(int monto, int decimalesOrigen, int decimalesDestino) {
  final diferencia = decimalesDestino - decimalesOrigen;
  if (diferencia == 0) return monto;
  if (diferencia > 0) return monto * _potencia10(diferencia);
  final divisor = _potencia10(-diferencia);
  final absoluto = monto.abs();
  final redondeado = (absoluto + divisor ~/ 2) ~/ divisor;
  return monto < 0 ? -redondeado : redondeado;
}

/// Reescala las partes de un movimiento dividido para que sigan sumando
/// [totalNuevo] (el total ya reescalado): el redondeo sobrante se le
/// suma o resta a la parte más grande.
List<int> reescalarPartes(
  List<int> partes,
  int totalNuevo,
  int decimalesOrigen,
  int decimalesDestino,
) {
  final nuevas = [
    for (final p in partes)
      reescalarMonto(p, decimalesOrigen, decimalesDestino),
  ];
  if (nuevas.isEmpty) return nuevas;
  final sobra = totalNuevo - nuevas.fold<int>(0, (s, p) => s + p);
  var mayor = 0;
  for (var i = 1; i < nuevas.length; i++) {
    if (nuevas[i] > nuevas[mayor]) mayor = i;
  }
  nuevas[mayor] += sobra;
  return nuevas;
}

/// Verifica que un monto reescalado siga siendo válido: dentro del máximo y
/// sin quedar en cero (un movimiento de 0,40 no cabe en una moneda sin
/// decimales).
void validarMontoReescalado(int original, int nuevo) {
  validarTamanoMonto(nuevo);
  if (original != 0 && nuevo == 0) {
    throw const ReglaIncumplida(MotivoInvalido.montoMenorQueUnidad);
  }
}

int _potencia10(int n) {
  var r = 1;
  for (var i = 0; i < n; i++) {
    r *= 10;
  }
  return r;
}
