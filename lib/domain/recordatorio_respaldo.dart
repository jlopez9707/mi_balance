/// Modo de almacenamiento (RF-16). Se guarda por `name`: no renombrar.
enum ModoAlmacenamiento {
  /// Solo en el teléfono, sin recordatorios (por defecto).
  soloLocal,

  /// En el teléfono + respaldos: se recuerda hacer uno cada semana.
  conRespaldo,
}

/// Cada cuánto se recuerda respaldar en [ModoAlmacenamiento.conRespaldo].
const frecuenciaRespaldo = Duration(days: 7);

/// "Más tarde" pospone el recordatorio este tiempo.
const posponerRespaldo = Duration(days: 1);

class EstadoRespaldo {
  const EstadoRespaldo({
    this.modo = ModoAlmacenamiento.soloLocal,
    this.ultimo,
    this.pospuestoHasta,
  });

  final ModoAlmacenamiento modo;
  final DateTime? ultimo;
  final DateTime? pospuestoHasta;

  /// ¿Mostrar el recordatorio en Inicio?
  bool debeRecordar(DateTime ahora) {
    if (modo != ModoAlmacenamiento.conRespaldo) return false;
    final pospuesto = pospuestoHasta;
    if (pospuesto != null && ahora.isBefore(pospuesto)) return false;
    final u = ultimo;
    return u == null || ahora.difference(u) >= frecuenciaRespaldo;
  }

  /// Días desde el último respaldo (`null` si nunca se hizo).
  int? diasDesdeUltimo(DateTime ahora) =>
      ultimo == null ? null : ahora.difference(ultimo!).inDays;
}
