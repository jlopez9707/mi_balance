import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Nuevo identificador UUID v7 (ordenable por tiempo de creación).
String nuevoId() => _uuid.v7();
