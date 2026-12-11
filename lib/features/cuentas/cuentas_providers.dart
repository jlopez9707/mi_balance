import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/libro_activo.dart';
import '../../data/providers.dart';
import '../../data/repositories/cuentas_repository.dart';

/// Cuentas del libro activo (archivadas incluidas) con su saldo calculado.
final saldosProvider = StreamProvider<SaldosLibro>(
  (ref) => ref
      .watch(cuentasRepositoryProvider)
      .observarSaldos(ref.watch(libroActivoIdProvider)),
);
