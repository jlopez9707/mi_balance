import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';

/// Estado de arranque: ¿ya se configuró la app? ¿con qué libro trabaja?
class Sesion {
  const Sesion({this.libroActivoId, this.bienvenidaVista = false});

  final String? libroActivoId;
  final bool bienvenidaVista;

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
    state = Sesion(libroActivoId: state.libroActivoId, bienvenidaVista: true);
  }

  /// El asistente ya guardó todo; solo se actualiza el estado en memoria.
  void configuracionCompletada(String libroId) =>
      state = Sesion(libroActivoId: libroId, bienvenidaVista: true);
}

Future<Sesion> cargarSesion(AjustesRepository ajustes) async => Sesion(
      libroActivoId: await ajustes.leer(ClavesAjustes.libroActivo),
      bienvenidaVista: await ajustes.leer(ClavesAjustes.onboardingVisto) == '1',
    );
