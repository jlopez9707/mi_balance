import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/sesion_provider.dart';
import '../../core/settings/tamano_fuente_provider.dart';
import '../../core/settings/theme_mode_provider.dart';
import '../../core/widgets/dialogos.dart';
import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';
import '../../data/repositories/respaldo_repository.dart';
import '../../domain/recordatorio_respaldo.dart';
import '../../l10n/app_localizations.dart';
import '../movimientos/movimientos_providers.dart';
import 'archivos_respaldo.dart';

/// Acciones de respaldo de la UI. Nada sale del teléfono sin que el usuario
/// elija dónde guardarlo o a quién enviarlo.
class AccionesRespaldo {
  AccionesRespaldo(this.context, this.ref);

  final BuildContext context;
  final WidgetRef ref;

  AppLocalizations get _t => AppLocalizations.of(context);
  RespaldoRepository get _repo => ref.read(respaldoRepositoryProvider);
  AjustesRepository get _ajustes => ref.read(ajustesRepositoryProvider);
  ArchivosRespaldo get _archivos => ref.read(archivosRespaldoProvider);
  int _ahora() => ref.read(relojProvider)();

  Future<void> _marcarRespaldado() =>
      _ajustes.guardar(ClavesAjustes.ultimoRespaldo, '${_ahora()}');

  /// Guardar en una carpeta del teléfono (selector de Android).
  Future<void> guardarEnTelefono() async {
    try {
      final bytes = await _repo.exportar();
      if (!await _archivos.guardar(_repo.nombreArchivo(), bytes)) return;
      await _marcarRespaldado();
      if (context.mounted) avisar(context, _t.respaldoGuardado);
    } catch (_) {
      if (context.mounted) avisar(context, _t.respaldoErrorArchivo);
    }
  }

  /// Hoja de compartir de Android (Drive, correo, mensajería...).
  Future<void> compartir() async {
    try {
      final bytes = await _repo.exportar();
      final nombre = _repo.nombreArchivo();
      final asunto = _t.respaldoAsunto;
      final compartido =
          await _archivos.compartir(nombre, bytes, asunto: asunto);
      if (!compartido) return;
      await _marcarRespaldado();
    } catch (_) {
      if (context.mounted) avisar(context, _t.respaldoErrorArchivo);
    }
  }

  /// Elige un archivo, muestra qué contiene, confirma y reemplaza los datos.
  Future<void> restaurar() async {
    final ContenidoRespaldo contenido;
    try {
      final bytes = await _archivos.elegir();
      if (bytes == null) return;
      contenido = _repo.leer(bytes);
    } on RespaldoInvalido catch (e) {
      if (context.mounted) avisar(context, _mensaje(e.motivo));
      return;
    } catch (_) {
      if (context.mounted) avisar(context, _t.respaldoErrorArchivo);
      return;
    }
    if (!context.mounted) return;
    final locale = Localizations.localeOf(context).toString();
    final ok = await confirmar(
      context,
      titulo: _t.respaldoConfirmarTitulo,
      mensaje: _t.respaldoConfirmarMensaje(
        DateFormat.yMMMd(locale).add_Hm().format(contenido.creadoEn),
        contenido.movimientos,
        contenido.cuentas,
      ),
      accion: _t.respaldoRestaurarAccion,
    );
    if (!ok || !context.mounted) return;
    try {
      await _repo.restaurar(contenido);
    } on RespaldoInvalido catch (e) {
      if (context.mounted) avisar(context, _mensaje(e.motivo));
      return;
    }
    // Lo que se leyó al arrancar sale ahora de los datos restaurados.
    await ref.read(sesionProvider.notifier).recargar();
    await ref.read(themeModeProvider.notifier).recargar();
    await ref.read(tamanoFuenteProvider.notifier).recargar();
    ref.read(filtroMovimientosProvider.notifier).limpiar();
    if (!context.mounted) return;
    final mensaje = _t.respaldoRestaurado;
    final messenger = ScaffoldMessenger.of(context);
    context.go(Rutas.inicio);
    messenger.showSnackBar(SnackBar(content: Text(mensaje)));
  }

  /// "Más tarde" en el recordatorio de Inicio.
  Future<void> posponer() => _ajustes.guardar(
        ClavesAjustes.respaldoPospuestoHasta,
        '${_ahora() + posponerRespaldo.inMilliseconds}',
      );

  Future<void> cambiarModo(ModoAlmacenamiento modo) =>
      _ajustes.guardar(ClavesAjustes.modoAlmacenamiento, modo.name);

  String _mensaje(MotivoRespaldoInvalido motivo) => switch (motivo) {
        MotivoRespaldoInvalido.noEsRespaldo => _t.respaldoErrorNoEs,
        MotivoRespaldoInvalido.versionNueva => _t.respaldoErrorVersion,
        MotivoRespaldoInvalido.danado => _t.respaldoErrorDanado,
      };
}
