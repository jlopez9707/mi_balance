import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Acceso a archivos del sistema para el respaldo (las pruebas lo reemplazan).
abstract interface class ArchivosRespaldo {
  /// Selector "Guardar como" de Android. `false` si se canceló.
  Future<bool> guardar(String nombre, Uint8List bytes);

  /// Hoja de compartir. `false` si se cerró sin compartir.
  Future<bool> compartir(String nombre, Uint8List bytes, {String? asunto});

  /// Selector de archivos. `null` si se canceló.
  Future<Uint8List?> elegir();
}

final archivosRespaldoProvider =
    Provider<ArchivosRespaldo>((ref) => const _ArchivosDelSistema());

class _ArchivosDelSistema implements ArchivosRespaldo {
  const _ArchivosDelSistema();

  static const _tipoJson = 'application/json';

  @override
  Future<bool> guardar(String nombre, Uint8List bytes) async =>
      await FilePicker.saveFile(
        fileName: nombre,
        bytes: bytes,
        mimeType: _tipoJson,
      ) !=
      null;

  @override
  Future<bool> compartir(
    String nombre,
    Uint8List bytes, {
    String? asunto,
  }) async {
    final carpeta = await getTemporaryDirectory();
    final archivo = File('${carpeta.path}/$nombre');
    await archivo.writeAsBytes(bytes, flush: true);
    final resultado = await SharePlus.instance.share(
      ShareParams(
        files: [XFile(archivo.path, mimeType: _tipoJson)],
        subject: asunto,
      ),
    );
    return resultado.status != ShareResultStatus.dismissed;
  }

  @override
  Future<Uint8List?> elegir() async {
    final archivos = await FilePicker.pickFiles();
    if (archivos.isEmpty) return null;
    return archivos.first.xFile.readAsBytes();
  }
}
