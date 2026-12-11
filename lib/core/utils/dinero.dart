import '../../domain/enums.dart';

/// Cómo se muestra un monto de una moneda.
/// Los montos son siempre `int` en unidad mínima (12,50 → 1250); nunca `double`.
class FormatoMoneda {
  const FormatoMoneda({
    required this.simbolo,
    this.decimales = 2,
    this.posicionSimbolo = PosicionSimbolo.antes,
    this.separadorMiles = '.',
    this.separadorDecimal = ',',
  });

  final String simbolo;
  final int decimales;
  final PosicionSimbolo posicionSimbolo;
  final String separadorMiles;
  final String separadorDecimal;
}

/// 123456 con 2 decimales, símbolo "Bs." antes → "Bs. 1.234,56".
String formatearMonto(int monto, FormatoMoneda f, {bool conSimbolo = true}) {
  final negativo = monto < 0;
  final digitos = monto.abs().toString().padLeft(f.decimales + 1, '0');
  final corte = digitos.length - f.decimales;
  final entera = digitos.substring(0, corte);

  final buf = StringBuffer();
  for (var i = 0; i < entera.length; i++) {
    if (i > 0 && (entera.length - i) % 3 == 0) buf.write(f.separadorMiles);
    buf.write(entera[i]);
  }
  var texto = buf.toString();
  if (f.decimales > 0) {
    texto = '$texto${f.separadorDecimal}${digitos.substring(corte)}';
  }
  if (conSimbolo && f.simbolo.isNotEmpty) {
    texto = f.posicionSimbolo == PosicionSimbolo.antes
        ? '${f.simbolo} $texto'
        : '$texto ${f.simbolo}';
  }
  return negativo ? '-$texto' : texto;
}

/// "1.234,5" → 123450 (con 2 decimales). Devuelve `null` si el texto no es un
/// monto válido o tiene más decimales de los que admite la moneda.
int? parsearMonto(String texto, FormatoMoneda f) {
  var t = texto;
  if (f.simbolo.isNotEmpty) t = t.replaceAll(f.simbolo, '');
  t = t.replaceAll(RegExp(r'\s'), '');
  if (f.separadorMiles.isNotEmpty) t = t.replaceAll(f.separadorMiles, '');
  t = t.replaceAll(f.separadorDecimal, '.');

  final m = RegExp(r'^(-?)(\d*)(?:\.(\d*))?$').firstMatch(t);
  if (m == null) return null;
  final entera = m.group(2)!;
  final decimal = m.group(3) ?? '';
  if (entera.isEmpty && decimal.isEmpty) return null;
  if (decimal.length > f.decimales) return null;

  final valor = int.tryParse(
    '${entera.isEmpty ? '0' : entera}${decimal.padRight(f.decimales, '0')}',
  );
  if (valor == null) return null;
  return m.group(1) == '-' ? -valor : valor;
}
