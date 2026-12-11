import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/recordatorio_respaldo.dart';

void main() {
  final ahora = DateTime(2026, 12, 15, 12);

  test('solo local nunca recuerda', () {
    expect(const EstadoRespaldo().debeRecordar(ahora), isFalse);
  });

  test('con respaldo: recuerda si nunca se hizo o pasó una semana', () {
    const modo = ModoAlmacenamiento.conRespaldo;
    expect(const EstadoRespaldo(modo: modo).debeRecordar(ahora), isTrue);
    expect(
      EstadoRespaldo(modo: modo, ultimo: DateTime(2026, 12, 9, 12))
          .debeRecordar(ahora),
      isFalse,
    );
    expect(
      EstadoRespaldo(modo: modo, ultimo: DateTime(2026, 12, 8, 12))
          .debeRecordar(ahora),
      isTrue,
    );
  });

  test('"más tarde" pospone hasta la fecha indicada', () {
    final estado = EstadoRespaldo(
      modo: ModoAlmacenamiento.conRespaldo,
      pospuestoHasta: DateTime(2026, 12, 16, 12),
    );
    expect(estado.debeRecordar(ahora), isFalse);
    expect(estado.debeRecordar(DateTime(2026, 12, 16, 12)), isTrue);
  });

  test('días desde el último respaldo', () {
    expect(const EstadoRespaldo().diasDesdeUltimo(ahora), isNull);
    expect(
      EstadoRespaldo(ultimo: DateTime(2026, 12, 6, 13)).diasDesdeUltimo(ahora),
      8,
    );
  });
}
