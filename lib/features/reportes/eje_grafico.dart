import 'dart:math' as math;

import 'package:intl/intl.dart';

/// Paso "redondo" para el eje Y (1, 2, 2,5 o 5 × 10ⁿ) con unas [lineas]
/// divisiones hasta [maximo]. Solo para dibujar.
double pasoEje(double maximo, {int lineas = 4}) {
  if (maximo <= 0) return 1;
  final bruto = maximo / lineas;
  final potencia =
      math.pow(10, (math.log(bruto) / math.ln10).floor()).toDouble();
  for (final factor in const [1, 2, 2.5, 5, 10]) {
    if (bruto <= factor * potencia) return factor * potencia;
  }
  return 10 * potencia;
}

/// Etiqueta corta para el eje: "800", "1,5k", "12k", "2,5M" (como mucho un
/// decimal y sin ceros sobrantes). [valor] en unidades de la moneda.
String etiquetaEje(double valor, String locale) {
  final abs = valor.abs();
  final (divisor, sufijo) = switch (abs) {
    >= 1e6 => (1e6, 'M'),
    >= 1e3 => (1e3, 'k'),
    _ => (1.0, ''),
  };
  final numero = NumberFormat('#,##0.#', locale).format(valor / divisor);
  return '$numero$sufijo';
}
