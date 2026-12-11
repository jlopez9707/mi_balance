// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MonedasTable extends Monedas with TableInfo<$MonedasTable, Moneda> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonedasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
      'codigo', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 10),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _simboloMeta =
      const VerificationMeta('simbolo');
  @override
  late final GeneratedColumn<String> simbolo = GeneratedColumn<String>(
      'simbolo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _decimalesMeta =
      const VerificationMeta('decimales');
  @override
  late final GeneratedColumn<int> decimales = GeneratedColumn<int>(
      'decimales', aliasedName, false,
      check: () => ComparableExpr(decimales).isBetweenValues(0, 8),
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(2));
  @override
  late final GeneratedColumnWithTypeConverter<PosicionSimbolo, String>
      posicionSimbolo = GeneratedColumn<String>(
              'posicion_simbolo', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: Constant(PosicionSimbolo.antes.name))
          .withConverter<PosicionSimbolo>(
              $MonedasTable.$converterposicionSimbolo);
  static const VerificationMeta _separadorMilesMeta =
      const VerificationMeta('separadorMiles');
  @override
  late final GeneratedColumn<String> separadorMiles = GeneratedColumn<String>(
      'separador_miles', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('.'));
  static const VerificationMeta _separadorDecimalMeta =
      const VerificationMeta('separadorDecimal');
  @override
  late final GeneratedColumn<String> separadorDecimal = GeneratedColumn<String>(
      'separador_decimal', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(','));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        creadoEn,
        actualizadoEn,
        eliminadoEn,
        codigo,
        nombre,
        simbolo,
        decimales,
        posicionSimbolo,
        separadorMiles,
        separadorDecimal
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monedas';
  @override
  VerificationContext validateIntegrity(Insertable<Moneda> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('codigo')) {
      context.handle(_codigoMeta,
          codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta));
    } else if (isInserting) {
      context.missing(_codigoMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('simbolo')) {
      context.handle(_simboloMeta,
          simbolo.isAcceptableOrUnknown(data['simbolo']!, _simboloMeta));
    } else if (isInserting) {
      context.missing(_simboloMeta);
    }
    if (data.containsKey('decimales')) {
      context.handle(_decimalesMeta,
          decimales.isAcceptableOrUnknown(data['decimales']!, _decimalesMeta));
    }
    if (data.containsKey('separador_miles')) {
      context.handle(
          _separadorMilesMeta,
          separadorMiles.isAcceptableOrUnknown(
              data['separador_miles']!, _separadorMilesMeta));
    }
    if (data.containsKey('separador_decimal')) {
      context.handle(
          _separadorDecimalMeta,
          separadorDecimal.isAcceptableOrUnknown(
              data['separador_decimal']!, _separadorDecimalMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Moneda map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Moneda(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      codigo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}codigo'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      simbolo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}simbolo'])!,
      decimales: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}decimales'])!,
      posicionSimbolo: $MonedasTable.$converterposicionSimbolo.fromSql(
          attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}posicion_simbolo'])!),
      separadorMiles: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}separador_miles'])!,
      separadorDecimal: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}separador_decimal'])!,
    );
  }

  @override
  $MonedasTable createAlias(String alias) {
    return $MonedasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PosicionSimbolo, String, String>
      $converterposicionSimbolo =
      const EnumNameConverter<PosicionSimbolo>(PosicionSimbolo.values);
}

class Moneda extends DataClass implements Insertable<Moneda> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String codigo;
  final String nombre;
  final String simbolo;
  final int decimales;
  final PosicionSimbolo posicionSimbolo;
  final String separadorMiles;
  final String separadorDecimal;
  const Moneda(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.codigo,
      required this.nombre,
      required this.simbolo,
      required this.decimales,
      required this.posicionSimbolo,
      required this.separadorMiles,
      required this.separadorDecimal});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['codigo'] = Variable<String>(codigo);
    map['nombre'] = Variable<String>(nombre);
    map['simbolo'] = Variable<String>(simbolo);
    map['decimales'] = Variable<int>(decimales);
    {
      map['posicion_simbolo'] = Variable<String>(
          $MonedasTable.$converterposicionSimbolo.toSql(posicionSimbolo));
    }
    map['separador_miles'] = Variable<String>(separadorMiles);
    map['separador_decimal'] = Variable<String>(separadorDecimal);
    return map;
  }

  MonedasCompanion toCompanion(bool nullToAbsent) {
    return MonedasCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      codigo: Value(codigo),
      nombre: Value(nombre),
      simbolo: Value(simbolo),
      decimales: Value(decimales),
      posicionSimbolo: Value(posicionSimbolo),
      separadorMiles: Value(separadorMiles),
      separadorDecimal: Value(separadorDecimal),
    );
  }

  factory Moneda.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Moneda(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      codigo: serializer.fromJson<String>(json['codigo']),
      nombre: serializer.fromJson<String>(json['nombre']),
      simbolo: serializer.fromJson<String>(json['simbolo']),
      decimales: serializer.fromJson<int>(json['decimales']),
      posicionSimbolo: $MonedasTable.$converterposicionSimbolo
          .fromJson(serializer.fromJson<String>(json['posicionSimbolo'])),
      separadorMiles: serializer.fromJson<String>(json['separadorMiles']),
      separadorDecimal: serializer.fromJson<String>(json['separadorDecimal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'codigo': serializer.toJson<String>(codigo),
      'nombre': serializer.toJson<String>(nombre),
      'simbolo': serializer.toJson<String>(simbolo),
      'decimales': serializer.toJson<int>(decimales),
      'posicionSimbolo': serializer.toJson<String>(
          $MonedasTable.$converterposicionSimbolo.toJson(posicionSimbolo)),
      'separadorMiles': serializer.toJson<String>(separadorMiles),
      'separadorDecimal': serializer.toJson<String>(separadorDecimal),
    };
  }

  Moneda copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? codigo,
          String? nombre,
          String? simbolo,
          int? decimales,
          PosicionSimbolo? posicionSimbolo,
          String? separadorMiles,
          String? separadorDecimal}) =>
      Moneda(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        codigo: codigo ?? this.codigo,
        nombre: nombre ?? this.nombre,
        simbolo: simbolo ?? this.simbolo,
        decimales: decimales ?? this.decimales,
        posicionSimbolo: posicionSimbolo ?? this.posicionSimbolo,
        separadorMiles: separadorMiles ?? this.separadorMiles,
        separadorDecimal: separadorDecimal ?? this.separadorDecimal,
      );
  Moneda copyWithCompanion(MonedasCompanion data) {
    return Moneda(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      simbolo: data.simbolo.present ? data.simbolo.value : this.simbolo,
      decimales: data.decimales.present ? data.decimales.value : this.decimales,
      posicionSimbolo: data.posicionSimbolo.present
          ? data.posicionSimbolo.value
          : this.posicionSimbolo,
      separadorMiles: data.separadorMiles.present
          ? data.separadorMiles.value
          : this.separadorMiles,
      separadorDecimal: data.separadorDecimal.present
          ? data.separadorDecimal.value
          : this.separadorDecimal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Moneda(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('simbolo: $simbolo, ')
          ..write('decimales: $decimales, ')
          ..write('posicionSimbolo: $posicionSimbolo, ')
          ..write('separadorMiles: $separadorMiles, ')
          ..write('separadorDecimal: $separadorDecimal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      creadoEn,
      actualizadoEn,
      eliminadoEn,
      codigo,
      nombre,
      simbolo,
      decimales,
      posicionSimbolo,
      separadorMiles,
      separadorDecimal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Moneda &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.codigo == this.codigo &&
          other.nombre == this.nombre &&
          other.simbolo == this.simbolo &&
          other.decimales == this.decimales &&
          other.posicionSimbolo == this.posicionSimbolo &&
          other.separadorMiles == this.separadorMiles &&
          other.separadorDecimal == this.separadorDecimal);
}

class MonedasCompanion extends UpdateCompanion<Moneda> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> codigo;
  final Value<String> nombre;
  final Value<String> simbolo;
  final Value<int> decimales;
  final Value<PosicionSimbolo> posicionSimbolo;
  final Value<String> separadorMiles;
  final Value<String> separadorDecimal;
  final Value<int> rowid;
  const MonedasCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.codigo = const Value.absent(),
    this.nombre = const Value.absent(),
    this.simbolo = const Value.absent(),
    this.decimales = const Value.absent(),
    this.posicionSimbolo = const Value.absent(),
    this.separadorMiles = const Value.absent(),
    this.separadorDecimal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MonedasCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String codigo,
    required String nombre,
    required String simbolo,
    this.decimales = const Value.absent(),
    this.posicionSimbolo = const Value.absent(),
    this.separadorMiles = const Value.absent(),
    this.separadorDecimal = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        codigo = Value(codigo),
        nombre = Value(nombre),
        simbolo = Value(simbolo);
  static Insertable<Moneda> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? codigo,
    Expression<String>? nombre,
    Expression<String>? simbolo,
    Expression<int>? decimales,
    Expression<String>? posicionSimbolo,
    Expression<String>? separadorMiles,
    Expression<String>? separadorDecimal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (codigo != null) 'codigo': codigo,
      if (nombre != null) 'nombre': nombre,
      if (simbolo != null) 'simbolo': simbolo,
      if (decimales != null) 'decimales': decimales,
      if (posicionSimbolo != null) 'posicion_simbolo': posicionSimbolo,
      if (separadorMiles != null) 'separador_miles': separadorMiles,
      if (separadorDecimal != null) 'separador_decimal': separadorDecimal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MonedasCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? codigo,
      Value<String>? nombre,
      Value<String>? simbolo,
      Value<int>? decimales,
      Value<PosicionSimbolo>? posicionSimbolo,
      Value<String>? separadorMiles,
      Value<String>? separadorDecimal,
      Value<int>? rowid}) {
    return MonedasCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      codigo: codigo ?? this.codigo,
      nombre: nombre ?? this.nombre,
      simbolo: simbolo ?? this.simbolo,
      decimales: decimales ?? this.decimales,
      posicionSimbolo: posicionSimbolo ?? this.posicionSimbolo,
      separadorMiles: separadorMiles ?? this.separadorMiles,
      separadorDecimal: separadorDecimal ?? this.separadorDecimal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (simbolo.present) {
      map['simbolo'] = Variable<String>(simbolo.value);
    }
    if (decimales.present) {
      map['decimales'] = Variable<int>(decimales.value);
    }
    if (posicionSimbolo.present) {
      map['posicion_simbolo'] = Variable<String>(
          $MonedasTable.$converterposicionSimbolo.toSql(posicionSimbolo.value));
    }
    if (separadorMiles.present) {
      map['separador_miles'] = Variable<String>(separadorMiles.value);
    }
    if (separadorDecimal.present) {
      map['separador_decimal'] = Variable<String>(separadorDecimal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonedasCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('simbolo: $simbolo, ')
          ..write('decimales: $decimales, ')
          ..write('posicionSimbolo: $posicionSimbolo, ')
          ..write('separadorMiles: $separadorMiles, ')
          ..write('separadorDecimal: $separadorDecimal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LibrosTable extends Libros with TableInfo<$LibrosTable, Libro> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LibrosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<TipoLibro, String> tipo =
      GeneratedColumn<String>('tipo', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TipoLibro>($LibrosTable.$convertertipo);
  static const VerificationMeta _monedaPrincipalIdMeta =
      const VerificationMeta('monedaPrincipalId');
  @override
  late final GeneratedColumn<String> monedaPrincipalId =
      GeneratedColumn<String>('moneda_principal_id', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints:
              GeneratedColumn.constraintIsAlways('REFERENCES monedas (id)'));
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
      'icono', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
      'orden', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _archivadoMeta =
      const VerificationMeta('archivado');
  @override
  late final GeneratedColumn<bool> archivado = GeneratedColumn<bool>(
      'archivado', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("archivado" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        creadoEn,
        actualizadoEn,
        eliminadoEn,
        nombre,
        tipo,
        monedaPrincipalId,
        icono,
        color,
        orden,
        archivado
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'libros';
  @override
  VerificationContext validateIntegrity(Insertable<Libro> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('moneda_principal_id')) {
      context.handle(
          _monedaPrincipalIdMeta,
          monedaPrincipalId.isAcceptableOrUnknown(
              data['moneda_principal_id']!, _monedaPrincipalIdMeta));
    } else if (isInserting) {
      context.missing(_monedaPrincipalIdMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
          _iconoMeta, icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('orden')) {
      context.handle(
          _ordenMeta, orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta));
    }
    if (data.containsKey('archivado')) {
      context.handle(_archivadoMeta,
          archivado.isAcceptableOrUnknown(data['archivado']!, _archivadoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Libro map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Libro(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      tipo: $LibrosTable.$convertertipo.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!),
      monedaPrincipalId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}moneda_principal_id'])!,
      icono: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icono']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color']),
      orden: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}orden'])!,
      archivado: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}archivado'])!,
    );
  }

  @override
  $LibrosTable createAlias(String alias) {
    return $LibrosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoLibro, String, String> $convertertipo =
      const EnumNameConverter<TipoLibro>(TipoLibro.values);
}

class Libro extends DataClass implements Insertable<Libro> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String nombre;
  final TipoLibro tipo;
  final String monedaPrincipalId;
  final String? icono;
  final int? color;
  final int orden;
  final bool archivado;
  const Libro(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.nombre,
      required this.tipo,
      required this.monedaPrincipalId,
      this.icono,
      this.color,
      required this.orden,
      required this.archivado});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    {
      map['tipo'] = Variable<String>($LibrosTable.$convertertipo.toSql(tipo));
    }
    map['moneda_principal_id'] = Variable<String>(monedaPrincipalId);
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    map['orden'] = Variable<int>(orden);
    map['archivado'] = Variable<bool>(archivado);
    return map;
  }

  LibrosCompanion toCompanion(bool nullToAbsent) {
    return LibrosCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      nombre: Value(nombre),
      tipo: Value(tipo),
      monedaPrincipalId: Value(monedaPrincipalId),
      icono:
          icono == null && nullToAbsent ? const Value.absent() : Value(icono),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      orden: Value(orden),
      archivado: Value(archivado),
    );
  }

  factory Libro.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Libro(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: $LibrosTable.$convertertipo
          .fromJson(serializer.fromJson<String>(json['tipo'])),
      monedaPrincipalId: serializer.fromJson<String>(json['monedaPrincipalId']),
      icono: serializer.fromJson<String?>(json['icono']),
      color: serializer.fromJson<int?>(json['color']),
      orden: serializer.fromJson<int>(json['orden']),
      archivado: serializer.fromJson<bool>(json['archivado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'tipo':
          serializer.toJson<String>($LibrosTable.$convertertipo.toJson(tipo)),
      'monedaPrincipalId': serializer.toJson<String>(monedaPrincipalId),
      'icono': serializer.toJson<String?>(icono),
      'color': serializer.toJson<int?>(color),
      'orden': serializer.toJson<int>(orden),
      'archivado': serializer.toJson<bool>(archivado),
    };
  }

  Libro copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? nombre,
          TipoLibro? tipo,
          String? monedaPrincipalId,
          Value<String?> icono = const Value.absent(),
          Value<int?> color = const Value.absent(),
          int? orden,
          bool? archivado}) =>
      Libro(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        nombre: nombre ?? this.nombre,
        tipo: tipo ?? this.tipo,
        monedaPrincipalId: monedaPrincipalId ?? this.monedaPrincipalId,
        icono: icono.present ? icono.value : this.icono,
        color: color.present ? color.value : this.color,
        orden: orden ?? this.orden,
        archivado: archivado ?? this.archivado,
      );
  Libro copyWithCompanion(LibrosCompanion data) {
    return Libro(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      monedaPrincipalId: data.monedaPrincipalId.present
          ? data.monedaPrincipalId.value
          : this.monedaPrincipalId,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      orden: data.orden.present ? data.orden.value : this.orden,
      archivado: data.archivado.present ? data.archivado.value : this.archivado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Libro(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('monedaPrincipalId: $monedaPrincipalId, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('orden: $orden, ')
          ..write('archivado: $archivado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, creadoEn, actualizadoEn, eliminadoEn,
      nombre, tipo, monedaPrincipalId, icono, color, orden, archivado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Libro &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.monedaPrincipalId == this.monedaPrincipalId &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.orden == this.orden &&
          other.archivado == this.archivado);
}

class LibrosCompanion extends UpdateCompanion<Libro> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> nombre;
  final Value<TipoLibro> tipo;
  final Value<String> monedaPrincipalId;
  final Value<String?> icono;
  final Value<int?> color;
  final Value<int> orden;
  final Value<bool> archivado;
  final Value<int> rowid;
  const LibrosCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.monedaPrincipalId = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.orden = const Value.absent(),
    this.archivado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LibrosCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String nombre,
    required TipoLibro tipo,
    required String monedaPrincipalId,
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.orden = const Value.absent(),
    this.archivado = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        nombre = Value(nombre),
        tipo = Value(tipo),
        monedaPrincipalId = Value(monedaPrincipalId);
  static Insertable<Libro> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? nombre,
    Expression<String>? tipo,
    Expression<String>? monedaPrincipalId,
    Expression<String>? icono,
    Expression<int>? color,
    Expression<int>? orden,
    Expression<bool>? archivado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (monedaPrincipalId != null) 'moneda_principal_id': monedaPrincipalId,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (orden != null) 'orden': orden,
      if (archivado != null) 'archivado': archivado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LibrosCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? nombre,
      Value<TipoLibro>? tipo,
      Value<String>? monedaPrincipalId,
      Value<String?>? icono,
      Value<int?>? color,
      Value<int>? orden,
      Value<bool>? archivado,
      Value<int>? rowid}) {
    return LibrosCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      monedaPrincipalId: monedaPrincipalId ?? this.monedaPrincipalId,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      orden: orden ?? this.orden,
      archivado: archivado ?? this.archivado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] =
          Variable<String>($LibrosTable.$convertertipo.toSql(tipo.value));
    }
    if (monedaPrincipalId.present) {
      map['moneda_principal_id'] = Variable<String>(monedaPrincipalId.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (archivado.present) {
      map['archivado'] = Variable<bool>(archivado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LibrosCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('monedaPrincipalId: $monedaPrincipalId, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('orden: $orden, ')
          ..write('archivado: $archivado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CuentasTable extends Cuentas with TableInfo<$CuentasTable, Cuenta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CuentasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _libroIdMeta =
      const VerificationMeta('libroId');
  @override
  late final GeneratedColumn<String> libroId = GeneratedColumn<String>(
      'libro_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES libros (id)'));
  static const VerificationMeta _monedaIdMeta =
      const VerificationMeta('monedaId');
  @override
  late final GeneratedColumn<String> monedaId = GeneratedColumn<String>(
      'moneda_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES monedas (id)'));
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<TipoCuenta, String> tipo =
      GeneratedColumn<String>('tipo', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TipoCuenta>($CuentasTable.$convertertipo);
  static const VerificationMeta _saldoInicialMeta =
      const VerificationMeta('saldoInicial');
  @override
  late final GeneratedColumn<int> saldoInicial = GeneratedColumn<int>(
      'saldo_inicial', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _incluirEnTotalMeta =
      const VerificationMeta('incluirEnTotal');
  @override
  late final GeneratedColumn<bool> incluirEnTotal = GeneratedColumn<bool>(
      'incluir_en_total', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("incluir_en_total" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
      'icono', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
      'orden', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _archivadaMeta =
      const VerificationMeta('archivada');
  @override
  late final GeneratedColumn<bool> archivada = GeneratedColumn<bool>(
      'archivada', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("archivada" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        creadoEn,
        actualizadoEn,
        eliminadoEn,
        libroId,
        monedaId,
        nombre,
        tipo,
        saldoInicial,
        incluirEnTotal,
        icono,
        color,
        orden,
        archivada
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cuentas';
  @override
  VerificationContext validateIntegrity(Insertable<Cuenta> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('libro_id')) {
      context.handle(_libroIdMeta,
          libroId.isAcceptableOrUnknown(data['libro_id']!, _libroIdMeta));
    } else if (isInserting) {
      context.missing(_libroIdMeta);
    }
    if (data.containsKey('moneda_id')) {
      context.handle(_monedaIdMeta,
          monedaId.isAcceptableOrUnknown(data['moneda_id']!, _monedaIdMeta));
    } else if (isInserting) {
      context.missing(_monedaIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('saldo_inicial')) {
      context.handle(
          _saldoInicialMeta,
          saldoInicial.isAcceptableOrUnknown(
              data['saldo_inicial']!, _saldoInicialMeta));
    }
    if (data.containsKey('incluir_en_total')) {
      context.handle(
          _incluirEnTotalMeta,
          incluirEnTotal.isAcceptableOrUnknown(
              data['incluir_en_total']!, _incluirEnTotalMeta));
    }
    if (data.containsKey('icono')) {
      context.handle(
          _iconoMeta, icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('orden')) {
      context.handle(
          _ordenMeta, orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta));
    }
    if (data.containsKey('archivada')) {
      context.handle(_archivadaMeta,
          archivada.isAcceptableOrUnknown(data['archivada']!, _archivadaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cuenta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cuenta(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      libroId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}libro_id'])!,
      monedaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}moneda_id'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      tipo: $CuentasTable.$convertertipo.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!),
      saldoInicial: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}saldo_inicial'])!,
      incluirEnTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}incluir_en_total'])!,
      icono: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icono']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color']),
      orden: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}orden'])!,
      archivada: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}archivada'])!,
    );
  }

  @override
  $CuentasTable createAlias(String alias) {
    return $CuentasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoCuenta, String, String> $convertertipo =
      const EnumNameConverter<TipoCuenta>(TipoCuenta.values);
}

class Cuenta extends DataClass implements Insertable<Cuenta> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String libroId;
  final String monedaId;
  final String nombre;
  final TipoCuenta tipo;
  final int saldoInicial;
  final bool incluirEnTotal;
  final String? icono;
  final int? color;
  final int orden;
  final bool archivada;
  const Cuenta(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.libroId,
      required this.monedaId,
      required this.nombre,
      required this.tipo,
      required this.saldoInicial,
      required this.incluirEnTotal,
      this.icono,
      this.color,
      required this.orden,
      required this.archivada});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['libro_id'] = Variable<String>(libroId);
    map['moneda_id'] = Variable<String>(monedaId);
    map['nombre'] = Variable<String>(nombre);
    {
      map['tipo'] = Variable<String>($CuentasTable.$convertertipo.toSql(tipo));
    }
    map['saldo_inicial'] = Variable<int>(saldoInicial);
    map['incluir_en_total'] = Variable<bool>(incluirEnTotal);
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    map['orden'] = Variable<int>(orden);
    map['archivada'] = Variable<bool>(archivada);
    return map;
  }

  CuentasCompanion toCompanion(bool nullToAbsent) {
    return CuentasCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      libroId: Value(libroId),
      monedaId: Value(monedaId),
      nombre: Value(nombre),
      tipo: Value(tipo),
      saldoInicial: Value(saldoInicial),
      incluirEnTotal: Value(incluirEnTotal),
      icono:
          icono == null && nullToAbsent ? const Value.absent() : Value(icono),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      orden: Value(orden),
      archivada: Value(archivada),
    );
  }

  factory Cuenta.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cuenta(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      libroId: serializer.fromJson<String>(json['libroId']),
      monedaId: serializer.fromJson<String>(json['monedaId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: $CuentasTable.$convertertipo
          .fromJson(serializer.fromJson<String>(json['tipo'])),
      saldoInicial: serializer.fromJson<int>(json['saldoInicial']),
      incluirEnTotal: serializer.fromJson<bool>(json['incluirEnTotal']),
      icono: serializer.fromJson<String?>(json['icono']),
      color: serializer.fromJson<int?>(json['color']),
      orden: serializer.fromJson<int>(json['orden']),
      archivada: serializer.fromJson<bool>(json['archivada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'libroId': serializer.toJson<String>(libroId),
      'monedaId': serializer.toJson<String>(monedaId),
      'nombre': serializer.toJson<String>(nombre),
      'tipo':
          serializer.toJson<String>($CuentasTable.$convertertipo.toJson(tipo)),
      'saldoInicial': serializer.toJson<int>(saldoInicial),
      'incluirEnTotal': serializer.toJson<bool>(incluirEnTotal),
      'icono': serializer.toJson<String?>(icono),
      'color': serializer.toJson<int?>(color),
      'orden': serializer.toJson<int>(orden),
      'archivada': serializer.toJson<bool>(archivada),
    };
  }

  Cuenta copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? libroId,
          String? monedaId,
          String? nombre,
          TipoCuenta? tipo,
          int? saldoInicial,
          bool? incluirEnTotal,
          Value<String?> icono = const Value.absent(),
          Value<int?> color = const Value.absent(),
          int? orden,
          bool? archivada}) =>
      Cuenta(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        libroId: libroId ?? this.libroId,
        monedaId: monedaId ?? this.monedaId,
        nombre: nombre ?? this.nombre,
        tipo: tipo ?? this.tipo,
        saldoInicial: saldoInicial ?? this.saldoInicial,
        incluirEnTotal: incluirEnTotal ?? this.incluirEnTotal,
        icono: icono.present ? icono.value : this.icono,
        color: color.present ? color.value : this.color,
        orden: orden ?? this.orden,
        archivada: archivada ?? this.archivada,
      );
  Cuenta copyWithCompanion(CuentasCompanion data) {
    return Cuenta(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      libroId: data.libroId.present ? data.libroId.value : this.libroId,
      monedaId: data.monedaId.present ? data.monedaId.value : this.monedaId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      saldoInicial: data.saldoInicial.present
          ? data.saldoInicial.value
          : this.saldoInicial,
      incluirEnTotal: data.incluirEnTotal.present
          ? data.incluirEnTotal.value
          : this.incluirEnTotal,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      orden: data.orden.present ? data.orden.value : this.orden,
      archivada: data.archivada.present ? data.archivada.value : this.archivada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cuenta(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('libroId: $libroId, ')
          ..write('monedaId: $monedaId, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('saldoInicial: $saldoInicial, ')
          ..write('incluirEnTotal: $incluirEnTotal, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('orden: $orden, ')
          ..write('archivada: $archivada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      creadoEn,
      actualizadoEn,
      eliminadoEn,
      libroId,
      monedaId,
      nombre,
      tipo,
      saldoInicial,
      incluirEnTotal,
      icono,
      color,
      orden,
      archivada);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cuenta &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.libroId == this.libroId &&
          other.monedaId == this.monedaId &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.saldoInicial == this.saldoInicial &&
          other.incluirEnTotal == this.incluirEnTotal &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.orden == this.orden &&
          other.archivada == this.archivada);
}

class CuentasCompanion extends UpdateCompanion<Cuenta> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> libroId;
  final Value<String> monedaId;
  final Value<String> nombre;
  final Value<TipoCuenta> tipo;
  final Value<int> saldoInicial;
  final Value<bool> incluirEnTotal;
  final Value<String?> icono;
  final Value<int?> color;
  final Value<int> orden;
  final Value<bool> archivada;
  final Value<int> rowid;
  const CuentasCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.libroId = const Value.absent(),
    this.monedaId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.saldoInicial = const Value.absent(),
    this.incluirEnTotal = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.orden = const Value.absent(),
    this.archivada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CuentasCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String libroId,
    required String monedaId,
    required String nombre,
    required TipoCuenta tipo,
    this.saldoInicial = const Value.absent(),
    this.incluirEnTotal = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.orden = const Value.absent(),
    this.archivada = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        libroId = Value(libroId),
        monedaId = Value(monedaId),
        nombre = Value(nombre),
        tipo = Value(tipo);
  static Insertable<Cuenta> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? libroId,
    Expression<String>? monedaId,
    Expression<String>? nombre,
    Expression<String>? tipo,
    Expression<int>? saldoInicial,
    Expression<bool>? incluirEnTotal,
    Expression<String>? icono,
    Expression<int>? color,
    Expression<int>? orden,
    Expression<bool>? archivada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (libroId != null) 'libro_id': libroId,
      if (monedaId != null) 'moneda_id': monedaId,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (saldoInicial != null) 'saldo_inicial': saldoInicial,
      if (incluirEnTotal != null) 'incluir_en_total': incluirEnTotal,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (orden != null) 'orden': orden,
      if (archivada != null) 'archivada': archivada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CuentasCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? libroId,
      Value<String>? monedaId,
      Value<String>? nombre,
      Value<TipoCuenta>? tipo,
      Value<int>? saldoInicial,
      Value<bool>? incluirEnTotal,
      Value<String?>? icono,
      Value<int?>? color,
      Value<int>? orden,
      Value<bool>? archivada,
      Value<int>? rowid}) {
    return CuentasCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      libroId: libroId ?? this.libroId,
      monedaId: monedaId ?? this.monedaId,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      saldoInicial: saldoInicial ?? this.saldoInicial,
      incluirEnTotal: incluirEnTotal ?? this.incluirEnTotal,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      orden: orden ?? this.orden,
      archivada: archivada ?? this.archivada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (libroId.present) {
      map['libro_id'] = Variable<String>(libroId.value);
    }
    if (monedaId.present) {
      map['moneda_id'] = Variable<String>(monedaId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] =
          Variable<String>($CuentasTable.$convertertipo.toSql(tipo.value));
    }
    if (saldoInicial.present) {
      map['saldo_inicial'] = Variable<int>(saldoInicial.value);
    }
    if (incluirEnTotal.present) {
      map['incluir_en_total'] = Variable<bool>(incluirEnTotal.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (archivada.present) {
      map['archivada'] = Variable<bool>(archivada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CuentasCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('libroId: $libroId, ')
          ..write('monedaId: $monedaId, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('saldoInicial: $saldoInicial, ')
          ..write('incluirEnTotal: $incluirEnTotal, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('orden: $orden, ')
          ..write('archivada: $archivada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriasTable extends Categorias
    with TableInfo<$CategoriasTable, Categoria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _libroIdMeta =
      const VerificationMeta('libroId');
  @override
  late final GeneratedColumn<String> libroId = GeneratedColumn<String>(
      'libro_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES libros (id)'));
  static const VerificationMeta _padreIdMeta =
      const VerificationMeta('padreId');
  @override
  late final GeneratedColumn<String> padreId = GeneratedColumn<String>(
      'padre_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categorias (id)'));
  @override
  late final GeneratedColumnWithTypeConverter<TipoCategoria, String> tipo =
      GeneratedColumn<String>('tipo', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TipoCategoria>($CategoriasTable.$convertertipo);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
      'icono', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
      'color', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
      'orden', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _archivadaMeta =
      const VerificationMeta('archivada');
  @override
  late final GeneratedColumn<bool> archivada = GeneratedColumn<bool>(
      'archivada', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("archivada" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        creadoEn,
        actualizadoEn,
        eliminadoEn,
        libroId,
        padreId,
        tipo,
        nombre,
        icono,
        color,
        orden,
        archivada
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(Insertable<Categoria> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('libro_id')) {
      context.handle(_libroIdMeta,
          libroId.isAcceptableOrUnknown(data['libro_id']!, _libroIdMeta));
    } else if (isInserting) {
      context.missing(_libroIdMeta);
    }
    if (data.containsKey('padre_id')) {
      context.handle(_padreIdMeta,
          padreId.isAcceptableOrUnknown(data['padre_id']!, _padreIdMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
          _iconoMeta, icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('orden')) {
      context.handle(
          _ordenMeta, orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta));
    }
    if (data.containsKey('archivada')) {
      context.handle(_archivadaMeta,
          archivada.isAcceptableOrUnknown(data['archivada']!, _archivadaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Categoria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Categoria(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      libroId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}libro_id'])!,
      padreId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}padre_id']),
      tipo: $CategoriasTable.$convertertipo.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!),
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      icono: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icono']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color']),
      orden: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}orden'])!,
      archivada: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}archivada'])!,
    );
  }

  @override
  $CategoriasTable createAlias(String alias) {
    return $CategoriasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoCategoria, String, String> $convertertipo =
      const EnumNameConverter<TipoCategoria>(TipoCategoria.values);
}

class Categoria extends DataClass implements Insertable<Categoria> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String libroId;
  final String? padreId;
  final TipoCategoria tipo;
  final String nombre;
  final String? icono;
  final int? color;
  final int orden;
  final bool archivada;
  const Categoria(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.libroId,
      this.padreId,
      required this.tipo,
      required this.nombre,
      this.icono,
      this.color,
      required this.orden,
      required this.archivada});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['libro_id'] = Variable<String>(libroId);
    if (!nullToAbsent || padreId != null) {
      map['padre_id'] = Variable<String>(padreId);
    }
    {
      map['tipo'] =
          Variable<String>($CategoriasTable.$convertertipo.toSql(tipo));
    }
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    map['orden'] = Variable<int>(orden);
    map['archivada'] = Variable<bool>(archivada);
    return map;
  }

  CategoriasCompanion toCompanion(bool nullToAbsent) {
    return CategoriasCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      libroId: Value(libroId),
      padreId: padreId == null && nullToAbsent
          ? const Value.absent()
          : Value(padreId),
      tipo: Value(tipo),
      nombre: Value(nombre),
      icono:
          icono == null && nullToAbsent ? const Value.absent() : Value(icono),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      orden: Value(orden),
      archivada: Value(archivada),
    );
  }

  factory Categoria.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Categoria(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      libroId: serializer.fromJson<String>(json['libroId']),
      padreId: serializer.fromJson<String?>(json['padreId']),
      tipo: $CategoriasTable.$convertertipo
          .fromJson(serializer.fromJson<String>(json['tipo'])),
      nombre: serializer.fromJson<String>(json['nombre']),
      icono: serializer.fromJson<String?>(json['icono']),
      color: serializer.fromJson<int?>(json['color']),
      orden: serializer.fromJson<int>(json['orden']),
      archivada: serializer.fromJson<bool>(json['archivada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'libroId': serializer.toJson<String>(libroId),
      'padreId': serializer.toJson<String?>(padreId),
      'tipo': serializer
          .toJson<String>($CategoriasTable.$convertertipo.toJson(tipo)),
      'nombre': serializer.toJson<String>(nombre),
      'icono': serializer.toJson<String?>(icono),
      'color': serializer.toJson<int?>(color),
      'orden': serializer.toJson<int>(orden),
      'archivada': serializer.toJson<bool>(archivada),
    };
  }

  Categoria copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? libroId,
          Value<String?> padreId = const Value.absent(),
          TipoCategoria? tipo,
          String? nombre,
          Value<String?> icono = const Value.absent(),
          Value<int?> color = const Value.absent(),
          int? orden,
          bool? archivada}) =>
      Categoria(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        libroId: libroId ?? this.libroId,
        padreId: padreId.present ? padreId.value : this.padreId,
        tipo: tipo ?? this.tipo,
        nombre: nombre ?? this.nombre,
        icono: icono.present ? icono.value : this.icono,
        color: color.present ? color.value : this.color,
        orden: orden ?? this.orden,
        archivada: archivada ?? this.archivada,
      );
  Categoria copyWithCompanion(CategoriasCompanion data) {
    return Categoria(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      libroId: data.libroId.present ? data.libroId.value : this.libroId,
      padreId: data.padreId.present ? data.padreId.value : this.padreId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      orden: data.orden.present ? data.orden.value : this.orden,
      archivada: data.archivada.present ? data.archivada.value : this.archivada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Categoria(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('libroId: $libroId, ')
          ..write('padreId: $padreId, ')
          ..write('tipo: $tipo, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('orden: $orden, ')
          ..write('archivada: $archivada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, creadoEn, actualizadoEn, eliminadoEn,
      libroId, padreId, tipo, nombre, icono, color, orden, archivada);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Categoria &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.libroId == this.libroId &&
          other.padreId == this.padreId &&
          other.tipo == this.tipo &&
          other.nombre == this.nombre &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.orden == this.orden &&
          other.archivada == this.archivada);
}

class CategoriasCompanion extends UpdateCompanion<Categoria> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> libroId;
  final Value<String?> padreId;
  final Value<TipoCategoria> tipo;
  final Value<String> nombre;
  final Value<String?> icono;
  final Value<int?> color;
  final Value<int> orden;
  final Value<bool> archivada;
  final Value<int> rowid;
  const CategoriasCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.libroId = const Value.absent(),
    this.padreId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.nombre = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.orden = const Value.absent(),
    this.archivada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriasCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String libroId,
    this.padreId = const Value.absent(),
    required TipoCategoria tipo,
    required String nombre,
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.orden = const Value.absent(),
    this.archivada = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        libroId = Value(libroId),
        tipo = Value(tipo),
        nombre = Value(nombre);
  static Insertable<Categoria> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? libroId,
    Expression<String>? padreId,
    Expression<String>? tipo,
    Expression<String>? nombre,
    Expression<String>? icono,
    Expression<int>? color,
    Expression<int>? orden,
    Expression<bool>? archivada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (libroId != null) 'libro_id': libroId,
      if (padreId != null) 'padre_id': padreId,
      if (tipo != null) 'tipo': tipo,
      if (nombre != null) 'nombre': nombre,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (orden != null) 'orden': orden,
      if (archivada != null) 'archivada': archivada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriasCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? libroId,
      Value<String?>? padreId,
      Value<TipoCategoria>? tipo,
      Value<String>? nombre,
      Value<String?>? icono,
      Value<int?>? color,
      Value<int>? orden,
      Value<bool>? archivada,
      Value<int>? rowid}) {
    return CategoriasCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      libroId: libroId ?? this.libroId,
      padreId: padreId ?? this.padreId,
      tipo: tipo ?? this.tipo,
      nombre: nombre ?? this.nombre,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      orden: orden ?? this.orden,
      archivada: archivada ?? this.archivada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (libroId.present) {
      map['libro_id'] = Variable<String>(libroId.value);
    }
    if (padreId.present) {
      map['padre_id'] = Variable<String>(padreId.value);
    }
    if (tipo.present) {
      map['tipo'] =
          Variable<String>($CategoriasTable.$convertertipo.toSql(tipo.value));
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (archivada.present) {
      map['archivada'] = Variable<bool>(archivada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('libroId: $libroId, ')
          ..write('padreId: $padreId, ')
          ..write('tipo: $tipo, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('orden: $orden, ')
          ..write('archivada: $archivada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovimientosTable extends Movimientos
    with TableInfo<$MovimientosTable, Movimiento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovimientosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _libroIdMeta =
      const VerificationMeta('libroId');
  @override
  late final GeneratedColumn<String> libroId = GeneratedColumn<String>(
      'libro_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES libros (id)'));
  @override
  late final GeneratedColumnWithTypeConverter<TipoMovimiento, String> tipo =
      GeneratedColumn<String>('tipo', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TipoMovimiento>($MovimientosTable.$convertertipo);
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<int> fecha = GeneratedColumn<int>(
      'fecha', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _cuentaIdMeta =
      const VerificationMeta('cuentaId');
  @override
  late final GeneratedColumn<String> cuentaId = GeneratedColumn<String>(
      'cuenta_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cuentas (id)'));
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
      'monto', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoriaIdMeta =
      const VerificationMeta('categoriaId');
  @override
  late final GeneratedColumn<String> categoriaId = GeneratedColumn<String>(
      'categoria_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categorias (id)'));
  static const VerificationMeta _cuentaDestinoIdMeta =
      const VerificationMeta('cuentaDestinoId');
  @override
  late final GeneratedColumn<String> cuentaDestinoId = GeneratedColumn<String>(
      'cuenta_destino_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES cuentas (id)'));
  static const VerificationMeta _divididoMeta =
      const VerificationMeta('dividido');
  @override
  late final GeneratedColumn<bool> dividido = GeneratedColumn<bool>(
      'dividido', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("dividido" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
      'nota', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        creadoEn,
        actualizadoEn,
        eliminadoEn,
        libroId,
        tipo,
        fecha,
        cuentaId,
        monto,
        categoriaId,
        cuentaDestinoId,
        dividido,
        nota
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimientos';
  @override
  VerificationContext validateIntegrity(Insertable<Movimiento> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('libro_id')) {
      context.handle(_libroIdMeta,
          libroId.isAcceptableOrUnknown(data['libro_id']!, _libroIdMeta));
    } else if (isInserting) {
      context.missing(_libroIdMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
          _fechaMeta, fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta));
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('cuenta_id')) {
      context.handle(_cuentaIdMeta,
          cuentaId.isAcceptableOrUnknown(data['cuenta_id']!, _cuentaIdMeta));
    } else if (isInserting) {
      context.missing(_cuentaIdMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
          _montoMeta, monto.isAcceptableOrUnknown(data['monto']!, _montoMeta));
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
          _categoriaIdMeta,
          categoriaId.isAcceptableOrUnknown(
              data['categoria_id']!, _categoriaIdMeta));
    }
    if (data.containsKey('cuenta_destino_id')) {
      context.handle(
          _cuentaDestinoIdMeta,
          cuentaDestinoId.isAcceptableOrUnknown(
              data['cuenta_destino_id']!, _cuentaDestinoIdMeta));
    }
    if (data.containsKey('dividido')) {
      context.handle(_divididoMeta,
          dividido.isAcceptableOrUnknown(data['dividido']!, _divididoMeta));
    }
    if (data.containsKey('nota')) {
      context.handle(
          _notaMeta, nota.isAcceptableOrUnknown(data['nota']!, _notaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Movimiento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Movimiento(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      libroId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}libro_id'])!,
      tipo: $MovimientosTable.$convertertipo.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!),
      fecha: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fecha'])!,
      cuentaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cuenta_id'])!,
      monto: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}monto'])!,
      categoriaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}categoria_id']),
      cuentaDestinoId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cuenta_destino_id']),
      dividido: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}dividido'])!,
      nota: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nota']),
    );
  }

  @override
  $MovimientosTable createAlias(String alias) {
    return $MovimientosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoMovimiento, String, String> $convertertipo =
      const EnumNameConverter<TipoMovimiento>(TipoMovimiento.values);
}

class Movimiento extends DataClass implements Insertable<Movimiento> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String libroId;
  final TipoMovimiento tipo;

  /// Instante del movimiento en ms UTC.
  final int fecha;
  final String cuentaId;

  /// Unidad mínima. Positivo siempre, salvo en ajustes (con signo, ≠ 0).
  final int monto;
  final String? categoriaId;
  final String? cuentaDestinoId;
  final bool dividido;
  final String? nota;
  const Movimiento(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.libroId,
      required this.tipo,
      required this.fecha,
      required this.cuentaId,
      required this.monto,
      this.categoriaId,
      this.cuentaDestinoId,
      required this.dividido,
      this.nota});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['libro_id'] = Variable<String>(libroId);
    {
      map['tipo'] =
          Variable<String>($MovimientosTable.$convertertipo.toSql(tipo));
    }
    map['fecha'] = Variable<int>(fecha);
    map['cuenta_id'] = Variable<String>(cuentaId);
    map['monto'] = Variable<int>(monto);
    if (!nullToAbsent || categoriaId != null) {
      map['categoria_id'] = Variable<String>(categoriaId);
    }
    if (!nullToAbsent || cuentaDestinoId != null) {
      map['cuenta_destino_id'] = Variable<String>(cuentaDestinoId);
    }
    map['dividido'] = Variable<bool>(dividido);
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    return map;
  }

  MovimientosCompanion toCompanion(bool nullToAbsent) {
    return MovimientosCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      libroId: Value(libroId),
      tipo: Value(tipo),
      fecha: Value(fecha),
      cuentaId: Value(cuentaId),
      monto: Value(monto),
      categoriaId: categoriaId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoriaId),
      cuentaDestinoId: cuentaDestinoId == null && nullToAbsent
          ? const Value.absent()
          : Value(cuentaDestinoId),
      dividido: Value(dividido),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
    );
  }

  factory Movimiento.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Movimiento(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      libroId: serializer.fromJson<String>(json['libroId']),
      tipo: $MovimientosTable.$convertertipo
          .fromJson(serializer.fromJson<String>(json['tipo'])),
      fecha: serializer.fromJson<int>(json['fecha']),
      cuentaId: serializer.fromJson<String>(json['cuentaId']),
      monto: serializer.fromJson<int>(json['monto']),
      categoriaId: serializer.fromJson<String?>(json['categoriaId']),
      cuentaDestinoId: serializer.fromJson<String?>(json['cuentaDestinoId']),
      dividido: serializer.fromJson<bool>(json['dividido']),
      nota: serializer.fromJson<String?>(json['nota']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'libroId': serializer.toJson<String>(libroId),
      'tipo': serializer
          .toJson<String>($MovimientosTable.$convertertipo.toJson(tipo)),
      'fecha': serializer.toJson<int>(fecha),
      'cuentaId': serializer.toJson<String>(cuentaId),
      'monto': serializer.toJson<int>(monto),
      'categoriaId': serializer.toJson<String?>(categoriaId),
      'cuentaDestinoId': serializer.toJson<String?>(cuentaDestinoId),
      'dividido': serializer.toJson<bool>(dividido),
      'nota': serializer.toJson<String?>(nota),
    };
  }

  Movimiento copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? libroId,
          TipoMovimiento? tipo,
          int? fecha,
          String? cuentaId,
          int? monto,
          Value<String?> categoriaId = const Value.absent(),
          Value<String?> cuentaDestinoId = const Value.absent(),
          bool? dividido,
          Value<String?> nota = const Value.absent()}) =>
      Movimiento(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        libroId: libroId ?? this.libroId,
        tipo: tipo ?? this.tipo,
        fecha: fecha ?? this.fecha,
        cuentaId: cuentaId ?? this.cuentaId,
        monto: monto ?? this.monto,
        categoriaId: categoriaId.present ? categoriaId.value : this.categoriaId,
        cuentaDestinoId: cuentaDestinoId.present
            ? cuentaDestinoId.value
            : this.cuentaDestinoId,
        dividido: dividido ?? this.dividido,
        nota: nota.present ? nota.value : this.nota,
      );
  Movimiento copyWithCompanion(MovimientosCompanion data) {
    return Movimiento(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      libroId: data.libroId.present ? data.libroId.value : this.libroId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      cuentaId: data.cuentaId.present ? data.cuentaId.value : this.cuentaId,
      monto: data.monto.present ? data.monto.value : this.monto,
      categoriaId:
          data.categoriaId.present ? data.categoriaId.value : this.categoriaId,
      cuentaDestinoId: data.cuentaDestinoId.present
          ? data.cuentaDestinoId.value
          : this.cuentaDestinoId,
      dividido: data.dividido.present ? data.dividido.value : this.dividido,
      nota: data.nota.present ? data.nota.value : this.nota,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Movimiento(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('libroId: $libroId, ')
          ..write('tipo: $tipo, ')
          ..write('fecha: $fecha, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('monto: $monto, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('cuentaDestinoId: $cuentaDestinoId, ')
          ..write('dividido: $dividido, ')
          ..write('nota: $nota')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      creadoEn,
      actualizadoEn,
      eliminadoEn,
      libroId,
      tipo,
      fecha,
      cuentaId,
      monto,
      categoriaId,
      cuentaDestinoId,
      dividido,
      nota);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Movimiento &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.libroId == this.libroId &&
          other.tipo == this.tipo &&
          other.fecha == this.fecha &&
          other.cuentaId == this.cuentaId &&
          other.monto == this.monto &&
          other.categoriaId == this.categoriaId &&
          other.cuentaDestinoId == this.cuentaDestinoId &&
          other.dividido == this.dividido &&
          other.nota == this.nota);
}

class MovimientosCompanion extends UpdateCompanion<Movimiento> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> libroId;
  final Value<TipoMovimiento> tipo;
  final Value<int> fecha;
  final Value<String> cuentaId;
  final Value<int> monto;
  final Value<String?> categoriaId;
  final Value<String?> cuentaDestinoId;
  final Value<bool> dividido;
  final Value<String?> nota;
  final Value<int> rowid;
  const MovimientosCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.libroId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.cuentaId = const Value.absent(),
    this.monto = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.cuentaDestinoId = const Value.absent(),
    this.dividido = const Value.absent(),
    this.nota = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovimientosCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String libroId,
    required TipoMovimiento tipo,
    required int fecha,
    required String cuentaId,
    required int monto,
    this.categoriaId = const Value.absent(),
    this.cuentaDestinoId = const Value.absent(),
    this.dividido = const Value.absent(),
    this.nota = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        libroId = Value(libroId),
        tipo = Value(tipo),
        fecha = Value(fecha),
        cuentaId = Value(cuentaId),
        monto = Value(monto);
  static Insertable<Movimiento> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? libroId,
    Expression<String>? tipo,
    Expression<int>? fecha,
    Expression<String>? cuentaId,
    Expression<int>? monto,
    Expression<String>? categoriaId,
    Expression<String>? cuentaDestinoId,
    Expression<bool>? dividido,
    Expression<String>? nota,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (libroId != null) 'libro_id': libroId,
      if (tipo != null) 'tipo': tipo,
      if (fecha != null) 'fecha': fecha,
      if (cuentaId != null) 'cuenta_id': cuentaId,
      if (monto != null) 'monto': monto,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (cuentaDestinoId != null) 'cuenta_destino_id': cuentaDestinoId,
      if (dividido != null) 'dividido': dividido,
      if (nota != null) 'nota': nota,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovimientosCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? libroId,
      Value<TipoMovimiento>? tipo,
      Value<int>? fecha,
      Value<String>? cuentaId,
      Value<int>? monto,
      Value<String?>? categoriaId,
      Value<String?>? cuentaDestinoId,
      Value<bool>? dividido,
      Value<String?>? nota,
      Value<int>? rowid}) {
    return MovimientosCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      libroId: libroId ?? this.libroId,
      tipo: tipo ?? this.tipo,
      fecha: fecha ?? this.fecha,
      cuentaId: cuentaId ?? this.cuentaId,
      monto: monto ?? this.monto,
      categoriaId: categoriaId ?? this.categoriaId,
      cuentaDestinoId: cuentaDestinoId ?? this.cuentaDestinoId,
      dividido: dividido ?? this.dividido,
      nota: nota ?? this.nota,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (libroId.present) {
      map['libro_id'] = Variable<String>(libroId.value);
    }
    if (tipo.present) {
      map['tipo'] =
          Variable<String>($MovimientosTable.$convertertipo.toSql(tipo.value));
    }
    if (fecha.present) {
      map['fecha'] = Variable<int>(fecha.value);
    }
    if (cuentaId.present) {
      map['cuenta_id'] = Variable<String>(cuentaId.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<String>(categoriaId.value);
    }
    if (cuentaDestinoId.present) {
      map['cuenta_destino_id'] = Variable<String>(cuentaDestinoId.value);
    }
    if (dividido.present) {
      map['dividido'] = Variable<bool>(dividido.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovimientosCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('libroId: $libroId, ')
          ..write('tipo: $tipo, ')
          ..write('fecha: $fecha, ')
          ..write('cuentaId: $cuentaId, ')
          ..write('monto: $monto, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('cuentaDestinoId: $cuentaDestinoId, ')
          ..write('dividido: $dividido, ')
          ..write('nota: $nota, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovimientoPartesTable extends MovimientoPartes
    with TableInfo<$MovimientoPartesTable, MovimientoParte> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovimientoPartesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _movimientoIdMeta =
      const VerificationMeta('movimientoId');
  @override
  late final GeneratedColumn<String> movimientoId = GeneratedColumn<String>(
      'movimiento_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES movimientos (id)'));
  static const VerificationMeta _categoriaIdMeta =
      const VerificationMeta('categoriaId');
  @override
  late final GeneratedColumn<String> categoriaId = GeneratedColumn<String>(
      'categoria_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categorias (id)'));
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<int> monto = GeneratedColumn<int>(
      'monto', aliasedName, false,
      check: () => ComparableExpr(monto).isBiggerThanValue(0),
      type: DriftSqlType.int,
      requiredDuringInsert: true);
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
      'nota', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        creadoEn,
        actualizadoEn,
        eliminadoEn,
        movimientoId,
        categoriaId,
        monto,
        nota
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movimiento_partes';
  @override
  VerificationContext validateIntegrity(Insertable<MovimientoParte> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('movimiento_id')) {
      context.handle(
          _movimientoIdMeta,
          movimientoId.isAcceptableOrUnknown(
              data['movimiento_id']!, _movimientoIdMeta));
    } else if (isInserting) {
      context.missing(_movimientoIdMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
          _categoriaIdMeta,
          categoriaId.isAcceptableOrUnknown(
              data['categoria_id']!, _categoriaIdMeta));
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
          _montoMeta, monto.isAcceptableOrUnknown(data['monto']!, _montoMeta));
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('nota')) {
      context.handle(
          _notaMeta, nota.isAcceptableOrUnknown(data['nota']!, _notaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovimientoParte map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovimientoParte(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      movimientoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}movimiento_id'])!,
      categoriaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}categoria_id'])!,
      monto: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}monto'])!,
      nota: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nota']),
    );
  }

  @override
  $MovimientoPartesTable createAlias(String alias) {
    return $MovimientoPartesTable(attachedDatabase, alias);
  }
}

class MovimientoParte extends DataClass implements Insertable<MovimientoParte> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String movimientoId;
  final String categoriaId;
  final int monto;
  final String? nota;
  const MovimientoParte(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.movimientoId,
      required this.categoriaId,
      required this.monto,
      this.nota});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['movimiento_id'] = Variable<String>(movimientoId);
    map['categoria_id'] = Variable<String>(categoriaId);
    map['monto'] = Variable<int>(monto);
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    return map;
  }

  MovimientoPartesCompanion toCompanion(bool nullToAbsent) {
    return MovimientoPartesCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      movimientoId: Value(movimientoId),
      categoriaId: Value(categoriaId),
      monto: Value(monto),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
    );
  }

  factory MovimientoParte.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovimientoParte(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      movimientoId: serializer.fromJson<String>(json['movimientoId']),
      categoriaId: serializer.fromJson<String>(json['categoriaId']),
      monto: serializer.fromJson<int>(json['monto']),
      nota: serializer.fromJson<String?>(json['nota']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'movimientoId': serializer.toJson<String>(movimientoId),
      'categoriaId': serializer.toJson<String>(categoriaId),
      'monto': serializer.toJson<int>(monto),
      'nota': serializer.toJson<String?>(nota),
    };
  }

  MovimientoParte copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? movimientoId,
          String? categoriaId,
          int? monto,
          Value<String?> nota = const Value.absent()}) =>
      MovimientoParte(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        movimientoId: movimientoId ?? this.movimientoId,
        categoriaId: categoriaId ?? this.categoriaId,
        monto: monto ?? this.monto,
        nota: nota.present ? nota.value : this.nota,
      );
  MovimientoParte copyWithCompanion(MovimientoPartesCompanion data) {
    return MovimientoParte(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      movimientoId: data.movimientoId.present
          ? data.movimientoId.value
          : this.movimientoId,
      categoriaId:
          data.categoriaId.present ? data.categoriaId.value : this.categoriaId,
      monto: data.monto.present ? data.monto.value : this.monto,
      nota: data.nota.present ? data.nota.value : this.nota,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovimientoParte(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('movimientoId: $movimientoId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('monto: $monto, ')
          ..write('nota: $nota')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, creadoEn, actualizadoEn, eliminadoEn,
      movimientoId, categoriaId, monto, nota);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovimientoParte &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.movimientoId == this.movimientoId &&
          other.categoriaId == this.categoriaId &&
          other.monto == this.monto &&
          other.nota == this.nota);
}

class MovimientoPartesCompanion extends UpdateCompanion<MovimientoParte> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> movimientoId;
  final Value<String> categoriaId;
  final Value<int> monto;
  final Value<String?> nota;
  final Value<int> rowid;
  const MovimientoPartesCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.movimientoId = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.monto = const Value.absent(),
    this.nota = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovimientoPartesCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String movimientoId,
    required String categoriaId,
    required int monto,
    this.nota = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        movimientoId = Value(movimientoId),
        categoriaId = Value(categoriaId),
        monto = Value(monto);
  static Insertable<MovimientoParte> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? movimientoId,
    Expression<String>? categoriaId,
    Expression<int>? monto,
    Expression<String>? nota,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (movimientoId != null) 'movimiento_id': movimientoId,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (monto != null) 'monto': monto,
      if (nota != null) 'nota': nota,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovimientoPartesCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? movimientoId,
      Value<String>? categoriaId,
      Value<int>? monto,
      Value<String?>? nota,
      Value<int>? rowid}) {
    return MovimientoPartesCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      movimientoId: movimientoId ?? this.movimientoId,
      categoriaId: categoriaId ?? this.categoriaId,
      monto: monto ?? this.monto,
      nota: nota ?? this.nota,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (movimientoId.present) {
      map['movimiento_id'] = Variable<String>(movimientoId.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<String>(categoriaId.value);
    }
    if (monto.present) {
      map['monto'] = Variable<int>(monto.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovimientoPartesCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('movimientoId: $movimientoId, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('monto: $monto, ')
          ..write('nota: $nota, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AjustesTable extends Ajustes with TableInfo<$AjustesTable, Ajuste> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AjustesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<int> creadoEn = GeneratedColumn<int>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<int> actualizadoEn = GeneratedColumn<int>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _eliminadoEnMeta =
      const VerificationMeta('eliminadoEn');
  @override
  late final GeneratedColumn<int> eliminadoEn = GeneratedColumn<int>(
      'eliminado_en', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _claveMeta = const VerificationMeta('clave');
  @override
  late final GeneratedColumn<String> clave = GeneratedColumn<String>(
      'clave', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
      'valor', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, creadoEn, actualizadoEn, eliminadoEn, clave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ajustes';
  @override
  VerificationContext validateIntegrity(Insertable<Ajuste> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
          _eliminadoEnMeta,
          eliminadoEn.isAcceptableOrUnknown(
              data['eliminado_en']!, _eliminadoEnMeta));
    }
    if (data.containsKey('clave')) {
      context.handle(
          _claveMeta, clave.isAcceptableOrUnknown(data['clave']!, _claveMeta));
    } else if (isInserting) {
      context.missing(_claveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
          _valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ajuste map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ajuste(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actualizado_en'])!,
      eliminadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}eliminado_en']),
      clave: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}clave'])!,
      valor: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}valor'])!,
    );
  }

  @override
  $AjustesTable createAlias(String alias) {
    return $AjustesTable(attachedDatabase, alias);
  }
}

class Ajuste extends DataClass implements Insertable<Ajuste> {
  final String id;
  final int creadoEn;
  final int actualizadoEn;
  final int? eliminadoEn;
  final String clave;
  final String valor;
  const Ajuste(
      {required this.id,
      required this.creadoEn,
      required this.actualizadoEn,
      this.eliminadoEn,
      required this.clave,
      required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['creado_en'] = Variable<int>(creadoEn);
    map['actualizado_en'] = Variable<int>(actualizadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<int>(eliminadoEn);
    }
    map['clave'] = Variable<String>(clave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  AjustesCompanion toCompanion(bool nullToAbsent) {
    return AjustesCompanion(
      id: Value(id),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      clave: Value(clave),
      valor: Value(valor),
    );
  }

  factory Ajuste.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ajuste(
      id: serializer.fromJson<String>(json['id']),
      creadoEn: serializer.fromJson<int>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<int>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<int?>(json['eliminadoEn']),
      clave: serializer.fromJson<String>(json['clave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'creadoEn': serializer.toJson<int>(creadoEn),
      'actualizadoEn': serializer.toJson<int>(actualizadoEn),
      'eliminadoEn': serializer.toJson<int?>(eliminadoEn),
      'clave': serializer.toJson<String>(clave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  Ajuste copyWith(
          {String? id,
          int? creadoEn,
          int? actualizadoEn,
          Value<int?> eliminadoEn = const Value.absent(),
          String? clave,
          String? valor}) =>
      Ajuste(
        id: id ?? this.id,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
        eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
        clave: clave ?? this.clave,
        valor: valor ?? this.valor,
      );
  Ajuste copyWithCompanion(AjustesCompanion data) {
    return Ajuste(
      id: data.id.present ? data.id.value : this.id,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn:
          data.eliminadoEn.present ? data.eliminadoEn.value : this.eliminadoEn,
      clave: data.clave.present ? data.clave.value : this.clave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ajuste(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('clave: $clave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, creadoEn, actualizadoEn, eliminadoEn, clave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ajuste &&
          other.id == this.id &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.clave == this.clave &&
          other.valor == this.valor);
}

class AjustesCompanion extends UpdateCompanion<Ajuste> {
  final Value<String> id;
  final Value<int> creadoEn;
  final Value<int> actualizadoEn;
  final Value<int?> eliminadoEn;
  final Value<String> clave;
  final Value<String> valor;
  final Value<int> rowid;
  const AjustesCompanion({
    this.id = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.clave = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AjustesCompanion.insert({
    required String id,
    required int creadoEn,
    required int actualizadoEn,
    this.eliminadoEn = const Value.absent(),
    required String clave,
    required String valor,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn),
        clave = Value(clave),
        valor = Value(valor);
  static Insertable<Ajuste> custom({
    Expression<String>? id,
    Expression<int>? creadoEn,
    Expression<int>? actualizadoEn,
    Expression<int>? eliminadoEn,
    Expression<String>? clave,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (clave != null) 'clave': clave,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AjustesCompanion copyWith(
      {Value<String>? id,
      Value<int>? creadoEn,
      Value<int>? actualizadoEn,
      Value<int?>? eliminadoEn,
      Value<String>? clave,
      Value<String>? valor,
      Value<int>? rowid}) {
    return AjustesCompanion(
      id: id ?? this.id,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      clave: clave ?? this.clave,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<int>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<int>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<int>(eliminadoEn.value);
    }
    if (clave.present) {
      map['clave'] = Variable<String>(clave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AjustesCompanion(')
          ..write('id: $id, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('clave: $clave, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MonedasTable monedas = $MonedasTable(this);
  late final $LibrosTable libros = $LibrosTable(this);
  late final $CuentasTable cuentas = $CuentasTable(this);
  late final $CategoriasTable categorias = $CategoriasTable(this);
  late final $MovimientosTable movimientos = $MovimientosTable(this);
  late final $MovimientoPartesTable movimientoPartes =
      $MovimientoPartesTable(this);
  late final $AjustesTable ajustes = $AjustesTable(this);
  late final Index idxCuentasLibro = Index('idx_cuentas_libro',
      'CREATE INDEX idx_cuentas_libro ON cuentas (libro_id)');
  late final Index idxCategoriasLibro = Index('idx_categorias_libro',
      'CREATE INDEX idx_categorias_libro ON categorias (libro_id)');
  late final Index idxMovimientosLibroFecha = Index(
      'idx_movimientos_libro_fecha',
      'CREATE INDEX idx_movimientos_libro_fecha ON movimientos (libro_id, fecha)');
  late final Index idxMovimientosCuenta = Index('idx_movimientos_cuenta',
      'CREATE INDEX idx_movimientos_cuenta ON movimientos (cuenta_id)');
  late final Index idxMovimientosCuentaDestino = Index(
      'idx_movimientos_cuenta_destino',
      'CREATE INDEX idx_movimientos_cuenta_destino ON movimientos (cuenta_destino_id)');
  late final Index idxMovimientosCategoria = Index('idx_movimientos_categoria',
      'CREATE INDEX idx_movimientos_categoria ON movimientos (categoria_id)');
  late final Index idxPartesMovimiento = Index('idx_partes_movimiento',
      'CREATE INDEX idx_partes_movimiento ON movimiento_partes (movimiento_id)');
  late final Index idxPartesCategoria = Index('idx_partes_categoria',
      'CREATE INDEX idx_partes_categoria ON movimiento_partes (categoria_id)');
  late final AjustesDao ajustesDao = AjustesDao(this as AppDatabase);
  late final LibrosDao librosDao = LibrosDao(this as AppDatabase);
  late final CuentasDao cuentasDao = CuentasDao(this as AppDatabase);
  late final CategoriasDao categoriasDao = CategoriasDao(this as AppDatabase);
  late final MovimientosDao movimientosDao =
      MovimientosDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        monedas,
        libros,
        cuentas,
        categorias,
        movimientos,
        movimientoPartes,
        ajustes,
        idxCuentasLibro,
        idxCategoriasLibro,
        idxMovimientosLibroFecha,
        idxMovimientosCuenta,
        idxMovimientosCuentaDestino,
        idxMovimientosCategoria,
        idxPartesMovimiento,
        idxPartesCategoria
      ];
}

typedef $$MonedasTableCreateCompanionBuilder = MonedasCompanion Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String codigo,
  required String nombre,
  required String simbolo,
  Value<int> decimales,
  Value<PosicionSimbolo> posicionSimbolo,
  Value<String> separadorMiles,
  Value<String> separadorDecimal,
  Value<int> rowid,
});
typedef $$MonedasTableUpdateCompanionBuilder = MonedasCompanion Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> codigo,
  Value<String> nombre,
  Value<String> simbolo,
  Value<int> decimales,
  Value<PosicionSimbolo> posicionSimbolo,
  Value<String> separadorMiles,
  Value<String> separadorDecimal,
  Value<int> rowid,
});

final class $$MonedasTableReferences
    extends BaseReferences<_$AppDatabase, $MonedasTable, Moneda> {
  $$MonedasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LibrosTable, List<Libro>> _librosRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.libros,
          aliasName: 'monedas__id__libros__moneda_principal_id');

  $$LibrosTableProcessedTableManager get librosRefs {
    final manager = $$LibrosTableTableManager($_db, $_db.libros).filter(
        (f) => f.monedaPrincipalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_librosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CuentasTable, List<Cuenta>> _cuentasRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.cuentas,
          aliasName: 'monedas__id__cuentas__moneda_id');

  $$CuentasTableProcessedTableManager get cuentasRefs {
    final manager = $$CuentasTableTableManager($_db, $_db.cuentas)
        .filter((f) => f.monedaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_cuentasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MonedasTableFilterComposer
    extends Composer<_$AppDatabase, $MonedasTable> {
  $$MonedasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get codigo => $composableBuilder(
      column: $table.codigo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get simbolo => $composableBuilder(
      column: $table.simbolo, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get decimales => $composableBuilder(
      column: $table.decimales, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<PosicionSimbolo, PosicionSimbolo, String>
      get posicionSimbolo => $composableBuilder(
          column: $table.posicionSimbolo,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get separadorMiles => $composableBuilder(
      column: $table.separadorMiles,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get separadorDecimal => $composableBuilder(
      column: $table.separadorDecimal,
      builder: (column) => ColumnFilters(column));

  Expression<bool> librosRefs(
      Expression<bool> Function($$LibrosTableFilterComposer f) f) {
    final $$LibrosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.monedaPrincipalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableFilterComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> cuentasRefs(
      Expression<bool> Function($$CuentasTableFilterComposer f) f) {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.monedaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableFilterComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MonedasTableOrderingComposer
    extends Composer<_$AppDatabase, $MonedasTable> {
  $$MonedasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get codigo => $composableBuilder(
      column: $table.codigo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get simbolo => $composableBuilder(
      column: $table.simbolo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get decimales => $composableBuilder(
      column: $table.decimales, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posicionSimbolo => $composableBuilder(
      column: $table.posicionSimbolo,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get separadorMiles => $composableBuilder(
      column: $table.separadorMiles,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get separadorDecimal => $composableBuilder(
      column: $table.separadorDecimal,
      builder: (column) => ColumnOrderings(column));
}

class $$MonedasTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonedasTable> {
  $$MonedasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get simbolo =>
      $composableBuilder(column: $table.simbolo, builder: (column) => column);

  GeneratedColumn<int> get decimales =>
      $composableBuilder(column: $table.decimales, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PosicionSimbolo, String>
      get posicionSimbolo => $composableBuilder(
          column: $table.posicionSimbolo, builder: (column) => column);

  GeneratedColumn<String> get separadorMiles => $composableBuilder(
      column: $table.separadorMiles, builder: (column) => column);

  GeneratedColumn<String> get separadorDecimal => $composableBuilder(
      column: $table.separadorDecimal, builder: (column) => column);

  Expression<T> librosRefs<T extends Object>(
      Expression<T> Function($$LibrosTableAnnotationComposer a) f) {
    final $$LibrosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.monedaPrincipalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableAnnotationComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> cuentasRefs<T extends Object>(
      Expression<T> Function($$CuentasTableAnnotationComposer a) f) {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.monedaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableAnnotationComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MonedasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MonedasTable,
    Moneda,
    $$MonedasTableFilterComposer,
    $$MonedasTableOrderingComposer,
    $$MonedasTableAnnotationComposer,
    $$MonedasTableCreateCompanionBuilder,
    $$MonedasTableUpdateCompanionBuilder,
    (Moneda, $$MonedasTableReferences),
    Moneda,
    PrefetchHooks Function({bool librosRefs, bool cuentasRefs})> {
  $$MonedasTableTableManager(_$AppDatabase db, $MonedasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonedasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonedasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonedasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> codigo = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String> simbolo = const Value.absent(),
            Value<int> decimales = const Value.absent(),
            Value<PosicionSimbolo> posicionSimbolo = const Value.absent(),
            Value<String> separadorMiles = const Value.absent(),
            Value<String> separadorDecimal = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MonedasCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            codigo: codigo,
            nombre: nombre,
            simbolo: simbolo,
            decimales: decimales,
            posicionSimbolo: posicionSimbolo,
            separadorMiles: separadorMiles,
            separadorDecimal: separadorDecimal,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String codigo,
            required String nombre,
            required String simbolo,
            Value<int> decimales = const Value.absent(),
            Value<PosicionSimbolo> posicionSimbolo = const Value.absent(),
            Value<String> separadorMiles = const Value.absent(),
            Value<String> separadorDecimal = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MonedasCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            codigo: codigo,
            nombre: nombre,
            simbolo: simbolo,
            decimales: decimales,
            posicionSimbolo: posicionSimbolo,
            separadorMiles: separadorMiles,
            separadorDecimal: separadorDecimal,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$MonedasTable, Moneda>(table),
                    $$MonedasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({librosRefs = false, cuentasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (librosRefs) db.libros,
                if (cuentasRefs) db.cuentas
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (librosRefs)
                    await $_getPrefetchedDataByColumns<Moneda, $MonedasTable,
                            Libro, $LibrosTable>(
                        currentTable: table,
                        referencedTable:
                            $$MonedasTableReferences._librosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MonedasTableReferences(db, table, p0).librosRefs,
                        currentColumn: 'id',
                        referencedColumn: 'moneda_principal_id',
                        typedResults: items),
                  if (cuentasRefs)
                    await $_getPrefetchedDataByColumns<Moneda, $MonedasTable,
                            Cuenta, $CuentasTable>(
                        currentTable: table,
                        referencedTable:
                            $$MonedasTableReferences._cuentasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MonedasTableReferences(db, table, p0).cuentasRefs,
                        currentColumn: 'id',
                        referencedColumn: 'moneda_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MonedasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MonedasTable,
    Moneda,
    $$MonedasTableFilterComposer,
    $$MonedasTableOrderingComposer,
    $$MonedasTableAnnotationComposer,
    $$MonedasTableCreateCompanionBuilder,
    $$MonedasTableUpdateCompanionBuilder,
    (Moneda, $$MonedasTableReferences),
    Moneda,
    PrefetchHooks Function({bool librosRefs, bool cuentasRefs})>;
typedef $$LibrosTableCreateCompanionBuilder = LibrosCompanion Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String nombre,
  required TipoLibro tipo,
  required String monedaPrincipalId,
  Value<String?> icono,
  Value<int?> color,
  Value<int> orden,
  Value<bool> archivado,
  Value<int> rowid,
});
typedef $$LibrosTableUpdateCompanionBuilder = LibrosCompanion Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> nombre,
  Value<TipoLibro> tipo,
  Value<String> monedaPrincipalId,
  Value<String?> icono,
  Value<int?> color,
  Value<int> orden,
  Value<bool> archivado,
  Value<int> rowid,
});

final class $$LibrosTableReferences
    extends BaseReferences<_$AppDatabase, $LibrosTable, Libro> {
  $$LibrosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MonedasTable _monedaPrincipalIdTable(_$AppDatabase db) =>
      db.monedas.createAlias('libros__moneda_principal_id__monedas__id');

  $$MonedasTableProcessedTableManager get monedaPrincipalId {
    final $_column = $_itemColumn<String>('moneda_principal_id')!;

    final manager = $$MonedasTableTableManager($_db, $_db.monedas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_monedaPrincipalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$CuentasTable, List<Cuenta>> _cuentasRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.cuentas,
          aliasName: 'libros__id__cuentas__libro_id');

  $$CuentasTableProcessedTableManager get cuentasRefs {
    final manager = $$CuentasTableTableManager($_db, $_db.cuentas)
        .filter((f) => f.libroId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_cuentasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CategoriasTable, List<Categoria>>
      _categoriasRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.categorias,
              aliasName: 'libros__id__categorias__libro_id');

  $$CategoriasTableProcessedTableManager get categoriasRefs {
    final manager = $$CategoriasTableTableManager($_db, $_db.categorias)
        .filter((f) => f.libroId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_categoriasRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
      _movimientosRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.movimientos,
              aliasName: 'libros__id__movimientos__libro_id');

  $$MovimientosTableProcessedTableManager get movimientosRefs {
    final manager = $$MovimientosTableTableManager($_db, $_db.movimientos)
        .filter((f) => f.libroId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LibrosTableFilterComposer
    extends Composer<_$AppDatabase, $LibrosTable> {
  $$LibrosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoLibro, TipoLibro, String> get tipo =>
      $composableBuilder(
          column: $table.tipo,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orden => $composableBuilder(
      column: $table.orden, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get archivado => $composableBuilder(
      column: $table.archivado, builder: (column) => ColumnFilters(column));

  $$MonedasTableFilterComposer get monedaPrincipalId {
    final $$MonedasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.monedaPrincipalId,
        referencedTable: $db.monedas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MonedasTableFilterComposer(
              $db: $db,
              $table: $db.monedas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> cuentasRefs(
      Expression<bool> Function($$CuentasTableFilterComposer f) f) {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.libroId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableFilterComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> categoriasRefs(
      Expression<bool> Function($$CategoriasTableFilterComposer f) f) {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.libroId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableFilterComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> movimientosRefs(
      Expression<bool> Function($$MovimientosTableFilterComposer f) f) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.libroId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableFilterComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LibrosTableOrderingComposer
    extends Composer<_$AppDatabase, $LibrosTable> {
  $$LibrosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orden => $composableBuilder(
      column: $table.orden, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get archivado => $composableBuilder(
      column: $table.archivado, builder: (column) => ColumnOrderings(column));

  $$MonedasTableOrderingComposer get monedaPrincipalId {
    final $$MonedasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.monedaPrincipalId,
        referencedTable: $db.monedas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MonedasTableOrderingComposer(
              $db: $db,
              $table: $db.monedas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LibrosTableAnnotationComposer
    extends Composer<_$AppDatabase, $LibrosTable> {
  $$LibrosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoLibro, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<bool> get archivado =>
      $composableBuilder(column: $table.archivado, builder: (column) => column);

  $$MonedasTableAnnotationComposer get monedaPrincipalId {
    final $$MonedasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.monedaPrincipalId,
        referencedTable: $db.monedas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MonedasTableAnnotationComposer(
              $db: $db,
              $table: $db.monedas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> cuentasRefs<T extends Object>(
      Expression<T> Function($$CuentasTableAnnotationComposer a) f) {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.libroId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableAnnotationComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> categoriasRefs<T extends Object>(
      Expression<T> Function($$CategoriasTableAnnotationComposer a) f) {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.libroId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableAnnotationComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> movimientosRefs<T extends Object>(
      Expression<T> Function($$MovimientosTableAnnotationComposer a) f) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.libroId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LibrosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LibrosTable,
    Libro,
    $$LibrosTableFilterComposer,
    $$LibrosTableOrderingComposer,
    $$LibrosTableAnnotationComposer,
    $$LibrosTableCreateCompanionBuilder,
    $$LibrosTableUpdateCompanionBuilder,
    (Libro, $$LibrosTableReferences),
    Libro,
    PrefetchHooks Function(
        {bool monedaPrincipalId,
        bool cuentasRefs,
        bool categoriasRefs,
        bool movimientosRefs})> {
  $$LibrosTableTableManager(_$AppDatabase db, $LibrosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LibrosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LibrosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LibrosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<TipoLibro> tipo = const Value.absent(),
            Value<String> monedaPrincipalId = const Value.absent(),
            Value<String?> icono = const Value.absent(),
            Value<int?> color = const Value.absent(),
            Value<int> orden = const Value.absent(),
            Value<bool> archivado = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LibrosCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            nombre: nombre,
            tipo: tipo,
            monedaPrincipalId: monedaPrincipalId,
            icono: icono,
            color: color,
            orden: orden,
            archivado: archivado,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String nombre,
            required TipoLibro tipo,
            required String monedaPrincipalId,
            Value<String?> icono = const Value.absent(),
            Value<int?> color = const Value.absent(),
            Value<int> orden = const Value.absent(),
            Value<bool> archivado = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LibrosCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            nombre: nombre,
            tipo: tipo,
            monedaPrincipalId: monedaPrincipalId,
            icono: icono,
            color: color,
            orden: orden,
            archivado: archivado,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LibrosTable, Libro>(table),
                    $$LibrosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {monedaPrincipalId = false,
              cuentasRefs = false,
              categoriasRefs = false,
              movimientosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cuentasRefs) db.cuentas,
                if (categoriasRefs) db.categorias,
                if (movimientosRefs) db.movimientos
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (monedaPrincipalId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.monedaPrincipalId,
                    referencedTable:
                        $$LibrosTableReferences._monedaPrincipalIdTable(db),
                    referencedColumn:
                        $$LibrosTableReferences._monedaPrincipalIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cuentasRefs)
                    await $_getPrefetchedDataByColumns<Libro, $LibrosTable,
                            Cuenta, $CuentasTable>(
                        currentTable: table,
                        referencedTable:
                            $$LibrosTableReferences._cuentasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LibrosTableReferences(db, table, p0).cuentasRefs,
                        currentColumn: 'id',
                        referencedColumn: 'libro_id',
                        typedResults: items),
                  if (categoriasRefs)
                    await $_getPrefetchedDataByColumns<Libro, $LibrosTable,
                            Categoria, $CategoriasTable>(
                        currentTable: table,
                        referencedTable:
                            $$LibrosTableReferences._categoriasRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LibrosTableReferences(db, table, p0)
                                .categoriasRefs,
                        currentColumn: 'id',
                        referencedColumn: 'libro_id',
                        typedResults: items),
                  if (movimientosRefs)
                    await $_getPrefetchedDataByColumns<Libro, $LibrosTable,
                            Movimiento, $MovimientosTable>(
                        currentTable: table,
                        referencedTable:
                            $$LibrosTableReferences._movimientosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LibrosTableReferences(db, table, p0)
                                .movimientosRefs,
                        currentColumn: 'id',
                        referencedColumn: 'libro_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LibrosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LibrosTable,
    Libro,
    $$LibrosTableFilterComposer,
    $$LibrosTableOrderingComposer,
    $$LibrosTableAnnotationComposer,
    $$LibrosTableCreateCompanionBuilder,
    $$LibrosTableUpdateCompanionBuilder,
    (Libro, $$LibrosTableReferences),
    Libro,
    PrefetchHooks Function(
        {bool monedaPrincipalId,
        bool cuentasRefs,
        bool categoriasRefs,
        bool movimientosRefs})>;
typedef $$CuentasTableCreateCompanionBuilder = CuentasCompanion Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String libroId,
  required String monedaId,
  required String nombre,
  required TipoCuenta tipo,
  Value<int> saldoInicial,
  Value<bool> incluirEnTotal,
  Value<String?> icono,
  Value<int?> color,
  Value<int> orden,
  Value<bool> archivada,
  Value<int> rowid,
});
typedef $$CuentasTableUpdateCompanionBuilder = CuentasCompanion Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> libroId,
  Value<String> monedaId,
  Value<String> nombre,
  Value<TipoCuenta> tipo,
  Value<int> saldoInicial,
  Value<bool> incluirEnTotal,
  Value<String?> icono,
  Value<int?> color,
  Value<int> orden,
  Value<bool> archivada,
  Value<int> rowid,
});

final class $$CuentasTableReferences
    extends BaseReferences<_$AppDatabase, $CuentasTable, Cuenta> {
  $$CuentasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LibrosTable _libroIdTable(_$AppDatabase db) =>
      db.libros.createAlias('cuentas__libro_id__libros__id');

  $$LibrosTableProcessedTableManager get libroId {
    final $_column = $_itemColumn<String>('libro_id')!;

    final manager = $$LibrosTableTableManager($_db, $_db.libros)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_libroIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $MonedasTable _monedaIdTable(_$AppDatabase db) =>
      db.monedas.createAlias('cuentas__moneda_id__monedas__id');

  $$MonedasTableProcessedTableManager get monedaId {
    final $_column = $_itemColumn<String>('moneda_id')!;

    final manager = $$MonedasTableTableManager($_db, $_db.monedas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_monedaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
      _movimientosOrigenTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.movimientos,
              aliasName: 'cuentas__id__movimientos__cuenta_id');

  $$MovimientosTableProcessedTableManager get movimientosOrigen {
    final manager = $$MovimientosTableTableManager($_db, $_db.movimientos)
        .filter((f) => f.cuentaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosOrigenTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
      _movimientosDestinoTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.movimientos,
              aliasName: 'cuentas__id__movimientos__cuenta_destino_id');

  $$MovimientosTableProcessedTableManager get movimientosDestino {
    final manager = $$MovimientosTableTableManager($_db, $_db.movimientos)
        .filter(
            (f) => f.cuentaDestinoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosDestinoTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CuentasTableFilterComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoCuenta, TipoCuenta, String> get tipo =>
      $composableBuilder(
          column: $table.tipo,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get saldoInicial => $composableBuilder(
      column: $table.saldoInicial, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get incluirEnTotal => $composableBuilder(
      column: $table.incluirEnTotal,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orden => $composableBuilder(
      column: $table.orden, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get archivada => $composableBuilder(
      column: $table.archivada, builder: (column) => ColumnFilters(column));

  $$LibrosTableFilterComposer get libroId {
    final $$LibrosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableFilterComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MonedasTableFilterComposer get monedaId {
    final $$MonedasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.monedaId,
        referencedTable: $db.monedas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MonedasTableFilterComposer(
              $db: $db,
              $table: $db.monedas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> movimientosOrigen(
      Expression<bool> Function($$MovimientosTableFilterComposer f) f) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.cuentaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableFilterComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> movimientosDestino(
      Expression<bool> Function($$MovimientosTableFilterComposer f) f) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.cuentaDestinoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableFilterComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CuentasTableOrderingComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get saldoInicial => $composableBuilder(
      column: $table.saldoInicial,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get incluirEnTotal => $composableBuilder(
      column: $table.incluirEnTotal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orden => $composableBuilder(
      column: $table.orden, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get archivada => $composableBuilder(
      column: $table.archivada, builder: (column) => ColumnOrderings(column));

  $$LibrosTableOrderingComposer get libroId {
    final $$LibrosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableOrderingComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MonedasTableOrderingComposer get monedaId {
    final $$MonedasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.monedaId,
        referencedTable: $db.monedas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MonedasTableOrderingComposer(
              $db: $db,
              $table: $db.monedas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CuentasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoCuenta, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get saldoInicial => $composableBuilder(
      column: $table.saldoInicial, builder: (column) => column);

  GeneratedColumn<bool> get incluirEnTotal => $composableBuilder(
      column: $table.incluirEnTotal, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<bool> get archivada =>
      $composableBuilder(column: $table.archivada, builder: (column) => column);

  $$LibrosTableAnnotationComposer get libroId {
    final $$LibrosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableAnnotationComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MonedasTableAnnotationComposer get monedaId {
    final $$MonedasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.monedaId,
        referencedTable: $db.monedas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MonedasTableAnnotationComposer(
              $db: $db,
              $table: $db.monedas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> movimientosOrigen<T extends Object>(
      Expression<T> Function($$MovimientosTableAnnotationComposer a) f) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.cuentaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> movimientosDestino<T extends Object>(
      Expression<T> Function($$MovimientosTableAnnotationComposer a) f) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.cuentaDestinoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CuentasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CuentasTable,
    Cuenta,
    $$CuentasTableFilterComposer,
    $$CuentasTableOrderingComposer,
    $$CuentasTableAnnotationComposer,
    $$CuentasTableCreateCompanionBuilder,
    $$CuentasTableUpdateCompanionBuilder,
    (Cuenta, $$CuentasTableReferences),
    Cuenta,
    PrefetchHooks Function(
        {bool libroId,
        bool monedaId,
        bool movimientosOrigen,
        bool movimientosDestino})> {
  $$CuentasTableTableManager(_$AppDatabase db, $CuentasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CuentasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CuentasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CuentasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> libroId = const Value.absent(),
            Value<String> monedaId = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<TipoCuenta> tipo = const Value.absent(),
            Value<int> saldoInicial = const Value.absent(),
            Value<bool> incluirEnTotal = const Value.absent(),
            Value<String?> icono = const Value.absent(),
            Value<int?> color = const Value.absent(),
            Value<int> orden = const Value.absent(),
            Value<bool> archivada = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CuentasCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            libroId: libroId,
            monedaId: monedaId,
            nombre: nombre,
            tipo: tipo,
            saldoInicial: saldoInicial,
            incluirEnTotal: incluirEnTotal,
            icono: icono,
            color: color,
            orden: orden,
            archivada: archivada,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String libroId,
            required String monedaId,
            required String nombre,
            required TipoCuenta tipo,
            Value<int> saldoInicial = const Value.absent(),
            Value<bool> incluirEnTotal = const Value.absent(),
            Value<String?> icono = const Value.absent(),
            Value<int?> color = const Value.absent(),
            Value<int> orden = const Value.absent(),
            Value<bool> archivada = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CuentasCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            libroId: libroId,
            monedaId: monedaId,
            nombre: nombre,
            tipo: tipo,
            saldoInicial: saldoInicial,
            incluirEnTotal: incluirEnTotal,
            icono: icono,
            color: color,
            orden: orden,
            archivada: archivada,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CuentasTable, Cuenta>(table),
                    $$CuentasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {libroId = false,
              monedaId = false,
              movimientosOrigen = false,
              movimientosDestino = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (movimientosOrigen) db.movimientos,
                if (movimientosDestino) db.movimientos
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (libroId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.libroId,
                    referencedTable: $$CuentasTableReferences._libroIdTable(db),
                    referencedColumn:
                        $$CuentasTableReferences._libroIdTable(db).id,
                  ) as T;
                }
                if (monedaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.monedaId,
                    referencedTable:
                        $$CuentasTableReferences._monedaIdTable(db),
                    referencedColumn:
                        $$CuentasTableReferences._monedaIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (movimientosOrigen)
                    await $_getPrefetchedDataByColumns<Cuenta, $CuentasTable,
                            Movimiento, $MovimientosTable>(
                        currentTable: table,
                        referencedTable: $$CuentasTableReferences
                            ._movimientosOrigenTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CuentasTableReferences(db, table, p0)
                                .movimientosOrigen,
                        currentColumn: 'id',
                        referencedColumn: 'cuenta_id',
                        typedResults: items),
                  if (movimientosDestino)
                    await $_getPrefetchedDataByColumns<Cuenta, $CuentasTable,
                            Movimiento, $MovimientosTable>(
                        currentTable: table,
                        referencedTable: $$CuentasTableReferences
                            ._movimientosDestinoTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CuentasTableReferences(db, table, p0)
                                .movimientosDestino,
                        currentColumn: 'id',
                        referencedColumn: 'cuenta_destino_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CuentasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CuentasTable,
    Cuenta,
    $$CuentasTableFilterComposer,
    $$CuentasTableOrderingComposer,
    $$CuentasTableAnnotationComposer,
    $$CuentasTableCreateCompanionBuilder,
    $$CuentasTableUpdateCompanionBuilder,
    (Cuenta, $$CuentasTableReferences),
    Cuenta,
    PrefetchHooks Function(
        {bool libroId,
        bool monedaId,
        bool movimientosOrigen,
        bool movimientosDestino})>;
typedef $$CategoriasTableCreateCompanionBuilder = CategoriasCompanion Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String libroId,
  Value<String?> padreId,
  required TipoCategoria tipo,
  required String nombre,
  Value<String?> icono,
  Value<int?> color,
  Value<int> orden,
  Value<bool> archivada,
  Value<int> rowid,
});
typedef $$CategoriasTableUpdateCompanionBuilder = CategoriasCompanion Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> libroId,
  Value<String?> padreId,
  Value<TipoCategoria> tipo,
  Value<String> nombre,
  Value<String?> icono,
  Value<int?> color,
  Value<int> orden,
  Value<bool> archivada,
  Value<int> rowid,
});

final class $$CategoriasTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriasTable, Categoria> {
  $$CategoriasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LibrosTable _libroIdTable(_$AppDatabase db) =>
      db.libros.createAlias('categorias__libro_id__libros__id');

  $$LibrosTableProcessedTableManager get libroId {
    final $_column = $_itemColumn<String>('libro_id')!;

    final manager = $$LibrosTableTableManager($_db, $_db.libros)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_libroIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CategoriasTable _padreIdTable(_$AppDatabase db) =>
      db.categorias.createAlias('categorias__padre_id__categorias__id');

  $$CategoriasTableProcessedTableManager? get padreId {
    final $_column = $_itemColumn<String>('padre_id');
    if ($_column == null) return null;
    final manager = $$CategoriasTableTableManager($_db, $_db.categorias)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_padreIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$MovimientosTable, List<Movimiento>>
      _movimientosRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.movimientos,
              aliasName: 'categorias__id__movimientos__categoria_id');

  $$MovimientosTableProcessedTableManager get movimientosRefs {
    final manager = $$MovimientosTableTableManager($_db, $_db.movimientos)
        .filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_movimientosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MovimientoPartesTable, List<MovimientoParte>>
      _movimientoPartesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.movimientoPartes,
              aliasName: 'categorias__id__movimiento_partes__categoria_id');

  $$MovimientoPartesTableProcessedTableManager get movimientoPartesRefs {
    final manager = $$MovimientoPartesTableTableManager(
            $_db, $_db.movimientoPartes)
        .filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_movimientoPartesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CategoriasTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoCategoria, TipoCategoria, String>
      get tipo => $composableBuilder(
          column: $table.tipo,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orden => $composableBuilder(
      column: $table.orden, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get archivada => $composableBuilder(
      column: $table.archivada, builder: (column) => ColumnFilters(column));

  $$LibrosTableFilterComposer get libroId {
    final $$LibrosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableFilterComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableFilterComposer get padreId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.padreId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableFilterComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> movimientosRefs(
      Expression<bool> Function($$MovimientosTableFilterComposer f) f) {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.categoriaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableFilterComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> movimientoPartesRefs(
      Expression<bool> Function($$MovimientoPartesTableFilterComposer f) f) {
    final $$MovimientoPartesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientoPartes,
        getReferencedColumn: (t) => t.categoriaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientoPartesTableFilterComposer(
              $db: $db,
              $table: $db.movimientoPartes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CategoriasTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orden => $composableBuilder(
      column: $table.orden, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get archivada => $composableBuilder(
      column: $table.archivada, builder: (column) => ColumnOrderings(column));

  $$LibrosTableOrderingComposer get libroId {
    final $$LibrosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableOrderingComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableOrderingComposer get padreId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.padreId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableOrderingComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CategoriasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoCategoria, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<bool> get archivada =>
      $composableBuilder(column: $table.archivada, builder: (column) => column);

  $$LibrosTableAnnotationComposer get libroId {
    final $$LibrosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableAnnotationComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableAnnotationComposer get padreId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.padreId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableAnnotationComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> movimientosRefs<T extends Object>(
      Expression<T> Function($$MovimientosTableAnnotationComposer a) f) {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.categoriaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> movimientoPartesRefs<T extends Object>(
      Expression<T> Function($$MovimientoPartesTableAnnotationComposer a) f) {
    final $$MovimientoPartesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientoPartes,
        getReferencedColumn: (t) => t.categoriaId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientoPartesTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientoPartes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CategoriasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriasTable,
    Categoria,
    $$CategoriasTableFilterComposer,
    $$CategoriasTableOrderingComposer,
    $$CategoriasTableAnnotationComposer,
    $$CategoriasTableCreateCompanionBuilder,
    $$CategoriasTableUpdateCompanionBuilder,
    (Categoria, $$CategoriasTableReferences),
    Categoria,
    PrefetchHooks Function(
        {bool libroId,
        bool padreId,
        bool movimientosRefs,
        bool movimientoPartesRefs})> {
  $$CategoriasTableTableManager(_$AppDatabase db, $CategoriasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> libroId = const Value.absent(),
            Value<String?> padreId = const Value.absent(),
            Value<TipoCategoria> tipo = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String?> icono = const Value.absent(),
            Value<int?> color = const Value.absent(),
            Value<int> orden = const Value.absent(),
            Value<bool> archivada = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriasCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            libroId: libroId,
            padreId: padreId,
            tipo: tipo,
            nombre: nombre,
            icono: icono,
            color: color,
            orden: orden,
            archivada: archivada,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String libroId,
            Value<String?> padreId = const Value.absent(),
            required TipoCategoria tipo,
            required String nombre,
            Value<String?> icono = const Value.absent(),
            Value<int?> color = const Value.absent(),
            Value<int> orden = const Value.absent(),
            Value<bool> archivada = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriasCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            libroId: libroId,
            padreId: padreId,
            tipo: tipo,
            nombre: nombre,
            icono: icono,
            color: color,
            orden: orden,
            archivada: archivada,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CategoriasTable, Categoria>(table),
                    $$CategoriasTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {libroId = false,
              padreId = false,
              movimientosRefs = false,
              movimientoPartesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (movimientosRefs) db.movimientos,
                if (movimientoPartesRefs) db.movimientoPartes
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (libroId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.libroId,
                    referencedTable:
                        $$CategoriasTableReferences._libroIdTable(db),
                    referencedColumn:
                        $$CategoriasTableReferences._libroIdTable(db).id,
                  ) as T;
                }
                if (padreId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.padreId,
                    referencedTable:
                        $$CategoriasTableReferences._padreIdTable(db),
                    referencedColumn:
                        $$CategoriasTableReferences._padreIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (movimientosRefs)
                    await $_getPrefetchedDataByColumns<Categoria,
                            $CategoriasTable, Movimiento, $MovimientosTable>(
                        currentTable: table,
                        referencedTable: $$CategoriasTableReferences
                            ._movimientosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CategoriasTableReferences(db, table, p0)
                                .movimientosRefs,
                        currentColumn: 'id',
                        referencedColumn: 'categoria_id',
                        typedResults: items),
                  if (movimientoPartesRefs)
                    await $_getPrefetchedDataByColumns<
                            Categoria,
                            $CategoriasTable,
                            MovimientoParte,
                            $MovimientoPartesTable>(
                        currentTable: table,
                        referencedTable: $$CategoriasTableReferences
                            ._movimientoPartesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CategoriasTableReferences(db, table, p0)
                                .movimientoPartesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'categoria_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CategoriasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriasTable,
    Categoria,
    $$CategoriasTableFilterComposer,
    $$CategoriasTableOrderingComposer,
    $$CategoriasTableAnnotationComposer,
    $$CategoriasTableCreateCompanionBuilder,
    $$CategoriasTableUpdateCompanionBuilder,
    (Categoria, $$CategoriasTableReferences),
    Categoria,
    PrefetchHooks Function(
        {bool libroId,
        bool padreId,
        bool movimientosRefs,
        bool movimientoPartesRefs})>;
typedef $$MovimientosTableCreateCompanionBuilder = MovimientosCompanion
    Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String libroId,
  required TipoMovimiento tipo,
  required int fecha,
  required String cuentaId,
  required int monto,
  Value<String?> categoriaId,
  Value<String?> cuentaDestinoId,
  Value<bool> dividido,
  Value<String?> nota,
  Value<int> rowid,
});
typedef $$MovimientosTableUpdateCompanionBuilder = MovimientosCompanion
    Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> libroId,
  Value<TipoMovimiento> tipo,
  Value<int> fecha,
  Value<String> cuentaId,
  Value<int> monto,
  Value<String?> categoriaId,
  Value<String?> cuentaDestinoId,
  Value<bool> dividido,
  Value<String?> nota,
  Value<int> rowid,
});

final class $$MovimientosTableReferences
    extends BaseReferences<_$AppDatabase, $MovimientosTable, Movimiento> {
  $$MovimientosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LibrosTable _libroIdTable(_$AppDatabase db) =>
      db.libros.createAlias('movimientos__libro_id__libros__id');

  $$LibrosTableProcessedTableManager get libroId {
    final $_column = $_itemColumn<String>('libro_id')!;

    final manager = $$LibrosTableTableManager($_db, $_db.libros)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_libroIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CuentasTable _cuentaIdTable(_$AppDatabase db) =>
      db.cuentas.createAlias('movimientos__cuenta_id__cuentas__id');

  $$CuentasTableProcessedTableManager get cuentaId {
    final $_column = $_itemColumn<String>('cuenta_id')!;

    final manager = $$CuentasTableTableManager($_db, $_db.cuentas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CategoriasTable _categoriaIdTable(_$AppDatabase db) =>
      db.categorias.createAlias('movimientos__categoria_id__categorias__id');

  $$CategoriasTableProcessedTableManager? get categoriaId {
    final $_column = $_itemColumn<String>('categoria_id');
    if ($_column == null) return null;
    final manager = $$CategoriasTableTableManager($_db, $_db.categorias)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CuentasTable _cuentaDestinoIdTable(_$AppDatabase db) =>
      db.cuentas.createAlias('movimientos__cuenta_destino_id__cuentas__id');

  $$CuentasTableProcessedTableManager? get cuentaDestinoId {
    final $_column = $_itemColumn<String>('cuenta_destino_id');
    if ($_column == null) return null;
    final manager = $$CuentasTableTableManager($_db, $_db.cuentas)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cuentaDestinoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$MovimientoPartesTable, List<MovimientoParte>>
      _movimientoPartesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.movimientoPartes,
              aliasName: 'movimientos__id__movimiento_partes__movimiento_id');

  $$MovimientoPartesTableProcessedTableManager get movimientoPartesRefs {
    final manager =
        $$MovimientoPartesTableTableManager($_db, $_db.movimientoPartes).filter(
            (f) => f.movimientoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_movimientoPartesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MovimientosTableFilterComposer
    extends Composer<_$AppDatabase, $MovimientosTable> {
  $$MovimientosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoMovimiento, TipoMovimiento, String>
      get tipo => $composableBuilder(
          column: $table.tipo,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get monto => $composableBuilder(
      column: $table.monto, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get dividido => $composableBuilder(
      column: $table.dividido, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nota => $composableBuilder(
      column: $table.nota, builder: (column) => ColumnFilters(column));

  $$LibrosTableFilterComposer get libroId {
    final $$LibrosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableFilterComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CuentasTableFilterComposer get cuentaId {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cuentaId,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableFilterComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoriaId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableFilterComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CuentasTableFilterComposer get cuentaDestinoId {
    final $$CuentasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cuentaDestinoId,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableFilterComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> movimientoPartesRefs(
      Expression<bool> Function($$MovimientoPartesTableFilterComposer f) f) {
    final $$MovimientoPartesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientoPartes,
        getReferencedColumn: (t) => t.movimientoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientoPartesTableFilterComposer(
              $db: $db,
              $table: $db.movimientoPartes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MovimientosTableOrderingComposer
    extends Composer<_$AppDatabase, $MovimientosTable> {
  $$MovimientosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get monto => $composableBuilder(
      column: $table.monto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get dividido => $composableBuilder(
      column: $table.dividido, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nota => $composableBuilder(
      column: $table.nota, builder: (column) => ColumnOrderings(column));

  $$LibrosTableOrderingComposer get libroId {
    final $$LibrosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableOrderingComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CuentasTableOrderingComposer get cuentaId {
    final $$CuentasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cuentaId,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableOrderingComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoriaId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableOrderingComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CuentasTableOrderingComposer get cuentaDestinoId {
    final $$CuentasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cuentaDestinoId,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableOrderingComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MovimientosTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovimientosTable> {
  $$MovimientosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoMovimiento, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<bool> get dividido =>
      $composableBuilder(column: $table.dividido, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  $$LibrosTableAnnotationComposer get libroId {
    final $$LibrosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.libroId,
        referencedTable: $db.libros,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LibrosTableAnnotationComposer(
              $db: $db,
              $table: $db.libros,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CuentasTableAnnotationComposer get cuentaId {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cuentaId,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableAnnotationComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoriaId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableAnnotationComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CuentasTableAnnotationComposer get cuentaDestinoId {
    final $$CuentasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cuentaDestinoId,
        referencedTable: $db.cuentas,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CuentasTableAnnotationComposer(
              $db: $db,
              $table: $db.cuentas,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> movimientoPartesRefs<T extends Object>(
      Expression<T> Function($$MovimientoPartesTableAnnotationComposer a) f) {
    final $$MovimientoPartesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.movimientoPartes,
        getReferencedColumn: (t) => t.movimientoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientoPartesTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientoPartes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MovimientosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovimientosTable,
    Movimiento,
    $$MovimientosTableFilterComposer,
    $$MovimientosTableOrderingComposer,
    $$MovimientosTableAnnotationComposer,
    $$MovimientosTableCreateCompanionBuilder,
    $$MovimientosTableUpdateCompanionBuilder,
    (Movimiento, $$MovimientosTableReferences),
    Movimiento,
    PrefetchHooks Function(
        {bool libroId,
        bool cuentaId,
        bool categoriaId,
        bool cuentaDestinoId,
        bool movimientoPartesRefs})> {
  $$MovimientosTableTableManager(_$AppDatabase db, $MovimientosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovimientosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovimientosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovimientosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> libroId = const Value.absent(),
            Value<TipoMovimiento> tipo = const Value.absent(),
            Value<int> fecha = const Value.absent(),
            Value<String> cuentaId = const Value.absent(),
            Value<int> monto = const Value.absent(),
            Value<String?> categoriaId = const Value.absent(),
            Value<String?> cuentaDestinoId = const Value.absent(),
            Value<bool> dividido = const Value.absent(),
            Value<String?> nota = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovimientosCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            libroId: libroId,
            tipo: tipo,
            fecha: fecha,
            cuentaId: cuentaId,
            monto: monto,
            categoriaId: categoriaId,
            cuentaDestinoId: cuentaDestinoId,
            dividido: dividido,
            nota: nota,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String libroId,
            required TipoMovimiento tipo,
            required int fecha,
            required String cuentaId,
            required int monto,
            Value<String?> categoriaId = const Value.absent(),
            Value<String?> cuentaDestinoId = const Value.absent(),
            Value<bool> dividido = const Value.absent(),
            Value<String?> nota = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovimientosCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            libroId: libroId,
            tipo: tipo,
            fecha: fecha,
            cuentaId: cuentaId,
            monto: monto,
            categoriaId: categoriaId,
            cuentaDestinoId: cuentaDestinoId,
            dividido: dividido,
            nota: nota,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$MovimientosTable, Movimiento>(table),
                    $$MovimientosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {libroId = false,
              cuentaId = false,
              categoriaId = false,
              cuentaDestinoId = false,
              movimientoPartesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (movimientoPartesRefs) db.movimientoPartes
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (libroId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.libroId,
                    referencedTable:
                        $$MovimientosTableReferences._libroIdTable(db),
                    referencedColumn:
                        $$MovimientosTableReferences._libroIdTable(db).id,
                  ) as T;
                }
                if (cuentaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cuentaId,
                    referencedTable:
                        $$MovimientosTableReferences._cuentaIdTable(db),
                    referencedColumn:
                        $$MovimientosTableReferences._cuentaIdTable(db).id,
                  ) as T;
                }
                if (categoriaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoriaId,
                    referencedTable:
                        $$MovimientosTableReferences._categoriaIdTable(db),
                    referencedColumn:
                        $$MovimientosTableReferences._categoriaIdTable(db).id,
                  ) as T;
                }
                if (cuentaDestinoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cuentaDestinoId,
                    referencedTable:
                        $$MovimientosTableReferences._cuentaDestinoIdTable(db),
                    referencedColumn: $$MovimientosTableReferences
                        ._cuentaDestinoIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (movimientoPartesRefs)
                    await $_getPrefetchedDataByColumns<
                            Movimiento,
                            $MovimientosTable,
                            MovimientoParte,
                            $MovimientoPartesTable>(
                        currentTable: table,
                        referencedTable: $$MovimientosTableReferences
                            ._movimientoPartesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MovimientosTableReferences(db, table, p0)
                                .movimientoPartesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'movimiento_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MovimientosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovimientosTable,
    Movimiento,
    $$MovimientosTableFilterComposer,
    $$MovimientosTableOrderingComposer,
    $$MovimientosTableAnnotationComposer,
    $$MovimientosTableCreateCompanionBuilder,
    $$MovimientosTableUpdateCompanionBuilder,
    (Movimiento, $$MovimientosTableReferences),
    Movimiento,
    PrefetchHooks Function(
        {bool libroId,
        bool cuentaId,
        bool categoriaId,
        bool cuentaDestinoId,
        bool movimientoPartesRefs})>;
typedef $$MovimientoPartesTableCreateCompanionBuilder
    = MovimientoPartesCompanion Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String movimientoId,
  required String categoriaId,
  required int monto,
  Value<String?> nota,
  Value<int> rowid,
});
typedef $$MovimientoPartesTableUpdateCompanionBuilder
    = MovimientoPartesCompanion Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> movimientoId,
  Value<String> categoriaId,
  Value<int> monto,
  Value<String?> nota,
  Value<int> rowid,
});

final class $$MovimientoPartesTableReferences extends BaseReferences<
    _$AppDatabase, $MovimientoPartesTable, MovimientoParte> {
  $$MovimientoPartesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $MovimientosTable _movimientoIdTable(_$AppDatabase db) =>
      db.movimientos
          .createAlias('movimiento_partes__movimiento_id__movimientos__id');

  $$MovimientosTableProcessedTableManager get movimientoId {
    final $_column = $_itemColumn<String>('movimiento_id')!;

    final manager = $$MovimientosTableTableManager($_db, $_db.movimientos)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_movimientoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CategoriasTable _categoriaIdTable(_$AppDatabase db) => db.categorias
      .createAlias('movimiento_partes__categoria_id__categorias__id');

  $$CategoriasTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<String>('categoria_id')!;

    final manager = $$CategoriasTableTableManager($_db, $_db.categorias)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$MovimientoPartesTableFilterComposer
    extends Composer<_$AppDatabase, $MovimientoPartesTable> {
  $$MovimientoPartesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get monto => $composableBuilder(
      column: $table.monto, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nota => $composableBuilder(
      column: $table.nota, builder: (column) => ColumnFilters(column));

  $$MovimientosTableFilterComposer get movimientoId {
    final $$MovimientosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.movimientoId,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableFilterComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableFilterComposer get categoriaId {
    final $$CategoriasTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoriaId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableFilterComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MovimientoPartesTableOrderingComposer
    extends Composer<_$AppDatabase, $MovimientoPartesTable> {
  $$MovimientoPartesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get monto => $composableBuilder(
      column: $table.monto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nota => $composableBuilder(
      column: $table.nota, builder: (column) => ColumnOrderings(column));

  $$MovimientosTableOrderingComposer get movimientoId {
    final $$MovimientosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.movimientoId,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableOrderingComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableOrderingComposer get categoriaId {
    final $$CategoriasTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoriaId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableOrderingComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MovimientoPartesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovimientoPartesTable> {
  $$MovimientoPartesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumn<int> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  $$MovimientosTableAnnotationComposer get movimientoId {
    final $$MovimientosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.movimientoId,
        referencedTable: $db.movimientos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MovimientosTableAnnotationComposer(
              $db: $db,
              $table: $db.movimientos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CategoriasTableAnnotationComposer get categoriaId {
    final $$CategoriasTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoriaId,
        referencedTable: $db.categorias,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriasTableAnnotationComposer(
              $db: $db,
              $table: $db.categorias,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MovimientoPartesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovimientoPartesTable,
    MovimientoParte,
    $$MovimientoPartesTableFilterComposer,
    $$MovimientoPartesTableOrderingComposer,
    $$MovimientoPartesTableAnnotationComposer,
    $$MovimientoPartesTableCreateCompanionBuilder,
    $$MovimientoPartesTableUpdateCompanionBuilder,
    (MovimientoParte, $$MovimientoPartesTableReferences),
    MovimientoParte,
    PrefetchHooks Function({bool movimientoId, bool categoriaId})> {
  $$MovimientoPartesTableTableManager(
      _$AppDatabase db, $MovimientoPartesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovimientoPartesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovimientoPartesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovimientoPartesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> movimientoId = const Value.absent(),
            Value<String> categoriaId = const Value.absent(),
            Value<int> monto = const Value.absent(),
            Value<String?> nota = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovimientoPartesCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            movimientoId: movimientoId,
            categoriaId: categoriaId,
            monto: monto,
            nota: nota,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String movimientoId,
            required String categoriaId,
            required int monto,
            Value<String?> nota = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovimientoPartesCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            movimientoId: movimientoId,
            categoriaId: categoriaId,
            monto: monto,
            nota: nota,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$MovimientoPartesTable, MovimientoParte>(table),
                    $$MovimientoPartesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({movimientoId = false, categoriaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (movimientoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.movimientoId,
                    referencedTable: $$MovimientoPartesTableReferences
                        ._movimientoIdTable(db),
                    referencedColumn: $$MovimientoPartesTableReferences
                        ._movimientoIdTable(db)
                        .id,
                  ) as T;
                }
                if (categoriaId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoriaId,
                    referencedTable:
                        $$MovimientoPartesTableReferences._categoriaIdTable(db),
                    referencedColumn: $$MovimientoPartesTableReferences
                        ._categoriaIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$MovimientoPartesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovimientoPartesTable,
    MovimientoParte,
    $$MovimientoPartesTableFilterComposer,
    $$MovimientoPartesTableOrderingComposer,
    $$MovimientoPartesTableAnnotationComposer,
    $$MovimientoPartesTableCreateCompanionBuilder,
    $$MovimientoPartesTableUpdateCompanionBuilder,
    (MovimientoParte, $$MovimientoPartesTableReferences),
    MovimientoParte,
    PrefetchHooks Function({bool movimientoId, bool categoriaId})>;
typedef $$AjustesTableCreateCompanionBuilder = AjustesCompanion Function({
  required String id,
  required int creadoEn,
  required int actualizadoEn,
  Value<int?> eliminadoEn,
  required String clave,
  required String valor,
  Value<int> rowid,
});
typedef $$AjustesTableUpdateCompanionBuilder = AjustesCompanion Function({
  Value<String> id,
  Value<int> creadoEn,
  Value<int> actualizadoEn,
  Value<int?> eliminadoEn,
  Value<String> clave,
  Value<String> valor,
  Value<int> rowid,
});

class $$AjustesTableFilterComposer
    extends Composer<_$AppDatabase, $AjustesTable> {
  $$AjustesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clave => $composableBuilder(
      column: $table.clave, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnFilters(column));
}

class $$AjustesTableOrderingComposer
    extends Composer<_$AppDatabase, $AjustesTable> {
  $$AjustesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clave => $composableBuilder(
      column: $table.clave, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get valor => $composableBuilder(
      column: $table.valor, builder: (column) => ColumnOrderings(column));
}

class $$AjustesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AjustesTable> {
  $$AjustesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<int> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);

  GeneratedColumn<int> get eliminadoEn => $composableBuilder(
      column: $table.eliminadoEn, builder: (column) => column);

  GeneratedColumn<String> get clave =>
      $composableBuilder(column: $table.clave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$AjustesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AjustesTable,
    Ajuste,
    $$AjustesTableFilterComposer,
    $$AjustesTableOrderingComposer,
    $$AjustesTableAnnotationComposer,
    $$AjustesTableCreateCompanionBuilder,
    $$AjustesTableUpdateCompanionBuilder,
    (Ajuste, BaseReferences<_$AppDatabase, $AjustesTable, Ajuste>),
    Ajuste,
    PrefetchHooks Function()> {
  $$AjustesTableTableManager(_$AppDatabase db, $AjustesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AjustesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AjustesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AjustesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> creadoEn = const Value.absent(),
            Value<int> actualizadoEn = const Value.absent(),
            Value<int?> eliminadoEn = const Value.absent(),
            Value<String> clave = const Value.absent(),
            Value<String> valor = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AjustesCompanion(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            clave: clave,
            valor: valor,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int creadoEn,
            required int actualizadoEn,
            Value<int?> eliminadoEn = const Value.absent(),
            required String clave,
            required String valor,
            Value<int> rowid = const Value.absent(),
          }) =>
              AjustesCompanion.insert(
            id: id,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            eliminadoEn: eliminadoEn,
            clave: clave,
            valor: valor,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AjustesTable, Ajuste>(table),
                    BaseReferences<_$AppDatabase, $AjustesTable, Ajuste>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AjustesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AjustesTable,
    Ajuste,
    $$AjustesTableFilterComposer,
    $$AjustesTableOrderingComposer,
    $$AjustesTableAnnotationComposer,
    $$AjustesTableCreateCompanionBuilder,
    $$AjustesTableUpdateCompanionBuilder,
    (Ajuste, BaseReferences<_$AppDatabase, $AjustesTable, Ajuste>),
    Ajuste,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MonedasTableTableManager get monedas =>
      $$MonedasTableTableManager(_db, _db.monedas);
  $$LibrosTableTableManager get libros =>
      $$LibrosTableTableManager(_db, _db.libros);
  $$CuentasTableTableManager get cuentas =>
      $$CuentasTableTableManager(_db, _db.cuentas);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db, _db.categorias);
  $$MovimientosTableTableManager get movimientos =>
      $$MovimientosTableTableManager(_db, _db.movimientos);
  $$MovimientoPartesTableTableManager get movimientoPartes =>
      $$MovimientoPartesTableTableManager(_db, _db.movimientoPartes);
  $$AjustesTableTableManager get ajustes =>
      $$AjustesTableTableManager(_db, _db.ajustes);
}
