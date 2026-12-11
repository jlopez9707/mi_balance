// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'libros_dao.dart';

// ignore_for_file: type=lint
mixin _$LibrosDaoMixin on DatabaseAccessor<AppDatabase> {
  $MonedasTable get monedas => attachedDatabase.monedas;
  $LibrosTable get libros => attachedDatabase.libros;
  LibrosDaoManager get managers => LibrosDaoManager(this);
}

class LibrosDaoManager {
  final _$LibrosDaoMixin _db;
  LibrosDaoManager(this._db);
  $$MonedasTableTableManager get monedas =>
      $$MonedasTableTableManager(_db.attachedDatabase, _db.monedas);
  $$LibrosTableTableManager get libros =>
      $$LibrosTableTableManager(_db.attachedDatabase, _db.libros);
}
