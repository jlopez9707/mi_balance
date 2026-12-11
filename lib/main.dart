import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/settings/theme_mode_provider.dart';
import 'data/local/app_database.dart';
import 'data/providers.dart';
import 'data/repositories/ajustes_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();
  final tema = await cargarTemaGuardado(AjustesRepository(db));

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        temaInicialProvider.overrideWithValue(tema),
      ],
      child: const MiBalanceApp(),
    ),
  );
}
