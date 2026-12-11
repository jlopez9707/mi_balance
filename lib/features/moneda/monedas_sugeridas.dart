import '../../l10n/app_localizations.dart';

/// Monedas sugeridas en el asistente. El formato de números (separadores) se
/// elige aparte.
class MonedaSugerida {
  const MonedaSugerida(this.codigo, this.simbolo, {this.decimales = 2});

  final String codigo;
  final String simbolo;
  final int decimales;

  String nombre(AppLocalizations t) => switch (codigo) {
        'VES' => t.monedaVES,
        'USD' => t.monedaUSD,
        'EUR' => t.monedaEUR,
        'COP' => t.monedaCOP,
        'USDT' => t.monedaUSDT,
        'BRL' => t.monedaBRL,
        'CUP' => t.monedaCUP,
        'MXN' => t.monedaMXN,
        'ARS' => t.monedaARS,
        'CLP' => t.monedaCLP,
        'PEN' => t.monedaPEN,
        _ => codigo,
      };
}

const monedasSugeridas = [
  MonedaSugerida('VES', 'Bs.'),
  MonedaSugerida('USD', r'$'),
  MonedaSugerida('USDT', 'USDT'),
  MonedaSugerida('EUR', '€'),
  MonedaSugerida('COP', r'$', decimales: 0),
  MonedaSugerida('BRL', r'R$'),
  MonedaSugerida('CUP', r'$'),
  MonedaSugerida('MXN', r'$'),
  MonedaSugerida('ARS', r'$'),
  MonedaSugerida('CLP', r'$', decimales: 0),
  MonedaSugerida('PEN', 'S/'),
];

/// Separadores de miles / decimales.
enum FormatoNumero {
  puntoComa('.', ','),
  comaPunto(',', '.');

  const FormatoNumero(this.miles, this.decimal);

  final String miles;
  final String decimal;

  static FormatoNumero desde(String separadorDecimal) =>
      separadorDecimal == '.' ? comaPunto : puntoComa;
}
