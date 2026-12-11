import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';

/// Estado de arranque: ¿ya se configuró la app? ¿con qué libro trabaja?
class Sesion {
  const Sesion({
    this.libroActivoId,
    this.bienvenidaVista = false,
    this.guiaPendiente = false,
  });

  final String? libroActivoId;
  final bool bienvenidaVista;

  /// Mostrar la guía del primer movimiento (RF-26).
  final bool guiaPendiente;

  Sesion copyWith({bool? bienvenidaVista, bool? guiaPendiente}) => Sesion(
        libroActivoId: libroActivoId,
        bienvenidaVista: bienvenidaVista ?? this.bienvenidaVista,
        guiaPendiente: guiaPendiente ?? this.guiaPendiente,
      );

  bool get configurada => libroActivoId != null;
}

/// Sesión leída de `ajustes` antes de arrancar (ver `main.dart`).
final sesionInicialProvider = Provider<Sesion>((ref) => const Sesion());

final sesionProvider = NotifierProvider<SesionNotifier, Sesion>(
  SesionNotifier.new,
);

class SesionNotifier extends Notifier<Sesion> {
  @override
  Sesion build() => ref.watch(sesionInicialProvider);

  Future<void> marcarBienvenidaVista() async {
    await ref
        .read(ajustesRepositoryProvider)
        .guardar(ClavesAjustes.onboardingVisto, '1');
    state = state.copyWith(bienvenidaVista: true);
  }

  /// El asistente ya guardó todo (guía incluida); solo cambia la memoria.
  void configuracionCompletada(String libroId) => state = Sesion(
        libroActivoId: libroId,
        bienvenidaVista: true,
        guiaPendiente: true,
      );

  /// Tras restaurar un respaldo: libro activo y estado según los datos nuevos.
  Future<void> recargar() async =>
      state = await cargarSesion(ref.read(ajustesRepositoryProvider));

  /// "Ver tutorial de nuevo": la guía vuelve a mostrarse.
  Future<void> reactivarGuia() => _guardarGuia(pendiente: true);

  /// Guía terminada u omitida: no vuelve a mostrarse sola.
  Future<void> terminarGuia() => _guardarGuia(pendiente: false);

  Future<void> _guardarGuia({required bool pendiente}) async {
    state = state.copyWith(guiaPendiente: pendiente);
    await ref.read(ajustesRepositoryProvider).guardar(
          ClavesAjustes.guiaPrimerMovimiento,
          pendiente ? ClavesAjustes.guiaPendiente : ClavesAjustes.guiaVista,
        );
  }
}

Future<Sesion> cargarSesion(AjustesRepository ajustes) async => Sesion(
      libroActivoId: await ajustes.leer(ClavesAjustes.libroActivo),
      bienvenidaVista: await ajustes.leer(ClavesAjustes.onboardingVisto) == '1',
      guiaPendiente: await ajustes.leer(ClavesAjustes.guiaPrimerMovimiento) ==
          ClavesAjustes.guiaPendiente,
    );
