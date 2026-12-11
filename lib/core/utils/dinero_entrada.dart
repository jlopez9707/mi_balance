import 'dinero.dart';

/// Lee lo que el usuario teclea en un campo de monto. Acepta "," o "." como
/// separador decimal (el teclado numérico de Android puede dar cualquiera de
/// los dos) y no admite separadores de miles, para que "12.5" nunca se lea
/// como 125.
int? parsearMontoEscrito(String texto, int decimales) {
  final t = texto.trim().replaceAll(',', '.');
  if (t.isEmpty) return null;
  return parsearMonto(
    t,
    FormatoMoneda(
      simbolo: '',
      decimales: decimales,
      separadorMiles: '',
      separadorDecimal: '.',
    ),
  );
}
