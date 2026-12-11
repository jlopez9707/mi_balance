import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/settings/sesion_provider.dart';
import 'core/settings/tamano_fuente_provider.dart';
import 'core/settings/theme_mode_provider.dart';
import 'data/local/app_database.dart';
import 'data/providers.dart';
import 'data/repositories/ajustes_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();
  final ajustes = AjustesRepository(db);
  final tema = await cargarTemaGuardado(ajustes);
  final sesion = await cargarSesion(ajustes);
  final tamano = await cargarTamanoGuardado(ajustes);

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        temaInicialProvider.overrideWithValue(tema),
        sesionInicialProvider.overrideWithValue(sesion),
        tamanoInicialProvider.overrideWithValue(tamano),
      ],
      child: const MiBalanceApp(),
    ),
  );
}
