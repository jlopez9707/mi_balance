import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';

/// Tema leído de `ajustes` antes de arrancar la app (ver `main.dart`),
/// para que no haya parpadeo de tema al abrir.
final temaInicialProvider = Provider<ThemeMode>((ref) => ThemeMode.system);

/// Modo de tema elegido por el usuario; se guarda en la tabla `ajustes`.
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.watch(temaInicialProvider);

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref
        .read(ajustesRepositoryProvider)
        .guardar(ClavesAjustes.tema, mode.name);
  }

  /// Tras restaurar un respaldo.
  Future<void> recargar() async =>
      state = await cargarTemaGuardado(ref.read(ajustesRepositoryProvider));
}

/// Lee el tema guardado; si no hay (o es inválido), usa el del sistema.
Future<ThemeMode> cargarTemaGuardado(AjustesRepository ajustes) async {
  final valor = await ajustes.leer(ClavesAjustes.tema);
  return ThemeMode.values.asNameMap()[valor] ?? ThemeMode.system;
}
