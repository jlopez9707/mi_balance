/// Calculadora del campo de monto (RF-19).
///
/// Las expresiones usan dígitos, '.' como separador decimal interno y los
/// operadores `+ − × ÷` (también se aceptan `- * /`). El cálculo es exacto con
/// fracciones de enteros (nunca `double`) y el resultado se redondea a la
/// unidad mínima de la moneda (mitad hacia arriba, alejándose de cero).
library;

const operadores = {'+', '−', '×', '÷'};

class _Fraccion {
  _Fraccion(BigInt n, BigInt d)
      : n = d.isNegative ? -n : n,
        d = d.abs();

  final BigInt n;
  final BigInt d;

  _Fraccion operator +(_Fraccion o) => _Fraccion(n * o.d + o.n * d, d * o.d);
  _Fraccion operator -(_Fraccion o) => _Fraccion(n * o.d - o.n * d, d * o.d);
  _Fraccion operator *(_Fraccion o) => _Fraccion(n * o.n, d * o.d);
  _Fraccion operator /(_Fraccion o) => _Fraccion(n * o.d, d * o.n);
}

_Fraccion? _numero(String texto) {
  final m = RegExp(r'^(\d*)(?:\.(\d*))?$').firstMatch(texto);
  if (m == null) return null;
  final entera = m.group(1)!;
  final decimal = m.group(2) ?? '';
  if (entera.isEmpty && decimal.isEmpty) return null;
  return _Fraccion(
    BigInt.parse('${entera.isEmpty ? '0' : entera}$decimal'),
    BigInt.from(10).pow(decimal.length),
  );
}

String _normalizar(String expr) => expr
    .replaceAll('-', '−')
    .replaceAll('*', '×')
    .replaceAll('/', '÷')
    .replaceAll(' ', '');

/// Separa números y operadores. Un operador al final se ignora ("12+" = 12).
List<String>? _tokens(String expr) {
  final tokens = <String>[];
  var actual = StringBuffer();
  for (final c in _normalizar(expr).split('')) {
    if (operadores.contains(c)) {
      if (actual.isEmpty) return null; // operador sin número antes
      tokens
        ..add(actual.toString())
        ..add(c);
      actual = StringBuffer();
    } else {
      actual.write(c);
    }
  }
  if (actual.isNotEmpty) {
    tokens.add(actual.toString());
  } else if (tokens.isNotEmpty) {
    tokens.removeLast();
  }
  return tokens;
}

/// Evalúa [expr] y devuelve el resultado en unidad mínima con [decimales].
/// `null` si la expresión es inválida o divide entre cero.
int? evaluarExpresion(String expr, int decimales) {
  final tokens = _tokens(expr);
  if (tokens == null || tokens.isEmpty) return null;

  // Primero × y ÷, luego + y −.
  final terminos = <_Fraccion>[];
  final sumas = <String>[];
  var acumulado = _numero(tokens.first);
  if (acumulado == null) return null;
  for (var i = 1; i < tokens.length; i += 2) {
    final op = tokens[i];
    final valor = _numero(tokens[i + 1]);
    if (valor == null) return null;
    switch (op) {
      case '×':
        acumulado = acumulado! * valor;
      case '÷':
        if (valor.n == BigInt.zero) return null;
        acumulado = acumulado! / valor;
      default:
        terminos.add(acumulado!);
        sumas.add(op);
        acumulado = valor;
    }
  }
  terminos.add(acumulado!);

  var total = terminos.first;
  for (var i = 0; i < sumas.length; i++) {
    total = sumas[i] == '+' ? total + terminos[i + 1] : total - terminos[i + 1];
  }

  // Redondeo a la unidad mínima: mitad alejándose de cero.
  final escalado = total.n * BigInt.from(10).pow(decimales);
  final negativo =
      escalado.isNegative != total.d.isNegative && escalado != BigInt.zero;
  final absN = escalado.abs();
  final cociente = absN ~/ total.d;
  final resto = absN.remainder(total.d);
  final redondeado =
      resto * BigInt.two >= total.d ? cociente + BigInt.one : cociente;
  final resultado = negativo ? -redondeado : redondeado;
  return resultado.isValidInt ? resultado.toInt() : null;
}

/// ¿La expresión tiene alguna operación pendiente de mostrar?
bool tieneOperacion(String expr) =>
    _normalizar(expr).split('').any(operadores.contains);

/// Aplica una tecla de la calculadora a la expresión y devuelve la nueva.
/// Teclas: dígitos, '.', operadores, '⌫' (borrar), 'C' (limpiar).
String aplicarTecla(String expr, String tecla, int decimales) {
  if (tecla == 'C') return '';
  if (tecla == '⌫') {
    return expr.isEmpty ? expr : expr.substring(0, expr.length - 1);
  }

  final ultimo = expr.isEmpty ? '' : expr[expr.length - 1];
  final numeroActual = expr.split(RegExp('[+−×÷]')).last;

  if (operadores.contains(tecla)) {
    if (expr.isEmpty) return expr;
    if (operadores.contains(ultimo)) {
      return expr.substring(0, expr.length - 1) + tecla;
    }
    return expr + tecla;
  }

  if (tecla == '.') {
    if (decimales == 0 || numeroActual.contains('.')) return expr;
    return numeroActual.isEmpty ? '${expr}0.' : '$expr.';
  }

  // Dígito
  if (numeroActual.contains('.') &&
      numeroActual.split('.').last.length >= decimales) {
    return expr;
  }
  if (numeroActual == '0') {
    return expr.substring(0, expr.length - 1) + tecla;
  }
  if (numeroActual.replaceAll('.', '').length >= 12) return expr;
  return expr + tecla;
}

/// Texto editable a partir de un monto guardado (1250, 2 dec → "12.5").
String expresionDesdeMonto(int monto, int decimales) {
  if (decimales == 0) return monto.toString();
  final s = monto.abs().toString().padLeft(decimales + 1, '0');
  final entera = s.substring(0, s.length - decimales);
  var decimal =
      s.substring(s.length - decimales).replaceFirst(RegExp(r'0+$'), '');
  final texto = decimal.isEmpty ? entera : '$entera.$decimal';
  return monto < 0 ? '−$texto' : texto;
}
