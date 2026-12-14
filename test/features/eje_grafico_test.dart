import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/features/reportes/eje_grafico.dart';

void main() {
  test('paso redondo del eje', () {
    expect(pasoEje(100), 25);
    expect(pasoEje(4500), 2000); // 1125 → 2000 (0, 2k, 4k, 6k)
    expect(pasoEje(12000), 5000);
    expect(pasoEje(38000), 10000);
    expect(pasoEje(0), 1);
  });

  test('etiquetas cortas', () {
    expect(etiquetaEje(0, 'es'), '0');
    expect(etiquetaEje(800, 'es'), '800');
    expect(etiquetaEje(1500, 'es'), '1,5k');
    expect(etiquetaEje(12000, 'es'), '12k');
    expect(etiquetaEje(2500000, 'es'), '2,5M');
    expect(etiquetaEje(2500000, 'en'), '2.5M');
  });
}
