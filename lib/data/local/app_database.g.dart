// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 20),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _isDefaultMeta =
      const VerificationMeta('isDefault');
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
      'is_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_default" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [id, name, type, isDefault];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<CategoryTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(_isDefaultMeta,
          isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      isDefault: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_default'])!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryTableData extends DataClass
    implements Insertable<CategoryTableData> {
  final int id;
  final String name;
  final String type;
  final bool isDefault;
  const CategoryTableData(
      {required this.id,
      required this.name,
      required this.type,
      required this.isDefault});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['is_default'] = Variable<bool>(isDefault);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      isDefault: Value(isDefault),
    );
  }

  factory CategoryTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'isDefault': serializer.toJson<bool>(isDefault),
    };
  }

  CategoryTableData copyWith(
          {int? id, String? name, String? type, bool? isDefault}) =>
      CategoryTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        isDefault: isDefault ?? this.isDefault,
      );
  CategoryTableData copyWithCompanion(CategoriesCompanion data) {
    return CategoryTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, isDefault);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.isDefault == this.isDefault);
}

class CategoriesCompanion extends UpdateCompanion<CategoryTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<bool> isDefault;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.isDefault = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    this.isDefault = const Value.absent(),
  })  : name = Value(name),
        type = Value(type);
  static Insertable<CategoryTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<bool>? isDefault,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (isDefault != null) 'is_default': isDefault,
    });
  }

  CategoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? type,
      Value<bool>? isDefault}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }
}

class $IncomeEntriesTable extends IncomeEntries
    with TableInfo<$IncomeEntriesTable, IncomeEntryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncomeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, amountCents, source, date, note, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'income_entries';
  @override
  VerificationContext validateIntegrity(
      Insertable<IncomeEntryTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncomeEntryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncomeEntryTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $IncomeEntriesTable createAlias(String alias) {
    return $IncomeEntriesTable(attachedDatabase, alias);
  }
}

class IncomeEntryTableData extends DataClass
    implements Insertable<IncomeEntryTableData> {
  final String id;
  final int amountCents;
  final String source;
  final DateTime date;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  const IncomeEntryTableData(
      {required this.id,
      required this.amountCents,
      required this.source,
      required this.date,
      this.note,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['amount_cents'] = Variable<int>(amountCents);
    map['source'] = Variable<String>(source);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  IncomeEntriesCompanion toCompanion(bool nullToAbsent) {
    return IncomeEntriesCompanion(
      id: Value(id),
      amountCents: Value(amountCents),
      source: Value(source),
      date: Value(date),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory IncomeEntryTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncomeEntryTableData(
      id: serializer.fromJson<String>(json['id']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      source: serializer.fromJson<String>(json['source']),
      date: serializer.fromJson<DateTime>(json['date']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'amountCents': serializer.toJson<int>(amountCents),
      'source': serializer.toJson<String>(source),
      'date': serializer.toJson<DateTime>(date),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  IncomeEntryTableData copyWith(
          {String? id,
          int? amountCents,
          String? source,
          DateTime? date,
          Value<String?> note = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      IncomeEntryTableData(
        id: id ?? this.id,
        amountCents: amountCents ?? this.amountCents,
        source: source ?? this.source,
        date: date ?? this.date,
        note: note.present ? note.value : this.note,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  IncomeEntryTableData copyWithCompanion(IncomeEntriesCompanion data) {
    return IncomeEntryTableData(
      id: data.id.present ? data.id.value : this.id,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      source: data.source.present ? data.source.value : this.source,
      date: data.date.present ? data.date.value : this.date,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncomeEntryTableData(')
          ..write('id: $id, ')
          ..write('amountCents: $amountCents, ')
          ..write('source: $source, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, amountCents, source, date, note, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncomeEntryTableData &&
          other.id == this.id &&
          other.amountCents == this.amountCents &&
          other.source == this.source &&
          other.date == this.date &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class IncomeEntriesCompanion extends UpdateCompanion<IncomeEntryTableData> {
  final Value<String> id;
  final Value<int> amountCents;
  final Value<String> source;
  final Value<DateTime> date;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const IncomeEntriesCompanion({
    this.id = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.source = const Value.absent(),
    this.date = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IncomeEntriesCompanion.insert({
    required String id,
    required int amountCents,
    required String source,
    required DateTime date,
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        amountCents = Value(amountCents),
        source = Value(source),
        date = Value(date),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<IncomeEntryTableData> custom({
    Expression<String>? id,
    Expression<int>? amountCents,
    Expression<String>? source,
    Expression<DateTime>? date,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amountCents != null) 'amount_cents': amountCents,
      if (source != null) 'source': source,
      if (date != null) 'date': date,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IncomeEntriesCompanion copyWith(
      {Value<String>? id,
      Value<int>? amountCents,
      Value<String>? source,
      Value<DateTime>? date,
      Value<String?>? note,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return IncomeEntriesCompanion(
      id: id ?? this.id,
      amountCents: amountCents ?? this.amountCents,
      source: source ?? this.source,
      date: date ?? this.date,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncomeEntriesCompanion(')
          ..write('id: $id, ')
          ..write('amountCents: $amountCents, ')
          ..write('source: $source, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpenseEntriesTable extends ExpenseEntries
    with TableInfo<$ExpenseEntriesTable, ExpenseEntryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categories (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        amountCents,
        categoryId,
        date,
        note,
        paymentMethod,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_entries';
  @override
  VerificationContext validateIntegrity(
      Insertable<ExpenseEntryTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseEntryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseEntryTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ExpenseEntriesTable createAlias(String alias) {
    return $ExpenseEntriesTable(attachedDatabase, alias);
  }
}

class ExpenseEntryTableData extends DataClass
    implements Insertable<ExpenseEntryTableData> {
  final String id;
  final int amountCents;
  final int categoryId;
  final DateTime date;
  final String? note;
  final String? paymentMethod;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ExpenseEntryTableData(
      {required this.id,
      required this.amountCents,
      required this.categoryId,
      required this.date,
      this.note,
      this.paymentMethod,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['amount_cents'] = Variable<int>(amountCents);
    map['category_id'] = Variable<int>(categoryId);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || paymentMethod != null) {
      map['payment_method'] = Variable<String>(paymentMethod);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExpenseEntriesCompanion toCompanion(bool nullToAbsent) {
    return ExpenseEntriesCompanion(
      id: Value(id),
      amountCents: Value(amountCents),
      categoryId: Value(categoryId),
      date: Value(date),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      paymentMethod: paymentMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethod),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExpenseEntryTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseEntryTableData(
      id: serializer.fromJson<String>(json['id']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      date: serializer.fromJson<DateTime>(json['date']),
      note: serializer.fromJson<String?>(json['note']),
      paymentMethod: serializer.fromJson<String?>(json['paymentMethod']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'amountCents': serializer.toJson<int>(amountCents),
      'categoryId': serializer.toJson<int>(categoryId),
      'date': serializer.toJson<DateTime>(date),
      'note': serializer.toJson<String?>(note),
      'paymentMethod': serializer.toJson<String?>(paymentMethod),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExpenseEntryTableData copyWith(
          {String? id,
          int? amountCents,
          int? categoryId,
          DateTime? date,
          Value<String?> note = const Value.absent(),
          Value<String?> paymentMethod = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      ExpenseEntryTableData(
        id: id ?? this.id,
        amountCents: amountCents ?? this.amountCents,
        categoryId: categoryId ?? this.categoryId,
        date: date ?? this.date,
        note: note.present ? note.value : this.note,
        paymentMethod:
            paymentMethod.present ? paymentMethod.value : this.paymentMethod,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  ExpenseEntryTableData copyWithCompanion(ExpenseEntriesCompanion data) {
    return ExpenseEntryTableData(
      id: data.id.present ? data.id.value : this.id,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      date: data.date.present ? data.date.value : this.date,
      note: data.note.present ? data.note.value : this.note,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseEntryTableData(')
          ..write('id: $id, ')
          ..write('amountCents: $amountCents, ')
          ..write('categoryId: $categoryId, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, amountCents, categoryId, date, note,
      paymentMethod, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseEntryTableData &&
          other.id == this.id &&
          other.amountCents == this.amountCents &&
          other.categoryId == this.categoryId &&
          other.date == this.date &&
          other.note == this.note &&
          other.paymentMethod == this.paymentMethod &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpenseEntriesCompanion extends UpdateCompanion<ExpenseEntryTableData> {
  final Value<String> id;
  final Value<int> amountCents;
  final Value<int> categoryId;
  final Value<DateTime> date;
  final Value<String?> note;
  final Value<String?> paymentMethod;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ExpenseEntriesCompanion({
    this.id = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.date = const Value.absent(),
    this.note = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpenseEntriesCompanion.insert({
    required String id,
    required int amountCents,
    required int categoryId,
    required DateTime date,
    this.note = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        amountCents = Value(amountCents),
        categoryId = Value(categoryId),
        date = Value(date),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<ExpenseEntryTableData> custom({
    Expression<String>? id,
    Expression<int>? amountCents,
    Expression<int>? categoryId,
    Expression<DateTime>? date,
    Expression<String>? note,
    Expression<String>? paymentMethod,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amountCents != null) 'amount_cents': amountCents,
      if (categoryId != null) 'category_id': categoryId,
      if (date != null) 'date': date,
      if (note != null) 'note': note,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpenseEntriesCompanion copyWith(
      {Value<String>? id,
      Value<int>? amountCents,
      Value<int>? categoryId,
      Value<DateTime>? date,
      Value<String?>? note,
      Value<String?>? paymentMethod,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return ExpenseEntriesCompanion(
      id: id ?? this.id,
      amountCents: amountCents ?? this.amountCents,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      note: note ?? this.note,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseEntriesCompanion(')
          ..write('id: $id, ')
          ..write('amountCents: $amountCents, ')
          ..write('categoryId: $categoryId, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonsTable extends Persons
    with TableInfo<$PersonsTable, PersonTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneNumberMeta =
      const VerificationMeta('phoneNumber');
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
      'phone_number', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, phoneNumber, note, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'persons';
  @override
  VerificationContext validateIntegrity(Insertable<PersonTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
          _phoneNumberMeta,
          phoneNumber.isAcceptableOrUnknown(
              data['phone_number']!, _phoneNumberMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      phoneNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone_number']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PersonsTable createAlias(String alias) {
    return $PersonsTable(attachedDatabase, alias);
  }
}

class PersonTableData extends DataClass implements Insertable<PersonTableData> {
  final int id;
  final String name;
  final String? phoneNumber;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PersonTableData(
      {required this.id,
      required this.name,
      this.phoneNumber,
      this.note,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PersonsCompanion toCompanion(bool nullToAbsent) {
    return PersonsCompanion(
      id: Value(id),
      name: Value(name),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PersonTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PersonTableData copyWith(
          {int? id,
          String? name,
          Value<String?> phoneNumber = const Value.absent(),
          Value<String?> note = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      PersonTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
        note: note.present ? note.value : this.note,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PersonTableData copyWithCompanion(PersonsCompanion data) {
    return PersonTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phoneNumber:
          data.phoneNumber.present ? data.phoneNumber.value : this.phoneNumber,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, phoneNumber, note, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.phoneNumber == this.phoneNumber &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PersonsCompanion extends UpdateCompanion<PersonTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> phoneNumber;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PersonsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PersonsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.phoneNumber = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : name = Value(name),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PersonTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? phoneNumber,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PersonsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String?>? phoneNumber,
      Value<String?>? note,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return PersonsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BorrowedRecordsTable extends BorrowedRecords
    with TableInfo<$BorrowedRecordsTable, BorrowedRecordTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BorrowedRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _personIdMeta =
      const VerificationMeta('personId');
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
      'person_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES persons (id)'));
  static const VerificationMeta _totalAmountCentsMeta =
      const VerificationMeta('totalAmountCents');
  @override
  late final GeneratedColumn<int> totalAmountCents = GeneratedColumn<int>(
      'total_amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        personId,
        totalAmountCents,
        date,
        note,
        status,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'borrowed_records';
  @override
  VerificationContext validateIntegrity(
      Insertable<BorrowedRecordTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(_personIdMeta,
          personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta));
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('total_amount_cents')) {
      context.handle(
          _totalAmountCentsMeta,
          totalAmountCents.isAcceptableOrUnknown(
              data['total_amount_cents']!, _totalAmountCentsMeta));
    } else if (isInserting) {
      context.missing(_totalAmountCentsMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BorrowedRecordTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BorrowedRecordTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      personId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}person_id'])!,
      totalAmountCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_amount_cents'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $BorrowedRecordsTable createAlias(String alias) {
    return $BorrowedRecordsTable(attachedDatabase, alias);
  }
}

class BorrowedRecordTableData extends DataClass
    implements Insertable<BorrowedRecordTableData> {
  final int id;
  final int personId;
  final int totalAmountCents;
  final DateTime date;
  final String? note;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BorrowedRecordTableData(
      {required this.id,
      required this.personId,
      required this.totalAmountCents,
      required this.date,
      this.note,
      required this.status,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['person_id'] = Variable<int>(personId);
    map['total_amount_cents'] = Variable<int>(totalAmountCents);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BorrowedRecordsCompanion toCompanion(bool nullToAbsent) {
    return BorrowedRecordsCompanion(
      id: Value(id),
      personId: Value(personId),
      totalAmountCents: Value(totalAmountCents),
      date: Value(date),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BorrowedRecordTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BorrowedRecordTableData(
      id: serializer.fromJson<int>(json['id']),
      personId: serializer.fromJson<int>(json['personId']),
      totalAmountCents: serializer.fromJson<int>(json['totalAmountCents']),
      date: serializer.fromJson<DateTime>(json['date']),
      note: serializer.fromJson<String?>(json['note']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'personId': serializer.toJson<int>(personId),
      'totalAmountCents': serializer.toJson<int>(totalAmountCents),
      'date': serializer.toJson<DateTime>(date),
      'note': serializer.toJson<String?>(note),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BorrowedRecordTableData copyWith(
          {int? id,
          int? personId,
          int? totalAmountCents,
          DateTime? date,
          Value<String?> note = const Value.absent(),
          String? status,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      BorrowedRecordTableData(
        id: id ?? this.id,
        personId: personId ?? this.personId,
        totalAmountCents: totalAmountCents ?? this.totalAmountCents,
        date: date ?? this.date,
        note: note.present ? note.value : this.note,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  BorrowedRecordTableData copyWithCompanion(BorrowedRecordsCompanion data) {
    return BorrowedRecordTableData(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      totalAmountCents: data.totalAmountCents.present
          ? data.totalAmountCents.value
          : this.totalAmountCents,
      date: data.date.present ? data.date.value : this.date,
      note: data.note.present ? data.note.value : this.note,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BorrowedRecordTableData(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, personId, totalAmountCents, date, note, status, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BorrowedRecordTableData &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.totalAmountCents == this.totalAmountCents &&
          other.date == this.date &&
          other.note == this.note &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BorrowedRecordsCompanion
    extends UpdateCompanion<BorrowedRecordTableData> {
  final Value<int> id;
  final Value<int> personId;
  final Value<int> totalAmountCents;
  final Value<DateTime> date;
  final Value<String?> note;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const BorrowedRecordsCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.totalAmountCents = const Value.absent(),
    this.date = const Value.absent(),
    this.note = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BorrowedRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int personId,
    required int totalAmountCents,
    required DateTime date,
    this.note = const Value.absent(),
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : personId = Value(personId),
        totalAmountCents = Value(totalAmountCents),
        date = Value(date),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<BorrowedRecordTableData> custom({
    Expression<int>? id,
    Expression<int>? personId,
    Expression<int>? totalAmountCents,
    Expression<DateTime>? date,
    Expression<String>? note,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (totalAmountCents != null) 'total_amount_cents': totalAmountCents,
      if (date != null) 'date': date,
      if (note != null) 'note': note,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BorrowedRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? personId,
      Value<int>? totalAmountCents,
      Value<DateTime>? date,
      Value<String?>? note,
      Value<String>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return BorrowedRecordsCompanion(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      totalAmountCents: totalAmountCents ?? this.totalAmountCents,
      date: date ?? this.date,
      note: note ?? this.note,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (totalAmountCents.present) {
      map['total_amount_cents'] = Variable<int>(totalAmountCents.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BorrowedRecordsCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $LentRecordsTable extends LentRecords
    with TableInfo<$LentRecordsTable, LentRecordTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LentRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _personIdMeta =
      const VerificationMeta('personId');
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
      'person_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES persons (id)'));
  static const VerificationMeta _totalAmountCentsMeta =
      const VerificationMeta('totalAmountCents');
  @override
  late final GeneratedColumn<int> totalAmountCents = GeneratedColumn<int>(
      'total_amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        personId,
        totalAmountCents,
        date,
        note,
        status,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lent_records';
  @override
  VerificationContext validateIntegrity(
      Insertable<LentRecordTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(_personIdMeta,
          personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta));
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('total_amount_cents')) {
      context.handle(
          _totalAmountCentsMeta,
          totalAmountCents.isAcceptableOrUnknown(
              data['total_amount_cents']!, _totalAmountCentsMeta));
    } else if (isInserting) {
      context.missing(_totalAmountCentsMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LentRecordTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LentRecordTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      personId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}person_id'])!,
      totalAmountCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_amount_cents'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $LentRecordsTable createAlias(String alias) {
    return $LentRecordsTable(attachedDatabase, alias);
  }
}

class LentRecordTableData extends DataClass
    implements Insertable<LentRecordTableData> {
  final int id;
  final int personId;
  final int totalAmountCents;
  final DateTime date;
  final String? note;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LentRecordTableData(
      {required this.id,
      required this.personId,
      required this.totalAmountCents,
      required this.date,
      this.note,
      required this.status,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['person_id'] = Variable<int>(personId);
    map['total_amount_cents'] = Variable<int>(totalAmountCents);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LentRecordsCompanion toCompanion(bool nullToAbsent) {
    return LentRecordsCompanion(
      id: Value(id),
      personId: Value(personId),
      totalAmountCents: Value(totalAmountCents),
      date: Value(date),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LentRecordTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LentRecordTableData(
      id: serializer.fromJson<int>(json['id']),
      personId: serializer.fromJson<int>(json['personId']),
      totalAmountCents: serializer.fromJson<int>(json['totalAmountCents']),
      date: serializer.fromJson<DateTime>(json['date']),
      note: serializer.fromJson<String?>(json['note']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'personId': serializer.toJson<int>(personId),
      'totalAmountCents': serializer.toJson<int>(totalAmountCents),
      'date': serializer.toJson<DateTime>(date),
      'note': serializer.toJson<String?>(note),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LentRecordTableData copyWith(
          {int? id,
          int? personId,
          int? totalAmountCents,
          DateTime? date,
          Value<String?> note = const Value.absent(),
          String? status,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      LentRecordTableData(
        id: id ?? this.id,
        personId: personId ?? this.personId,
        totalAmountCents: totalAmountCents ?? this.totalAmountCents,
        date: date ?? this.date,
        note: note.present ? note.value : this.note,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  LentRecordTableData copyWithCompanion(LentRecordsCompanion data) {
    return LentRecordTableData(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      totalAmountCents: data.totalAmountCents.present
          ? data.totalAmountCents.value
          : this.totalAmountCents,
      date: data.date.present ? data.date.value : this.date,
      note: data.note.present ? data.note.value : this.note,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LentRecordTableData(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, personId, totalAmountCents, date, note, status, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LentRecordTableData &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.totalAmountCents == this.totalAmountCents &&
          other.date == this.date &&
          other.note == this.note &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LentRecordsCompanion extends UpdateCompanion<LentRecordTableData> {
  final Value<int> id;
  final Value<int> personId;
  final Value<int> totalAmountCents;
  final Value<DateTime> date;
  final Value<String?> note;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const LentRecordsCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.totalAmountCents = const Value.absent(),
    this.date = const Value.absent(),
    this.note = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LentRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int personId,
    required int totalAmountCents,
    required DateTime date,
    this.note = const Value.absent(),
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : personId = Value(personId),
        totalAmountCents = Value(totalAmountCents),
        date = Value(date),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<LentRecordTableData> custom({
    Expression<int>? id,
    Expression<int>? personId,
    Expression<int>? totalAmountCents,
    Expression<DateTime>? date,
    Expression<String>? note,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (totalAmountCents != null) 'total_amount_cents': totalAmountCents,
      if (date != null) 'date': date,
      if (note != null) 'note': note,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LentRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? personId,
      Value<int>? totalAmountCents,
      Value<DateTime>? date,
      Value<String?>? note,
      Value<String>? status,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return LentRecordsCompanion(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      totalAmountCents: totalAmountCents ?? this.totalAmountCents,
      date: date ?? this.date,
      note: note ?? this.note,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (totalAmountCents.present) {
      map['total_amount_cents'] = Variable<int>(totalAmountCents.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LentRecordsCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RepaymentsTable extends Repayments
    with TableInfo<$RepaymentsTable, RepaymentTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RepaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _recordTypeMeta =
      const VerificationMeta('recordType');
  @override
  late final GeneratedColumn<String> recordType = GeneratedColumn<String>(
      'record_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordIdMeta =
      const VerificationMeta('recordId');
  @override
  late final GeneratedColumn<int> recordId = GeneratedColumn<int>(
      'record_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _entryTypeMeta =
      const VerificationMeta('entryType');
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
      'entry_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('repayment'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, recordType, recordId, amountCents, entryType, date, note, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'repayments';
  @override
  VerificationContext validateIntegrity(Insertable<RepaymentTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('record_type')) {
      context.handle(
          _recordTypeMeta,
          recordType.isAcceptableOrUnknown(
              data['record_type']!, _recordTypeMeta));
    } else if (isInserting) {
      context.missing(_recordTypeMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(_recordIdMeta,
          recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta));
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('entry_type')) {
      context.handle(_entryTypeMeta,
          entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RepaymentTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RepaymentTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      recordType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}record_type'])!,
      recordId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}record_id'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      entryType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entry_type'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RepaymentsTable createAlias(String alias) {
    return $RepaymentsTable(attachedDatabase, alias);
  }
}

class RepaymentTableData extends DataClass
    implements Insertable<RepaymentTableData> {
  final int id;
  final String recordType;
  final int recordId;
  final int amountCents;
  final String entryType;
  final DateTime date;
  final String? note;
  final DateTime createdAt;
  const RepaymentTableData(
      {required this.id,
      required this.recordType,
      required this.recordId,
      required this.amountCents,
      required this.entryType,
      required this.date,
      this.note,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['record_type'] = Variable<String>(recordType);
    map['record_id'] = Variable<int>(recordId);
    map['amount_cents'] = Variable<int>(amountCents);
    map['entry_type'] = Variable<String>(entryType);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RepaymentsCompanion toCompanion(bool nullToAbsent) {
    return RepaymentsCompanion(
      id: Value(id),
      recordType: Value(recordType),
      recordId: Value(recordId),
      amountCents: Value(amountCents),
      entryType: Value(entryType),
      date: Value(date),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory RepaymentTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RepaymentTableData(
      id: serializer.fromJson<int>(json['id']),
      recordType: serializer.fromJson<String>(json['recordType']),
      recordId: serializer.fromJson<int>(json['recordId']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      entryType: serializer.fromJson<String>(json['entryType']),
      date: serializer.fromJson<DateTime>(json['date']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recordType': serializer.toJson<String>(recordType),
      'recordId': serializer.toJson<int>(recordId),
      'amountCents': serializer.toJson<int>(amountCents),
      'entryType': serializer.toJson<String>(entryType),
      'date': serializer.toJson<DateTime>(date),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RepaymentTableData copyWith(
          {int? id,
          String? recordType,
          int? recordId,
          int? amountCents,
          String? entryType,
          DateTime? date,
          Value<String?> note = const Value.absent(),
          DateTime? createdAt}) =>
      RepaymentTableData(
        id: id ?? this.id,
        recordType: recordType ?? this.recordType,
        recordId: recordId ?? this.recordId,
        amountCents: amountCents ?? this.amountCents,
        entryType: entryType ?? this.entryType,
        date: date ?? this.date,
        note: note.present ? note.value : this.note,
        createdAt: createdAt ?? this.createdAt,
      );
  RepaymentTableData copyWithCompanion(RepaymentsCompanion data) {
    return RepaymentTableData(
      id: data.id.present ? data.id.value : this.id,
      recordType:
          data.recordType.present ? data.recordType.value : this.recordType,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      date: data.date.present ? data.date.value : this.date,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RepaymentTableData(')
          ..write('id: $id, ')
          ..write('recordType: $recordType, ')
          ..write('recordId: $recordId, ')
          ..write('amountCents: $amountCents, ')
          ..write('entryType: $entryType, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, recordType, recordId, amountCents, entryType, date, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RepaymentTableData &&
          other.id == this.id &&
          other.recordType == this.recordType &&
          other.recordId == this.recordId &&
          other.amountCents == this.amountCents &&
          other.entryType == this.entryType &&
          other.date == this.date &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class RepaymentsCompanion extends UpdateCompanion<RepaymentTableData> {
  final Value<int> id;
  final Value<String> recordType;
  final Value<int> recordId;
  final Value<int> amountCents;
  final Value<String> entryType;
  final Value<DateTime> date;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const RepaymentsCompanion({
    this.id = const Value.absent(),
    this.recordType = const Value.absent(),
    this.recordId = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.entryType = const Value.absent(),
    this.date = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RepaymentsCompanion.insert({
    this.id = const Value.absent(),
    required String recordType,
    required int recordId,
    required int amountCents,
    this.entryType = const Value.absent(),
    required DateTime date,
    this.note = const Value.absent(),
    required DateTime createdAt,
  })  : recordType = Value(recordType),
        recordId = Value(recordId),
        amountCents = Value(amountCents),
        date = Value(date),
        createdAt = Value(createdAt);
  static Insertable<RepaymentTableData> custom({
    Expression<int>? id,
    Expression<String>? recordType,
    Expression<int>? recordId,
    Expression<int>? amountCents,
    Expression<String>? entryType,
    Expression<DateTime>? date,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordType != null) 'record_type': recordType,
      if (recordId != null) 'record_id': recordId,
      if (amountCents != null) 'amount_cents': amountCents,
      if (entryType != null) 'entry_type': entryType,
      if (date != null) 'date': date,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RepaymentsCompanion copyWith(
      {Value<int>? id,
      Value<String>? recordType,
      Value<int>? recordId,
      Value<int>? amountCents,
      Value<String>? entryType,
      Value<DateTime>? date,
      Value<String?>? note,
      Value<DateTime>? createdAt}) {
    return RepaymentsCompanion(
      id: id ?? this.id,
      recordType: recordType ?? this.recordType,
      recordId: recordId ?? this.recordId,
      amountCents: amountCents ?? this.amountCents,
      entryType: entryType ?? this.entryType,
      date: date ?? this.date,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recordType.present) {
      map['record_type'] = Variable<String>(recordType.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<int>(recordId.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RepaymentsCompanion(')
          ..write('id: $id, ')
          ..write('recordType: $recordType, ')
          ..write('recordId: $recordId, ')
          ..write('amountCents: $amountCents, ')
          ..write('entryType: $entryType, ')
          ..write('date: $date, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $WishlistItemsTable extends WishlistItems
    with TableInfo<$WishlistItemsTable, WishlistItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WishlistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priceCentsMeta =
      const VerificationMeta('priceCents');
  @override
  late final GeneratedColumn<int> priceCents = GeneratedColumn<int>(
      'price_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
      'priority', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isPurchasedMeta =
      const VerificationMeta('isPurchased');
  @override
  late final GeneratedColumn<bool> isPurchased = GeneratedColumn<bool>(
      'is_purchased', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_purchased" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _purchasedAtMeta =
      const VerificationMeta('purchasedAt');
  @override
  late final GeneratedColumn<DateTime> purchasedAt = GeneratedColumn<DateTime>(
      'purchased_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        priceCents,
        category,
        priority,
        notes,
        isPurchased,
        createdAt,
        purchasedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wishlist_items';
  @override
  VerificationContext validateIntegrity(
      Insertable<WishlistItemTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price_cents')) {
      context.handle(
          _priceCentsMeta,
          priceCents.isAcceptableOrUnknown(
              data['price_cents']!, _priceCentsMeta));
    } else if (isInserting) {
      context.missing(_priceCentsMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_purchased')) {
      context.handle(
          _isPurchasedMeta,
          isPurchased.isAcceptableOrUnknown(
              data['is_purchased']!, _isPurchasedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('purchased_at')) {
      context.handle(
          _purchasedAtMeta,
          purchasedAt.isAcceptableOrUnknown(
              data['purchased_at']!, _purchasedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WishlistItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WishlistItemTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      priceCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}price_cents'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}priority'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isPurchased: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_purchased'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      purchasedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}purchased_at']),
    );
  }

  @override
  $WishlistItemsTable createAlias(String alias) {
    return $WishlistItemsTable(attachedDatabase, alias);
  }
}

class WishlistItemTableData extends DataClass
    implements Insertable<WishlistItemTableData> {
  final String id;
  final String name;
  final int priceCents;
  final String category;
  final String priority;
  final String? notes;
  final bool isPurchased;
  final DateTime createdAt;
  final DateTime? purchasedAt;
  const WishlistItemTableData(
      {required this.id,
      required this.name,
      required this.priceCents,
      required this.category,
      required this.priority,
      this.notes,
      required this.isPurchased,
      required this.createdAt,
      this.purchasedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['price_cents'] = Variable<int>(priceCents);
    map['category'] = Variable<String>(category);
    map['priority'] = Variable<String>(priority);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_purchased'] = Variable<bool>(isPurchased);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || purchasedAt != null) {
      map['purchased_at'] = Variable<DateTime>(purchasedAt);
    }
    return map;
  }

  WishlistItemsCompanion toCompanion(bool nullToAbsent) {
    return WishlistItemsCompanion(
      id: Value(id),
      name: Value(name),
      priceCents: Value(priceCents),
      category: Value(category),
      priority: Value(priority),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isPurchased: Value(isPurchased),
      createdAt: Value(createdAt),
      purchasedAt: purchasedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasedAt),
    );
  }

  factory WishlistItemTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WishlistItemTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      priceCents: serializer.fromJson<int>(json['priceCents']),
      category: serializer.fromJson<String>(json['category']),
      priority: serializer.fromJson<String>(json['priority']),
      notes: serializer.fromJson<String?>(json['notes']),
      isPurchased: serializer.fromJson<bool>(json['isPurchased']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      purchasedAt: serializer.fromJson<DateTime?>(json['purchasedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'priceCents': serializer.toJson<int>(priceCents),
      'category': serializer.toJson<String>(category),
      'priority': serializer.toJson<String>(priority),
      'notes': serializer.toJson<String?>(notes),
      'isPurchased': serializer.toJson<bool>(isPurchased),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'purchasedAt': serializer.toJson<DateTime?>(purchasedAt),
    };
  }

  WishlistItemTableData copyWith(
          {String? id,
          String? name,
          int? priceCents,
          String? category,
          String? priority,
          Value<String?> notes = const Value.absent(),
          bool? isPurchased,
          DateTime? createdAt,
          Value<DateTime?> purchasedAt = const Value.absent()}) =>
      WishlistItemTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        priceCents: priceCents ?? this.priceCents,
        category: category ?? this.category,
        priority: priority ?? this.priority,
        notes: notes.present ? notes.value : this.notes,
        isPurchased: isPurchased ?? this.isPurchased,
        createdAt: createdAt ?? this.createdAt,
        purchasedAt: purchasedAt.present ? purchasedAt.value : this.purchasedAt,
      );
  WishlistItemTableData copyWithCompanion(WishlistItemsCompanion data) {
    return WishlistItemTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      priceCents:
          data.priceCents.present ? data.priceCents.value : this.priceCents,
      category: data.category.present ? data.category.value : this.category,
      priority: data.priority.present ? data.priority.value : this.priority,
      notes: data.notes.present ? data.notes.value : this.notes,
      isPurchased:
          data.isPurchased.present ? data.isPurchased.value : this.isPurchased,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      purchasedAt:
          data.purchasedAt.present ? data.purchasedAt.value : this.purchasedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItemTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('priceCents: $priceCents, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('notes: $notes, ')
          ..write('isPurchased: $isPurchased, ')
          ..write('createdAt: $createdAt, ')
          ..write('purchasedAt: $purchasedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, priceCents, category, priority,
      notes, isPurchased, createdAt, purchasedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WishlistItemTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.priceCents == this.priceCents &&
          other.category == this.category &&
          other.priority == this.priority &&
          other.notes == this.notes &&
          other.isPurchased == this.isPurchased &&
          other.createdAt == this.createdAt &&
          other.purchasedAt == this.purchasedAt);
}

class WishlistItemsCompanion extends UpdateCompanion<WishlistItemTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> priceCents;
  final Value<String> category;
  final Value<String> priority;
  final Value<String?> notes;
  final Value<bool> isPurchased;
  final Value<DateTime> createdAt;
  final Value<DateTime?> purchasedAt;
  final Value<int> rowid;
  const WishlistItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.priceCents = const Value.absent(),
    this.category = const Value.absent(),
    this.priority = const Value.absent(),
    this.notes = const Value.absent(),
    this.isPurchased = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.purchasedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WishlistItemsCompanion.insert({
    required String id,
    required String name,
    required int priceCents,
    required String category,
    required String priority,
    this.notes = const Value.absent(),
    this.isPurchased = const Value.absent(),
    required DateTime createdAt,
    this.purchasedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        priceCents = Value(priceCents),
        category = Value(category),
        priority = Value(priority),
        createdAt = Value(createdAt);
  static Insertable<WishlistItemTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? priceCents,
    Expression<String>? category,
    Expression<String>? priority,
    Expression<String>? notes,
    Expression<bool>? isPurchased,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? purchasedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (priceCents != null) 'price_cents': priceCents,
      if (category != null) 'category': category,
      if (priority != null) 'priority': priority,
      if (notes != null) 'notes': notes,
      if (isPurchased != null) 'is_purchased': isPurchased,
      if (createdAt != null) 'created_at': createdAt,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WishlistItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? priceCents,
      Value<String>? category,
      Value<String>? priority,
      Value<String?>? notes,
      Value<bool>? isPurchased,
      Value<DateTime>? createdAt,
      Value<DateTime?>? purchasedAt,
      Value<int>? rowid}) {
    return WishlistItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      priceCents: priceCents ?? this.priceCents,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      notes: notes ?? this.notes,
      isPurchased: isPurchased ?? this.isPurchased,
      createdAt: createdAt ?? this.createdAt,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (priceCents.present) {
      map['price_cents'] = Variable<int>(priceCents.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isPurchased.present) {
      map['is_purchased'] = Variable<bool>(isPurchased.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<DateTime>(purchasedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('priceCents: $priceCents, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('notes: $notes, ')
          ..write('isPurchased: $isPurchased, ')
          ..write('createdAt: $createdAt, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchasesTable extends Purchases
    with TableInfo<$PurchasesTable, PurchaseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _purchaseDateMeta =
      const VerificationMeta('purchaseDate');
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
      'purchase_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _linkedWishlistItemIdMeta =
      const VerificationMeta('linkedWishlistItemId');
  @override
  late final GeneratedColumn<String> linkedWishlistItemId =
      GeneratedColumn<String>('linked_wishlist_item_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _linkedExpenseIdMeta =
      const VerificationMeta('linkedExpenseId');
  @override
  late final GeneratedColumn<String> linkedExpenseId = GeneratedColumn<String>(
      'linked_expense_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        amountCents,
        category,
        purchaseDate,
        linkedWishlistItemId,
        linkedExpenseId,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchases';
  @override
  VerificationContext validateIntegrity(Insertable<PurchaseTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
          _purchaseDateMeta,
          purchaseDate.isAcceptableOrUnknown(
              data['purchase_date']!, _purchaseDateMeta));
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('linked_wishlist_item_id')) {
      context.handle(
          _linkedWishlistItemIdMeta,
          linkedWishlistItemId.isAcceptableOrUnknown(
              data['linked_wishlist_item_id']!, _linkedWishlistItemIdMeta));
    }
    if (data.containsKey('linked_expense_id')) {
      context.handle(
          _linkedExpenseIdMeta,
          linkedExpenseId.isAcceptableOrUnknown(
              data['linked_expense_id']!, _linkedExpenseIdMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      purchaseDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}purchase_date'])!,
      linkedWishlistItemId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}linked_wishlist_item_id']),
      linkedExpenseId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}linked_expense_id']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PurchasesTable createAlias(String alias) {
    return $PurchasesTable(attachedDatabase, alias);
  }
}

class PurchaseTableData extends DataClass
    implements Insertable<PurchaseTableData> {
  final String id;
  final String name;
  final int amountCents;
  final String category;
  final DateTime purchaseDate;
  final String? linkedWishlistItemId;
  final String? linkedExpenseId;
  final String? notes;
  final DateTime createdAt;
  const PurchaseTableData(
      {required this.id,
      required this.name,
      required this.amountCents,
      required this.category,
      required this.purchaseDate,
      this.linkedWishlistItemId,
      this.linkedExpenseId,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['amount_cents'] = Variable<int>(amountCents);
    map['category'] = Variable<String>(category);
    map['purchase_date'] = Variable<DateTime>(purchaseDate);
    if (!nullToAbsent || linkedWishlistItemId != null) {
      map['linked_wishlist_item_id'] = Variable<String>(linkedWishlistItemId);
    }
    if (!nullToAbsent || linkedExpenseId != null) {
      map['linked_expense_id'] = Variable<String>(linkedExpenseId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PurchasesCompanion toCompanion(bool nullToAbsent) {
    return PurchasesCompanion(
      id: Value(id),
      name: Value(name),
      amountCents: Value(amountCents),
      category: Value(category),
      purchaseDate: Value(purchaseDate),
      linkedWishlistItemId: linkedWishlistItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedWishlistItemId),
      linkedExpenseId: linkedExpenseId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedExpenseId),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory PurchaseTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      category: serializer.fromJson<String>(json['category']),
      purchaseDate: serializer.fromJson<DateTime>(json['purchaseDate']),
      linkedWishlistItemId:
          serializer.fromJson<String?>(json['linkedWishlistItemId']),
      linkedExpenseId: serializer.fromJson<String?>(json['linkedExpenseId']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'amountCents': serializer.toJson<int>(amountCents),
      'category': serializer.toJson<String>(category),
      'purchaseDate': serializer.toJson<DateTime>(purchaseDate),
      'linkedWishlistItemId': serializer.toJson<String?>(linkedWishlistItemId),
      'linkedExpenseId': serializer.toJson<String?>(linkedExpenseId),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PurchaseTableData copyWith(
          {String? id,
          String? name,
          int? amountCents,
          String? category,
          DateTime? purchaseDate,
          Value<String?> linkedWishlistItemId = const Value.absent(),
          Value<String?> linkedExpenseId = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      PurchaseTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        amountCents: amountCents ?? this.amountCents,
        category: category ?? this.category,
        purchaseDate: purchaseDate ?? this.purchaseDate,
        linkedWishlistItemId: linkedWishlistItemId.present
            ? linkedWishlistItemId.value
            : this.linkedWishlistItemId,
        linkedExpenseId: linkedExpenseId.present
            ? linkedExpenseId.value
            : this.linkedExpenseId,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  PurchaseTableData copyWithCompanion(PurchasesCompanion data) {
    return PurchaseTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      category: data.category.present ? data.category.value : this.category,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      linkedWishlistItemId: data.linkedWishlistItemId.present
          ? data.linkedWishlistItemId.value
          : this.linkedWishlistItemId,
      linkedExpenseId: data.linkedExpenseId.present
          ? data.linkedExpenseId.value
          : this.linkedExpenseId,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amountCents: $amountCents, ')
          ..write('category: $category, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('linkedWishlistItemId: $linkedWishlistItemId, ')
          ..write('linkedExpenseId: $linkedExpenseId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, amountCents, category, purchaseDate,
      linkedWishlistItemId, linkedExpenseId, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.amountCents == this.amountCents &&
          other.category == this.category &&
          other.purchaseDate == this.purchaseDate &&
          other.linkedWishlistItemId == this.linkedWishlistItemId &&
          other.linkedExpenseId == this.linkedExpenseId &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class PurchasesCompanion extends UpdateCompanion<PurchaseTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> amountCents;
  final Value<String> category;
  final Value<DateTime> purchaseDate;
  final Value<String?> linkedWishlistItemId;
  final Value<String?> linkedExpenseId;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PurchasesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.category = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.linkedWishlistItemId = const Value.absent(),
    this.linkedExpenseId = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchasesCompanion.insert({
    required String id,
    required String name,
    required int amountCents,
    required String category,
    required DateTime purchaseDate,
    this.linkedWishlistItemId = const Value.absent(),
    this.linkedExpenseId = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        amountCents = Value(amountCents),
        category = Value(category),
        purchaseDate = Value(purchaseDate),
        createdAt = Value(createdAt);
  static Insertable<PurchaseTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? amountCents,
    Expression<String>? category,
    Expression<DateTime>? purchaseDate,
    Expression<String>? linkedWishlistItemId,
    Expression<String>? linkedExpenseId,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (amountCents != null) 'amount_cents': amountCents,
      if (category != null) 'category': category,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (linkedWishlistItemId != null)
        'linked_wishlist_item_id': linkedWishlistItemId,
      if (linkedExpenseId != null) 'linked_expense_id': linkedExpenseId,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchasesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? amountCents,
      Value<String>? category,
      Value<DateTime>? purchaseDate,
      Value<String?>? linkedWishlistItemId,
      Value<String?>? linkedExpenseId,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return PurchasesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      amountCents: amountCents ?? this.amountCents,
      category: category ?? this.category,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      linkedWishlistItemId: linkedWishlistItemId ?? this.linkedWishlistItemId,
      linkedExpenseId: linkedExpenseId ?? this.linkedExpenseId,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (linkedWishlistItemId.present) {
      map['linked_wishlist_item_id'] =
          Variable<String>(linkedWishlistItemId.value);
    }
    if (linkedExpenseId.present) {
      map['linked_expense_id'] = Variable<String>(linkedExpenseId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchasesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amountCents: $amountCents, ')
          ..write('category: $category, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('linkedWishlistItemId: $linkedWishlistItemId, ')
          ..write('linkedExpenseId: $linkedExpenseId, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetsTable extends Budgets
    with TableInfo<$BudgetsTable, BudgetTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _monthlyLimitCentsMeta =
      const VerificationMeta('monthlyLimitCents');
  @override
  late final GeneratedColumn<int> monthlyLimitCents = GeneratedColumn<int>(
      'monthly_limit_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
      'month', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
      'year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, category, monthlyLimitCents, month, year, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(Insertable<BudgetTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('monthly_limit_cents')) {
      context.handle(
          _monthlyLimitCentsMeta,
          monthlyLimitCents.isAcceptableOrUnknown(
              data['monthly_limit_cents']!, _monthlyLimitCentsMeta));
    } else if (isInserting) {
      context.missing(_monthlyLimitCentsMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
          _monthMeta, month.isAcceptableOrUnknown(data['month']!, _monthMeta));
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
          _yearMeta, year.isAcceptableOrUnknown(data['year']!, _yearMeta));
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BudgetTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BudgetTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      monthlyLimitCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}monthly_limit_cents'])!,
      month: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}month'])!,
      year: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}year'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $BudgetsTable createAlias(String alias) {
    return $BudgetsTable(attachedDatabase, alias);
  }
}

class BudgetTableData extends DataClass implements Insertable<BudgetTableData> {
  final String id;
  final String category;
  final int monthlyLimitCents;
  final int month;
  final int year;
  final DateTime createdAt;
  const BudgetTableData(
      {required this.id,
      required this.category,
      required this.monthlyLimitCents,
      required this.month,
      required this.year,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category'] = Variable<String>(category);
    map['monthly_limit_cents'] = Variable<int>(monthlyLimitCents);
    map['month'] = Variable<int>(month);
    map['year'] = Variable<int>(year);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      id: Value(id),
      category: Value(category),
      monthlyLimitCents: Value(monthlyLimitCents),
      month: Value(month),
      year: Value(year),
      createdAt: Value(createdAt),
    );
  }

  factory BudgetTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BudgetTableData(
      id: serializer.fromJson<String>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      monthlyLimitCents: serializer.fromJson<int>(json['monthlyLimitCents']),
      month: serializer.fromJson<int>(json['month']),
      year: serializer.fromJson<int>(json['year']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'category': serializer.toJson<String>(category),
      'monthlyLimitCents': serializer.toJson<int>(monthlyLimitCents),
      'month': serializer.toJson<int>(month),
      'year': serializer.toJson<int>(year),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BudgetTableData copyWith(
          {String? id,
          String? category,
          int? monthlyLimitCents,
          int? month,
          int? year,
          DateTime? createdAt}) =>
      BudgetTableData(
        id: id ?? this.id,
        category: category ?? this.category,
        monthlyLimitCents: monthlyLimitCents ?? this.monthlyLimitCents,
        month: month ?? this.month,
        year: year ?? this.year,
        createdAt: createdAt ?? this.createdAt,
      );
  BudgetTableData copyWithCompanion(BudgetsCompanion data) {
    return BudgetTableData(
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      monthlyLimitCents: data.monthlyLimitCents.present
          ? data.monthlyLimitCents.value
          : this.monthlyLimitCents,
      month: data.month.present ? data.month.value : this.month,
      year: data.year.present ? data.year.value : this.year,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BudgetTableData(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('monthlyLimitCents: $monthlyLimitCents, ')
          ..write('month: $month, ')
          ..write('year: $year, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, category, monthlyLimitCents, month, year, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BudgetTableData &&
          other.id == this.id &&
          other.category == this.category &&
          other.monthlyLimitCents == this.monthlyLimitCents &&
          other.month == this.month &&
          other.year == this.year &&
          other.createdAt == this.createdAt);
}

class BudgetsCompanion extends UpdateCompanion<BudgetTableData> {
  final Value<String> id;
  final Value<String> category;
  final Value<int> monthlyLimitCents;
  final Value<int> month;
  final Value<int> year;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BudgetsCompanion({
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.monthlyLimitCents = const Value.absent(),
    this.month = const Value.absent(),
    this.year = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetsCompanion.insert({
    required String id,
    required String category,
    required int monthlyLimitCents,
    required int month,
    required int year,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        category = Value(category),
        monthlyLimitCents = Value(monthlyLimitCents),
        month = Value(month),
        year = Value(year),
        createdAt = Value(createdAt);
  static Insertable<BudgetTableData> custom({
    Expression<String>? id,
    Expression<String>? category,
    Expression<int>? monthlyLimitCents,
    Expression<int>? month,
    Expression<int>? year,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (monthlyLimitCents != null) 'monthly_limit_cents': monthlyLimitCents,
      if (month != null) 'month': month,
      if (year != null) 'year': year,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetsCompanion copyWith(
      {Value<String>? id,
      Value<String>? category,
      Value<int>? monthlyLimitCents,
      Value<int>? month,
      Value<int>? year,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return BudgetsCompanion(
      id: id ?? this.id,
      category: category ?? this.category,
      monthlyLimitCents: monthlyLimitCents ?? this.monthlyLimitCents,
      month: month ?? this.month,
      year: year ?? this.year,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (monthlyLimitCents.present) {
      map['monthly_limit_cents'] = Variable<int>(monthlyLimitCents.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetsCompanion(')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('monthlyLimitCents: $monthlyLimitCents, ')
          ..write('month: $month, ')
          ..write('year: $year, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavingsGoalsTable extends SavingsGoals
    with TableInfo<$SavingsGoalsTable, SavingsGoalTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetAmountCentsMeta =
      const VerificationMeta('targetAmountCents');
  @override
  late final GeneratedColumn<int> targetAmountCents = GeneratedColumn<int>(
      'target_amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _targetDateMeta =
      const VerificationMeta('targetDate');
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
      'target_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, targetAmountCents, targetDate, createdAt, isCompleted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_goals';
  @override
  VerificationContext validateIntegrity(
      Insertable<SavingsGoalTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('target_amount_cents')) {
      context.handle(
          _targetAmountCentsMeta,
          targetAmountCents.isAcceptableOrUnknown(
              data['target_amount_cents']!, _targetAmountCentsMeta));
    } else if (isInserting) {
      context.missing(_targetAmountCentsMeta);
    }
    if (data.containsKey('target_date')) {
      context.handle(
          _targetDateMeta,
          targetDate.isAcceptableOrUnknown(
              data['target_date']!, _targetDateMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavingsGoalTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsGoalTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      targetAmountCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}target_amount_cents'])!,
      targetDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}target_date']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
    );
  }

  @override
  $SavingsGoalsTable createAlias(String alias) {
    return $SavingsGoalsTable(attachedDatabase, alias);
  }
}

class SavingsGoalTableData extends DataClass
    implements Insertable<SavingsGoalTableData> {
  final String id;
  final String name;
  final int targetAmountCents;
  final DateTime? targetDate;
  final DateTime createdAt;
  final bool isCompleted;
  const SavingsGoalTableData(
      {required this.id,
      required this.name,
      required this.targetAmountCents,
      this.targetDate,
      required this.createdAt,
      required this.isCompleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['target_amount_cents'] = Variable<int>(targetAmountCents);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  SavingsGoalsCompanion toCompanion(bool nullToAbsent) {
    return SavingsGoalsCompanion(
      id: Value(id),
      name: Value(name),
      targetAmountCents: Value(targetAmountCents),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      createdAt: Value(createdAt),
      isCompleted: Value(isCompleted),
    );
  }

  factory SavingsGoalTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsGoalTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      targetAmountCents: serializer.fromJson<int>(json['targetAmountCents']),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'targetAmountCents': serializer.toJson<int>(targetAmountCents),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  SavingsGoalTableData copyWith(
          {String? id,
          String? name,
          int? targetAmountCents,
          Value<DateTime?> targetDate = const Value.absent(),
          DateTime? createdAt,
          bool? isCompleted}) =>
      SavingsGoalTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        targetAmountCents: targetAmountCents ?? this.targetAmountCents,
        targetDate: targetDate.present ? targetDate.value : this.targetDate,
        createdAt: createdAt ?? this.createdAt,
        isCompleted: isCompleted ?? this.isCompleted,
      );
  SavingsGoalTableData copyWithCompanion(SavingsGoalsCompanion data) {
    return SavingsGoalTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      targetAmountCents: data.targetAmountCents.present
          ? data.targetAmountCents.value
          : this.targetAmountCents,
      targetDate:
          data.targetDate.present ? data.targetDate.value : this.targetDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetAmountCents: $targetAmountCents, ')
          ..write('targetDate: $targetDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, targetAmountCents, targetDate, createdAt, isCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsGoalTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.targetAmountCents == this.targetAmountCents &&
          other.targetDate == this.targetDate &&
          other.createdAt == this.createdAt &&
          other.isCompleted == this.isCompleted);
}

class SavingsGoalsCompanion extends UpdateCompanion<SavingsGoalTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> targetAmountCents;
  final Value<DateTime?> targetDate;
  final Value<DateTime> createdAt;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const SavingsGoalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.targetAmountCents = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavingsGoalsCompanion.insert({
    required String id,
    required String name,
    required int targetAmountCents,
    this.targetDate = const Value.absent(),
    required DateTime createdAt,
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        targetAmountCents = Value(targetAmountCents),
        createdAt = Value(createdAt);
  static Insertable<SavingsGoalTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? targetAmountCents,
    Expression<DateTime>? targetDate,
    Expression<DateTime>? createdAt,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (targetAmountCents != null) 'target_amount_cents': targetAmountCents,
      if (targetDate != null) 'target_date': targetDate,
      if (createdAt != null) 'created_at': createdAt,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavingsGoalsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? targetAmountCents,
      Value<DateTime?>? targetDate,
      Value<DateTime>? createdAt,
      Value<bool>? isCompleted,
      Value<int>? rowid}) {
    return SavingsGoalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmountCents: targetAmountCents ?? this.targetAmountCents,
      targetDate: targetDate ?? this.targetDate,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (targetAmountCents.present) {
      map['target_amount_cents'] = Variable<int>(targetAmountCents.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetAmountCents: $targetAmountCents, ')
          ..write('targetDate: $targetDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavingsContributionsTable extends SavingsContributions
    with TableInfo<$SavingsContributionsTable, SavingsContributionTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsContributionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _savingsGoalIdMeta =
      const VerificationMeta('savingsGoalId');
  @override
  late final GeneratedColumn<String> savingsGoalId = GeneratedColumn<String>(
      'savings_goal_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _contributionDateMeta =
      const VerificationMeta('contributionDate');
  @override
  late final GeneratedColumn<DateTime> contributionDate =
      GeneratedColumn<DateTime>('contribution_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, savingsGoalId, amountCents, contributionDate, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_contributions';
  @override
  VerificationContext validateIntegrity(
      Insertable<SavingsContributionTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('savings_goal_id')) {
      context.handle(
          _savingsGoalIdMeta,
          savingsGoalId.isAcceptableOrUnknown(
              data['savings_goal_id']!, _savingsGoalIdMeta));
    } else if (isInserting) {
      context.missing(_savingsGoalIdMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('contribution_date')) {
      context.handle(
          _contributionDateMeta,
          contributionDate.isAcceptableOrUnknown(
              data['contribution_date']!, _contributionDateMeta));
    } else if (isInserting) {
      context.missing(_contributionDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavingsContributionTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsContributionTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      savingsGoalId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}savings_goal_id'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      contributionDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}contribution_date'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $SavingsContributionsTable createAlias(String alias) {
    return $SavingsContributionsTable(attachedDatabase, alias);
  }
}

class SavingsContributionTableData extends DataClass
    implements Insertable<SavingsContributionTableData> {
  final String id;
  final String savingsGoalId;
  final int amountCents;
  final DateTime contributionDate;
  final String? notes;
  const SavingsContributionTableData(
      {required this.id,
      required this.savingsGoalId,
      required this.amountCents,
      required this.contributionDate,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['savings_goal_id'] = Variable<String>(savingsGoalId);
    map['amount_cents'] = Variable<int>(amountCents);
    map['contribution_date'] = Variable<DateTime>(contributionDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  SavingsContributionsCompanion toCompanion(bool nullToAbsent) {
    return SavingsContributionsCompanion(
      id: Value(id),
      savingsGoalId: Value(savingsGoalId),
      amountCents: Value(amountCents),
      contributionDate: Value(contributionDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory SavingsContributionTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsContributionTableData(
      id: serializer.fromJson<String>(json['id']),
      savingsGoalId: serializer.fromJson<String>(json['savingsGoalId']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      contributionDate: serializer.fromJson<DateTime>(json['contributionDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'savingsGoalId': serializer.toJson<String>(savingsGoalId),
      'amountCents': serializer.toJson<int>(amountCents),
      'contributionDate': serializer.toJson<DateTime>(contributionDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  SavingsContributionTableData copyWith(
          {String? id,
          String? savingsGoalId,
          int? amountCents,
          DateTime? contributionDate,
          Value<String?> notes = const Value.absent()}) =>
      SavingsContributionTableData(
        id: id ?? this.id,
        savingsGoalId: savingsGoalId ?? this.savingsGoalId,
        amountCents: amountCents ?? this.amountCents,
        contributionDate: contributionDate ?? this.contributionDate,
        notes: notes.present ? notes.value : this.notes,
      );
  SavingsContributionTableData copyWithCompanion(
      SavingsContributionsCompanion data) {
    return SavingsContributionTableData(
      id: data.id.present ? data.id.value : this.id,
      savingsGoalId: data.savingsGoalId.present
          ? data.savingsGoalId.value
          : this.savingsGoalId,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      contributionDate: data.contributionDate.present
          ? data.contributionDate.value
          : this.contributionDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsContributionTableData(')
          ..write('id: $id, ')
          ..write('savingsGoalId: $savingsGoalId, ')
          ..write('amountCents: $amountCents, ')
          ..write('contributionDate: $contributionDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, savingsGoalId, amountCents, contributionDate, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsContributionTableData &&
          other.id == this.id &&
          other.savingsGoalId == this.savingsGoalId &&
          other.amountCents == this.amountCents &&
          other.contributionDate == this.contributionDate &&
          other.notes == this.notes);
}

class SavingsContributionsCompanion
    extends UpdateCompanion<SavingsContributionTableData> {
  final Value<String> id;
  final Value<String> savingsGoalId;
  final Value<int> amountCents;
  final Value<DateTime> contributionDate;
  final Value<String?> notes;
  final Value<int> rowid;
  const SavingsContributionsCompanion({
    this.id = const Value.absent(),
    this.savingsGoalId = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.contributionDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavingsContributionsCompanion.insert({
    required String id,
    required String savingsGoalId,
    required int amountCents,
    required DateTime contributionDate,
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        savingsGoalId = Value(savingsGoalId),
        amountCents = Value(amountCents),
        contributionDate = Value(contributionDate);
  static Insertable<SavingsContributionTableData> custom({
    Expression<String>? id,
    Expression<String>? savingsGoalId,
    Expression<int>? amountCents,
    Expression<DateTime>? contributionDate,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (savingsGoalId != null) 'savings_goal_id': savingsGoalId,
      if (amountCents != null) 'amount_cents': amountCents,
      if (contributionDate != null) 'contribution_date': contributionDate,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavingsContributionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? savingsGoalId,
      Value<int>? amountCents,
      Value<DateTime>? contributionDate,
      Value<String?>? notes,
      Value<int>? rowid}) {
    return SavingsContributionsCompanion(
      id: id ?? this.id,
      savingsGoalId: savingsGoalId ?? this.savingsGoalId,
      amountCents: amountCents ?? this.amountCents,
      contributionDate: contributionDate ?? this.contributionDate,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (savingsGoalId.present) {
      map['savings_goal_id'] = Variable<String>(savingsGoalId.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (contributionDate.present) {
      map['contribution_date'] = Variable<DateTime>(contributionDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsContributionsCompanion(')
          ..write('id: $id, ')
          ..write('savingsGoalId: $savingsGoalId, ')
          ..write('amountCents: $amountCents, ')
          ..write('contributionDate: $contributionDate, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecurringTransactionsTable extends RecurringTransactions
    with TableInfo<$RecurringTransactionsTable, RecurringTransactionTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringTransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentsMeta =
      const VerificationMeta('amountCents');
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
      'amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyMeta =
      const VerificationMeta('frequency');
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
      'frequency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _nextDueDateMeta =
      const VerificationMeta('nextDueDate');
  @override
  late final GeneratedColumn<DateTime> nextDueDate = GeneratedColumn<DateTime>(
      'next_due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _lastGeneratedDateMeta =
      const VerificationMeta('lastGeneratedDate');
  @override
  late final GeneratedColumn<DateTime> lastGeneratedDate =
      GeneratedColumn<DateTime>('last_generated_date', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        type,
        name,
        amountCents,
        category,
        frequency,
        startDate,
        nextDueDate,
        isActive,
        lastGeneratedDate,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_transactions';
  @override
  VerificationContext validateIntegrity(
      Insertable<RecurringTransactionTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
          _amountCentsMeta,
          amountCents.isAcceptableOrUnknown(
              data['amount_cents']!, _amountCentsMeta));
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(_frequencyMeta,
          frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta));
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('next_due_date')) {
      context.handle(
          _nextDueDateMeta,
          nextDueDate.isAcceptableOrUnknown(
              data['next_due_date']!, _nextDueDateMeta));
    } else if (isInserting) {
      context.missing(_nextDueDateMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('last_generated_date')) {
      context.handle(
          _lastGeneratedDateMeta,
          lastGeneratedDate.isAcceptableOrUnknown(
              data['last_generated_date']!, _lastGeneratedDateMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringTransactionTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringTransactionTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      amountCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_cents'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      frequency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}frequency'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      nextDueDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}next_due_date'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      lastGeneratedDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_generated_date']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RecurringTransactionsTable createAlias(String alias) {
    return $RecurringTransactionsTable(attachedDatabase, alias);
  }
}

class RecurringTransactionTableData extends DataClass
    implements Insertable<RecurringTransactionTableData> {
  final String id;
  final String type;
  final String name;
  final int amountCents;
  final String category;
  final String frequency;
  final DateTime startDate;
  final DateTime nextDueDate;
  final bool isActive;
  final DateTime? lastGeneratedDate;
  final DateTime createdAt;
  const RecurringTransactionTableData(
      {required this.id,
      required this.type,
      required this.name,
      required this.amountCents,
      required this.category,
      required this.frequency,
      required this.startDate,
      required this.nextDueDate,
      required this.isActive,
      this.lastGeneratedDate,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['name'] = Variable<String>(name);
    map['amount_cents'] = Variable<int>(amountCents);
    map['category'] = Variable<String>(category);
    map['frequency'] = Variable<String>(frequency);
    map['start_date'] = Variable<DateTime>(startDate);
    map['next_due_date'] = Variable<DateTime>(nextDueDate);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || lastGeneratedDate != null) {
      map['last_generated_date'] = Variable<DateTime>(lastGeneratedDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RecurringTransactionsCompanion toCompanion(bool nullToAbsent) {
    return RecurringTransactionsCompanion(
      id: Value(id),
      type: Value(type),
      name: Value(name),
      amountCents: Value(amountCents),
      category: Value(category),
      frequency: Value(frequency),
      startDate: Value(startDate),
      nextDueDate: Value(nextDueDate),
      isActive: Value(isActive),
      lastGeneratedDate: lastGeneratedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastGeneratedDate),
      createdAt: Value(createdAt),
    );
  }

  factory RecurringTransactionTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringTransactionTableData(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      name: serializer.fromJson<String>(json['name']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      category: serializer.fromJson<String>(json['category']),
      frequency: serializer.fromJson<String>(json['frequency']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      nextDueDate: serializer.fromJson<DateTime>(json['nextDueDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      lastGeneratedDate:
          serializer.fromJson<DateTime?>(json['lastGeneratedDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'name': serializer.toJson<String>(name),
      'amountCents': serializer.toJson<int>(amountCents),
      'category': serializer.toJson<String>(category),
      'frequency': serializer.toJson<String>(frequency),
      'startDate': serializer.toJson<DateTime>(startDate),
      'nextDueDate': serializer.toJson<DateTime>(nextDueDate),
      'isActive': serializer.toJson<bool>(isActive),
      'lastGeneratedDate': serializer.toJson<DateTime?>(lastGeneratedDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RecurringTransactionTableData copyWith(
          {String? id,
          String? type,
          String? name,
          int? amountCents,
          String? category,
          String? frequency,
          DateTime? startDate,
          DateTime? nextDueDate,
          bool? isActive,
          Value<DateTime?> lastGeneratedDate = const Value.absent(),
          DateTime? createdAt}) =>
      RecurringTransactionTableData(
        id: id ?? this.id,
        type: type ?? this.type,
        name: name ?? this.name,
        amountCents: amountCents ?? this.amountCents,
        category: category ?? this.category,
        frequency: frequency ?? this.frequency,
        startDate: startDate ?? this.startDate,
        nextDueDate: nextDueDate ?? this.nextDueDate,
        isActive: isActive ?? this.isActive,
        lastGeneratedDate: lastGeneratedDate.present
            ? lastGeneratedDate.value
            : this.lastGeneratedDate,
        createdAt: createdAt ?? this.createdAt,
      );
  RecurringTransactionTableData copyWithCompanion(
      RecurringTransactionsCompanion data) {
    return RecurringTransactionTableData(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      amountCents:
          data.amountCents.present ? data.amountCents.value : this.amountCents,
      category: data.category.present ? data.category.value : this.category,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      nextDueDate:
          data.nextDueDate.present ? data.nextDueDate.value : this.nextDueDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      lastGeneratedDate: data.lastGeneratedDate.present
          ? data.lastGeneratedDate.value
          : this.lastGeneratedDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringTransactionTableData(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('amountCents: $amountCents, ')
          ..write('category: $category, ')
          ..write('frequency: $frequency, ')
          ..write('startDate: $startDate, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('isActive: $isActive, ')
          ..write('lastGeneratedDate: $lastGeneratedDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      type,
      name,
      amountCents,
      category,
      frequency,
      startDate,
      nextDueDate,
      isActive,
      lastGeneratedDate,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringTransactionTableData &&
          other.id == this.id &&
          other.type == this.type &&
          other.name == this.name &&
          other.amountCents == this.amountCents &&
          other.category == this.category &&
          other.frequency == this.frequency &&
          other.startDate == this.startDate &&
          other.nextDueDate == this.nextDueDate &&
          other.isActive == this.isActive &&
          other.lastGeneratedDate == this.lastGeneratedDate &&
          other.createdAt == this.createdAt);
}

class RecurringTransactionsCompanion
    extends UpdateCompanion<RecurringTransactionTableData> {
  final Value<String> id;
  final Value<String> type;
  final Value<String> name;
  final Value<int> amountCents;
  final Value<String> category;
  final Value<String> frequency;
  final Value<DateTime> startDate;
  final Value<DateTime> nextDueDate;
  final Value<bool> isActive;
  final Value<DateTime?> lastGeneratedDate;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RecurringTransactionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.category = const Value.absent(),
    this.frequency = const Value.absent(),
    this.startDate = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.isActive = const Value.absent(),
    this.lastGeneratedDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurringTransactionsCompanion.insert({
    required String id,
    required String type,
    required String name,
    required int amountCents,
    required String category,
    required String frequency,
    required DateTime startDate,
    required DateTime nextDueDate,
    this.isActive = const Value.absent(),
    this.lastGeneratedDate = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        type = Value(type),
        name = Value(name),
        amountCents = Value(amountCents),
        category = Value(category),
        frequency = Value(frequency),
        startDate = Value(startDate),
        nextDueDate = Value(nextDueDate),
        createdAt = Value(createdAt);
  static Insertable<RecurringTransactionTableData> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? name,
    Expression<int>? amountCents,
    Expression<String>? category,
    Expression<String>? frequency,
    Expression<DateTime>? startDate,
    Expression<DateTime>? nextDueDate,
    Expression<bool>? isActive,
    Expression<DateTime>? lastGeneratedDate,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (amountCents != null) 'amount_cents': amountCents,
      if (category != null) 'category': category,
      if (frequency != null) 'frequency': frequency,
      if (startDate != null) 'start_date': startDate,
      if (nextDueDate != null) 'next_due_date': nextDueDate,
      if (isActive != null) 'is_active': isActive,
      if (lastGeneratedDate != null) 'last_generated_date': lastGeneratedDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurringTransactionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? type,
      Value<String>? name,
      Value<int>? amountCents,
      Value<String>? category,
      Value<String>? frequency,
      Value<DateTime>? startDate,
      Value<DateTime>? nextDueDate,
      Value<bool>? isActive,
      Value<DateTime?>? lastGeneratedDate,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return RecurringTransactionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      amountCents: amountCents ?? this.amountCents,
      category: category ?? this.category,
      frequency: frequency ?? this.frequency,
      startDate: startDate ?? this.startDate,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      isActive: isActive ?? this.isActive,
      lastGeneratedDate: lastGeneratedDate ?? this.lastGeneratedDate,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (nextDueDate.present) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (lastGeneratedDate.present) {
      map['last_generated_date'] = Variable<DateTime>(lastGeneratedDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('amountCents: $amountCents, ')
          ..write('category: $category, ')
          ..write('frequency: $frequency, ')
          ..write('startDate: $startDate, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('isActive: $isActive, ')
          ..write('lastGeneratedDate: $lastGeneratedDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudentDocumentsTable extends StudentDocuments
    with TableInfo<$StudentDocumentsTable, StudentDocumentTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _docTypeMeta =
      const VerificationMeta('docType');
  @override
  late final GeneratedColumn<String> docType = GeneratedColumn<String>(
      'doc_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _fileNameMeta =
      const VerificationMeta('fileName');
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
      'file_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _fileBytesBase64Meta =
      const VerificationMeta('fileBytesBase64');
  @override
  late final GeneratedColumn<String> fileBytesBase64 = GeneratedColumn<String>(
      'file_bytes_base64', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _linkedTransactionIdMeta =
      const VerificationMeta('linkedTransactionId');
  @override
  late final GeneratedColumn<String> linkedTransactionId =
      GeneratedColumn<String>('linked_transaction_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        docType,
        note,
        fileName,
        mimeType,
        fileBytesBase64,
        linkedTransactionId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_documents';
  @override
  VerificationContext validateIntegrity(
      Insertable<StudentDocumentTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('doc_type')) {
      context.handle(_docTypeMeta,
          docType.isAcceptableOrUnknown(data['doc_type']!, _docTypeMeta));
    } else if (isInserting) {
      context.missing(_docTypeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(_fileNameMeta,
          fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta));
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    }
    if (data.containsKey('file_bytes_base64')) {
      context.handle(
          _fileBytesBase64Meta,
          fileBytesBase64.isAcceptableOrUnknown(
              data['file_bytes_base64']!, _fileBytesBase64Meta));
    }
    if (data.containsKey('linked_transaction_id')) {
      context.handle(
          _linkedTransactionIdMeta,
          linkedTransactionId.isAcceptableOrUnknown(
              data['linked_transaction_id']!, _linkedTransactionIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentDocumentTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentDocumentTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      docType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doc_type'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      fileName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_name']),
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type']),
      fileBytesBase64: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}file_bytes_base64']),
      linkedTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}linked_transaction_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $StudentDocumentsTable createAlias(String alias) {
    return $StudentDocumentsTable(attachedDatabase, alias);
  }
}

class StudentDocumentTableData extends DataClass
    implements Insertable<StudentDocumentTableData> {
  final String id;
  final String title;
  final String docType;
  final String? note;
  final String? fileName;
  final String? mimeType;
  final String? fileBytesBase64;
  final String? linkedTransactionId;
  final DateTime createdAt;
  const StudentDocumentTableData(
      {required this.id,
      required this.title,
      required this.docType,
      this.note,
      this.fileName,
      this.mimeType,
      this.fileBytesBase64,
      this.linkedTransactionId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['doc_type'] = Variable<String>(docType);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || fileName != null) {
      map['file_name'] = Variable<String>(fileName);
    }
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || fileBytesBase64 != null) {
      map['file_bytes_base64'] = Variable<String>(fileBytesBase64);
    }
    if (!nullToAbsent || linkedTransactionId != null) {
      map['linked_transaction_id'] = Variable<String>(linkedTransactionId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentDocumentsCompanion toCompanion(bool nullToAbsent) {
    return StudentDocumentsCompanion(
      id: Value(id),
      title: Value(title),
      docType: Value(docType),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      fileName: fileName == null && nullToAbsent
          ? const Value.absent()
          : Value(fileName),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      fileBytesBase64: fileBytesBase64 == null && nullToAbsent
          ? const Value.absent()
          : Value(fileBytesBase64),
      linkedTransactionId: linkedTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedTransactionId),
      createdAt: Value(createdAt),
    );
  }

  factory StudentDocumentTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentDocumentTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      docType: serializer.fromJson<String>(json['docType']),
      note: serializer.fromJson<String?>(json['note']),
      fileName: serializer.fromJson<String?>(json['fileName']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      fileBytesBase64: serializer.fromJson<String?>(json['fileBytesBase64']),
      linkedTransactionId:
          serializer.fromJson<String?>(json['linkedTransactionId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'docType': serializer.toJson<String>(docType),
      'note': serializer.toJson<String?>(note),
      'fileName': serializer.toJson<String?>(fileName),
      'mimeType': serializer.toJson<String?>(mimeType),
      'fileBytesBase64': serializer.toJson<String?>(fileBytesBase64),
      'linkedTransactionId': serializer.toJson<String?>(linkedTransactionId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudentDocumentTableData copyWith(
          {String? id,
          String? title,
          String? docType,
          Value<String?> note = const Value.absent(),
          Value<String?> fileName = const Value.absent(),
          Value<String?> mimeType = const Value.absent(),
          Value<String?> fileBytesBase64 = const Value.absent(),
          Value<String?> linkedTransactionId = const Value.absent(),
          DateTime? createdAt}) =>
      StudentDocumentTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        docType: docType ?? this.docType,
        note: note.present ? note.value : this.note,
        fileName: fileName.present ? fileName.value : this.fileName,
        mimeType: mimeType.present ? mimeType.value : this.mimeType,
        fileBytesBase64: fileBytesBase64.present
            ? fileBytesBase64.value
            : this.fileBytesBase64,
        linkedTransactionId: linkedTransactionId.present
            ? linkedTransactionId.value
            : this.linkedTransactionId,
        createdAt: createdAt ?? this.createdAt,
      );
  StudentDocumentTableData copyWithCompanion(StudentDocumentsCompanion data) {
    return StudentDocumentTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      docType: data.docType.present ? data.docType.value : this.docType,
      note: data.note.present ? data.note.value : this.note,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      fileBytesBase64: data.fileBytesBase64.present
          ? data.fileBytesBase64.value
          : this.fileBytesBase64,
      linkedTransactionId: data.linkedTransactionId.present
          ? data.linkedTransactionId.value
          : this.linkedTransactionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentDocumentTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('docType: $docType, ')
          ..write('note: $note, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileBytesBase64: $fileBytesBase64, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, docType, note, fileName, mimeType,
      fileBytesBase64, linkedTransactionId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentDocumentTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.docType == this.docType &&
          other.note == this.note &&
          other.fileName == this.fileName &&
          other.mimeType == this.mimeType &&
          other.fileBytesBase64 == this.fileBytesBase64 &&
          other.linkedTransactionId == this.linkedTransactionId &&
          other.createdAt == this.createdAt);
}

class StudentDocumentsCompanion
    extends UpdateCompanion<StudentDocumentTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> docType;
  final Value<String?> note;
  final Value<String?> fileName;
  final Value<String?> mimeType;
  final Value<String?> fileBytesBase64;
  final Value<String?> linkedTransactionId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StudentDocumentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.docType = const Value.absent(),
    this.note = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileBytesBase64 = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentDocumentsCompanion.insert({
    required String id,
    required String title,
    required String docType,
    this.note = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.fileBytesBase64 = const Value.absent(),
    this.linkedTransactionId = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        docType = Value(docType),
        createdAt = Value(createdAt);
  static Insertable<StudentDocumentTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? docType,
    Expression<String>? note,
    Expression<String>? fileName,
    Expression<String>? mimeType,
    Expression<String>? fileBytesBase64,
    Expression<String>? linkedTransactionId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (docType != null) 'doc_type': docType,
      if (note != null) 'note': note,
      if (fileName != null) 'file_name': fileName,
      if (mimeType != null) 'mime_type': mimeType,
      if (fileBytesBase64 != null) 'file_bytes_base64': fileBytesBase64,
      if (linkedTransactionId != null)
        'linked_transaction_id': linkedTransactionId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentDocumentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? docType,
      Value<String?>? note,
      Value<String?>? fileName,
      Value<String?>? mimeType,
      Value<String?>? fileBytesBase64,
      Value<String?>? linkedTransactionId,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return StudentDocumentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      docType: docType ?? this.docType,
      note: note ?? this.note,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      fileBytesBase64: fileBytesBase64 ?? this.fileBytesBase64,
      linkedTransactionId: linkedTransactionId ?? this.linkedTransactionId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (docType.present) {
      map['doc_type'] = Variable<String>(docType.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (fileBytesBase64.present) {
      map['file_bytes_base64'] = Variable<String>(fileBytesBase64.value);
    }
    if (linkedTransactionId.present) {
      map['linked_transaction_id'] =
          Variable<String>(linkedTransactionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('docType: $docType, ')
          ..write('note: $note, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('fileBytesBase64: $fileBytesBase64, ')
          ..write('linkedTransactionId: $linkedTransactionId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudentCoursesTable extends StudentCourses
    with TableInfo<$StudentCoursesTable, StudentCourseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentCoursesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _instructorMeta =
      const VerificationMeta('instructor');
  @override
  late final GeneratedColumn<String> instructor = GeneratedColumn<String>(
      'instructor', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
      'room', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _creditHoursMeta =
      const VerificationMeta('creditHours');
  @override
  late final GeneratedColumn<double> creditHours = GeneratedColumn<double>(
      'credit_hours', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(3.0));
  static const VerificationMeta _targetAttendancePctMeta =
      const VerificationMeta('targetAttendancePct');
  @override
  late final GeneratedColumn<double> targetAttendancePct =
      GeneratedColumn<double>('target_attendance_pct', aliasedName, false,
          type: DriftSqlType.double,
          requiredDuringInsert: false,
          defaultValue: const Constant(75.0));
  static const VerificationMeta _attendedClassesMeta =
      const VerificationMeta('attendedClasses');
  @override
  late final GeneratedColumn<int> attendedClasses = GeneratedColumn<int>(
      'attended_classes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalClassesMeta =
      const VerificationMeta('totalClasses');
  @override
  late final GeneratedColumn<int> totalClasses = GeneratedColumn<int>(
      'total_classes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _gradePointsMeta =
      const VerificationMeta('gradePoints');
  @override
  late final GeneratedColumn<double> gradePoints = GeneratedColumn<double>(
      'grade_points', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _semesterMeta =
      const VerificationMeta('semester');
  @override
  late final GeneratedColumn<String> semester = GeneratedColumn<String>(
      'semester', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Current'));
  static const VerificationMeta _scheduleDaysMeta =
      const VerificationMeta('scheduleDays');
  @override
  late final GeneratedColumn<String> scheduleDays = GeneratedColumn<String>(
      'schedule_days', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _scheduleTimeMeta =
      const VerificationMeta('scheduleTime');
  @override
  late final GeneratedColumn<String> scheduleTime = GeneratedColumn<String>(
      'schedule_time', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        code,
        name,
        instructor,
        room,
        creditHours,
        targetAttendancePct,
        attendedClasses,
        totalClasses,
        gradePoints,
        semester,
        scheduleDays,
        scheduleTime,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_courses';
  @override
  VerificationContext validateIntegrity(
      Insertable<StudentCourseTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('instructor')) {
      context.handle(
          _instructorMeta,
          instructor.isAcceptableOrUnknown(
              data['instructor']!, _instructorMeta));
    }
    if (data.containsKey('room')) {
      context.handle(
          _roomMeta, room.isAcceptableOrUnknown(data['room']!, _roomMeta));
    }
    if (data.containsKey('credit_hours')) {
      context.handle(
          _creditHoursMeta,
          creditHours.isAcceptableOrUnknown(
              data['credit_hours']!, _creditHoursMeta));
    }
    if (data.containsKey('target_attendance_pct')) {
      context.handle(
          _targetAttendancePctMeta,
          targetAttendancePct.isAcceptableOrUnknown(
              data['target_attendance_pct']!, _targetAttendancePctMeta));
    }
    if (data.containsKey('attended_classes')) {
      context.handle(
          _attendedClassesMeta,
          attendedClasses.isAcceptableOrUnknown(
              data['attended_classes']!, _attendedClassesMeta));
    }
    if (data.containsKey('total_classes')) {
      context.handle(
          _totalClassesMeta,
          totalClasses.isAcceptableOrUnknown(
              data['total_classes']!, _totalClassesMeta));
    }
    if (data.containsKey('grade_points')) {
      context.handle(
          _gradePointsMeta,
          gradePoints.isAcceptableOrUnknown(
              data['grade_points']!, _gradePointsMeta));
    }
    if (data.containsKey('semester')) {
      context.handle(_semesterMeta,
          semester.isAcceptableOrUnknown(data['semester']!, _semesterMeta));
    }
    if (data.containsKey('schedule_days')) {
      context.handle(
          _scheduleDaysMeta,
          scheduleDays.isAcceptableOrUnknown(
              data['schedule_days']!, _scheduleDaysMeta));
    }
    if (data.containsKey('schedule_time')) {
      context.handle(
          _scheduleTimeMeta,
          scheduleTime.isAcceptableOrUnknown(
              data['schedule_time']!, _scheduleTimeMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentCourseTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentCourseTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      instructor: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructor']),
      room: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}room']),
      creditHours: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}credit_hours'])!,
      targetAttendancePct: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}target_attendance_pct'])!,
      attendedClasses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attended_classes'])!,
      totalClasses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_classes'])!,
      gradePoints: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}grade_points']),
      semester: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}semester'])!,
      scheduleDays: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}schedule_days'])!,
      scheduleTime: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}schedule_time'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $StudentCoursesTable createAlias(String alias) {
    return $StudentCoursesTable(attachedDatabase, alias);
  }
}

class StudentCourseTableData extends DataClass
    implements Insertable<StudentCourseTableData> {
  final String id;
  final String code;
  final String name;
  final String? instructor;
  final String? room;
  final double creditHours;
  final double targetAttendancePct;
  final int attendedClasses;
  final int totalClasses;
  final double? gradePoints;
  final String semester;
  final String scheduleDays;
  final String scheduleTime;
  final DateTime createdAt;
  const StudentCourseTableData(
      {required this.id,
      required this.code,
      required this.name,
      this.instructor,
      this.room,
      required this.creditHours,
      required this.targetAttendancePct,
      required this.attendedClasses,
      required this.totalClasses,
      this.gradePoints,
      required this.semester,
      required this.scheduleDays,
      required this.scheduleTime,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || instructor != null) {
      map['instructor'] = Variable<String>(instructor);
    }
    if (!nullToAbsent || room != null) {
      map['room'] = Variable<String>(room);
    }
    map['credit_hours'] = Variable<double>(creditHours);
    map['target_attendance_pct'] = Variable<double>(targetAttendancePct);
    map['attended_classes'] = Variable<int>(attendedClasses);
    map['total_classes'] = Variable<int>(totalClasses);
    if (!nullToAbsent || gradePoints != null) {
      map['grade_points'] = Variable<double>(gradePoints);
    }
    map['semester'] = Variable<String>(semester);
    map['schedule_days'] = Variable<String>(scheduleDays);
    map['schedule_time'] = Variable<String>(scheduleTime);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentCoursesCompanion toCompanion(bool nullToAbsent) {
    return StudentCoursesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      instructor: instructor == null && nullToAbsent
          ? const Value.absent()
          : Value(instructor),
      room: room == null && nullToAbsent ? const Value.absent() : Value(room),
      creditHours: Value(creditHours),
      targetAttendancePct: Value(targetAttendancePct),
      attendedClasses: Value(attendedClasses),
      totalClasses: Value(totalClasses),
      gradePoints: gradePoints == null && nullToAbsent
          ? const Value.absent()
          : Value(gradePoints),
      semester: Value(semester),
      scheduleDays: Value(scheduleDays),
      scheduleTime: Value(scheduleTime),
      createdAt: Value(createdAt),
    );
  }

  factory StudentCourseTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentCourseTableData(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      instructor: serializer.fromJson<String?>(json['instructor']),
      room: serializer.fromJson<String?>(json['room']),
      creditHours: serializer.fromJson<double>(json['creditHours']),
      targetAttendancePct:
          serializer.fromJson<double>(json['targetAttendancePct']),
      attendedClasses: serializer.fromJson<int>(json['attendedClasses']),
      totalClasses: serializer.fromJson<int>(json['totalClasses']),
      gradePoints: serializer.fromJson<double?>(json['gradePoints']),
      semester: serializer.fromJson<String>(json['semester']),
      scheduleDays: serializer.fromJson<String>(json['scheduleDays']),
      scheduleTime: serializer.fromJson<String>(json['scheduleTime']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'instructor': serializer.toJson<String?>(instructor),
      'room': serializer.toJson<String?>(room),
      'creditHours': serializer.toJson<double>(creditHours),
      'targetAttendancePct': serializer.toJson<double>(targetAttendancePct),
      'attendedClasses': serializer.toJson<int>(attendedClasses),
      'totalClasses': serializer.toJson<int>(totalClasses),
      'gradePoints': serializer.toJson<double?>(gradePoints),
      'semester': serializer.toJson<String>(semester),
      'scheduleDays': serializer.toJson<String>(scheduleDays),
      'scheduleTime': serializer.toJson<String>(scheduleTime),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudentCourseTableData copyWith(
          {String? id,
          String? code,
          String? name,
          Value<String?> instructor = const Value.absent(),
          Value<String?> room = const Value.absent(),
          double? creditHours,
          double? targetAttendancePct,
          int? attendedClasses,
          int? totalClasses,
          Value<double?> gradePoints = const Value.absent(),
          String? semester,
          String? scheduleDays,
          String? scheduleTime,
          DateTime? createdAt}) =>
      StudentCourseTableData(
        id: id ?? this.id,
        code: code ?? this.code,
        name: name ?? this.name,
        instructor: instructor.present ? instructor.value : this.instructor,
        room: room.present ? room.value : this.room,
        creditHours: creditHours ?? this.creditHours,
        targetAttendancePct: targetAttendancePct ?? this.targetAttendancePct,
        attendedClasses: attendedClasses ?? this.attendedClasses,
        totalClasses: totalClasses ?? this.totalClasses,
        gradePoints: gradePoints.present ? gradePoints.value : this.gradePoints,
        semester: semester ?? this.semester,
        scheduleDays: scheduleDays ?? this.scheduleDays,
        scheduleTime: scheduleTime ?? this.scheduleTime,
        createdAt: createdAt ?? this.createdAt,
      );
  StudentCourseTableData copyWithCompanion(StudentCoursesCompanion data) {
    return StudentCourseTableData(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      instructor:
          data.instructor.present ? data.instructor.value : this.instructor,
      room: data.room.present ? data.room.value : this.room,
      creditHours:
          data.creditHours.present ? data.creditHours.value : this.creditHours,
      targetAttendancePct: data.targetAttendancePct.present
          ? data.targetAttendancePct.value
          : this.targetAttendancePct,
      attendedClasses: data.attendedClasses.present
          ? data.attendedClasses.value
          : this.attendedClasses,
      totalClasses: data.totalClasses.present
          ? data.totalClasses.value
          : this.totalClasses,
      gradePoints:
          data.gradePoints.present ? data.gradePoints.value : this.gradePoints,
      semester: data.semester.present ? data.semester.value : this.semester,
      scheduleDays: data.scheduleDays.present
          ? data.scheduleDays.value
          : this.scheduleDays,
      scheduleTime: data.scheduleTime.present
          ? data.scheduleTime.value
          : this.scheduleTime,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentCourseTableData(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('instructor: $instructor, ')
          ..write('room: $room, ')
          ..write('creditHours: $creditHours, ')
          ..write('targetAttendancePct: $targetAttendancePct, ')
          ..write('attendedClasses: $attendedClasses, ')
          ..write('totalClasses: $totalClasses, ')
          ..write('gradePoints: $gradePoints, ')
          ..write('semester: $semester, ')
          ..write('scheduleDays: $scheduleDays, ')
          ..write('scheduleTime: $scheduleTime, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      code,
      name,
      instructor,
      room,
      creditHours,
      targetAttendancePct,
      attendedClasses,
      totalClasses,
      gradePoints,
      semester,
      scheduleDays,
      scheduleTime,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentCourseTableData &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.instructor == this.instructor &&
          other.room == this.room &&
          other.creditHours == this.creditHours &&
          other.targetAttendancePct == this.targetAttendancePct &&
          other.attendedClasses == this.attendedClasses &&
          other.totalClasses == this.totalClasses &&
          other.gradePoints == this.gradePoints &&
          other.semester == this.semester &&
          other.scheduleDays == this.scheduleDays &&
          other.scheduleTime == this.scheduleTime &&
          other.createdAt == this.createdAt);
}

class StudentCoursesCompanion extends UpdateCompanion<StudentCourseTableData> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String?> instructor;
  final Value<String?> room;
  final Value<double> creditHours;
  final Value<double> targetAttendancePct;
  final Value<int> attendedClasses;
  final Value<int> totalClasses;
  final Value<double?> gradePoints;
  final Value<String> semester;
  final Value<String> scheduleDays;
  final Value<String> scheduleTime;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StudentCoursesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.instructor = const Value.absent(),
    this.room = const Value.absent(),
    this.creditHours = const Value.absent(),
    this.targetAttendancePct = const Value.absent(),
    this.attendedClasses = const Value.absent(),
    this.totalClasses = const Value.absent(),
    this.gradePoints = const Value.absent(),
    this.semester = const Value.absent(),
    this.scheduleDays = const Value.absent(),
    this.scheduleTime = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentCoursesCompanion.insert({
    required String id,
    required String code,
    required String name,
    this.instructor = const Value.absent(),
    this.room = const Value.absent(),
    this.creditHours = const Value.absent(),
    this.targetAttendancePct = const Value.absent(),
    this.attendedClasses = const Value.absent(),
    this.totalClasses = const Value.absent(),
    this.gradePoints = const Value.absent(),
    this.semester = const Value.absent(),
    this.scheduleDays = const Value.absent(),
    this.scheduleTime = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        code = Value(code),
        name = Value(name),
        createdAt = Value(createdAt);
  static Insertable<StudentCourseTableData> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? instructor,
    Expression<String>? room,
    Expression<double>? creditHours,
    Expression<double>? targetAttendancePct,
    Expression<int>? attendedClasses,
    Expression<int>? totalClasses,
    Expression<double>? gradePoints,
    Expression<String>? semester,
    Expression<String>? scheduleDays,
    Expression<String>? scheduleTime,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (instructor != null) 'instructor': instructor,
      if (room != null) 'room': room,
      if (creditHours != null) 'credit_hours': creditHours,
      if (targetAttendancePct != null)
        'target_attendance_pct': targetAttendancePct,
      if (attendedClasses != null) 'attended_classes': attendedClasses,
      if (totalClasses != null) 'total_classes': totalClasses,
      if (gradePoints != null) 'grade_points': gradePoints,
      if (semester != null) 'semester': semester,
      if (scheduleDays != null) 'schedule_days': scheduleDays,
      if (scheduleTime != null) 'schedule_time': scheduleTime,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentCoursesCompanion copyWith(
      {Value<String>? id,
      Value<String>? code,
      Value<String>? name,
      Value<String?>? instructor,
      Value<String?>? room,
      Value<double>? creditHours,
      Value<double>? targetAttendancePct,
      Value<int>? attendedClasses,
      Value<int>? totalClasses,
      Value<double?>? gradePoints,
      Value<String>? semester,
      Value<String>? scheduleDays,
      Value<String>? scheduleTime,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return StudentCoursesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      instructor: instructor ?? this.instructor,
      room: room ?? this.room,
      creditHours: creditHours ?? this.creditHours,
      targetAttendancePct: targetAttendancePct ?? this.targetAttendancePct,
      attendedClasses: attendedClasses ?? this.attendedClasses,
      totalClasses: totalClasses ?? this.totalClasses,
      gradePoints: gradePoints ?? this.gradePoints,
      semester: semester ?? this.semester,
      scheduleDays: scheduleDays ?? this.scheduleDays,
      scheduleTime: scheduleTime ?? this.scheduleTime,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (instructor.present) {
      map['instructor'] = Variable<String>(instructor.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (creditHours.present) {
      map['credit_hours'] = Variable<double>(creditHours.value);
    }
    if (targetAttendancePct.present) {
      map['target_attendance_pct'] =
          Variable<double>(targetAttendancePct.value);
    }
    if (attendedClasses.present) {
      map['attended_classes'] = Variable<int>(attendedClasses.value);
    }
    if (totalClasses.present) {
      map['total_classes'] = Variable<int>(totalClasses.value);
    }
    if (gradePoints.present) {
      map['grade_points'] = Variable<double>(gradePoints.value);
    }
    if (semester.present) {
      map['semester'] = Variable<String>(semester.value);
    }
    if (scheduleDays.present) {
      map['schedule_days'] = Variable<String>(scheduleDays.value);
    }
    if (scheduleTime.present) {
      map['schedule_time'] = Variable<String>(scheduleTime.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentCoursesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('instructor: $instructor, ')
          ..write('room: $room, ')
          ..write('creditHours: $creditHours, ')
          ..write('targetAttendancePct: $targetAttendancePct, ')
          ..write('attendedClasses: $attendedClasses, ')
          ..write('totalClasses: $totalClasses, ')
          ..write('gradePoints: $gradePoints, ')
          ..write('semester: $semester, ')
          ..write('scheduleDays: $scheduleDays, ')
          ..write('scheduleTime: $scheduleTime, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicTasksTable extends AcademicTasks
    with TableInfo<$AcademicTasksTable, AcademicTaskTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _courseNameMeta =
      const VerificationMeta('courseName');
  @override
  late final GeneratedColumn<String> courseName = GeneratedColumn<String>(
      'course_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _taskTypeMeta =
      const VerificationMeta('taskType');
  @override
  late final GeneratedColumn<String> taskType = GeneratedColumn<String>(
      'task_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
      'priority', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('medium'));
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        courseName,
        taskType,
        dueDate,
        priority,
        isCompleted,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_tasks';
  @override
  VerificationContext validateIntegrity(
      Insertable<AcademicTaskTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('course_name')) {
      context.handle(
          _courseNameMeta,
          courseName.isAcceptableOrUnknown(
              data['course_name']!, _courseNameMeta));
    }
    if (data.containsKey('task_type')) {
      context.handle(_taskTypeMeta,
          taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta));
    } else if (isInserting) {
      context.missing(_taskTypeMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicTaskTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicTaskTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      courseName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}course_name']),
      taskType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}task_type'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}priority'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AcademicTasksTable createAlias(String alias) {
    return $AcademicTasksTable(attachedDatabase, alias);
  }
}

class AcademicTaskTableData extends DataClass
    implements Insertable<AcademicTaskTableData> {
  final String id;
  final String title;
  final String? courseName;
  final String taskType;
  final DateTime dueDate;
  final String priority;
  final bool isCompleted;
  final String? notes;
  final DateTime createdAt;
  const AcademicTaskTableData(
      {required this.id,
      required this.title,
      this.courseName,
      required this.taskType,
      required this.dueDate,
      required this.priority,
      required this.isCompleted,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || courseName != null) {
      map['course_name'] = Variable<String>(courseName);
    }
    map['task_type'] = Variable<String>(taskType);
    map['due_date'] = Variable<DateTime>(dueDate);
    map['priority'] = Variable<String>(priority);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AcademicTasksCompanion toCompanion(bool nullToAbsent) {
    return AcademicTasksCompanion(
      id: Value(id),
      title: Value(title),
      courseName: courseName == null && nullToAbsent
          ? const Value.absent()
          : Value(courseName),
      taskType: Value(taskType),
      dueDate: Value(dueDate),
      priority: Value(priority),
      isCompleted: Value(isCompleted),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory AcademicTaskTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicTaskTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      courseName: serializer.fromJson<String?>(json['courseName']),
      taskType: serializer.fromJson<String>(json['taskType']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      priority: serializer.fromJson<String>(json['priority']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'courseName': serializer.toJson<String?>(courseName),
      'taskType': serializer.toJson<String>(taskType),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'priority': serializer.toJson<String>(priority),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AcademicTaskTableData copyWith(
          {String? id,
          String? title,
          Value<String?> courseName = const Value.absent(),
          String? taskType,
          DateTime? dueDate,
          String? priority,
          bool? isCompleted,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      AcademicTaskTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        courseName: courseName.present ? courseName.value : this.courseName,
        taskType: taskType ?? this.taskType,
        dueDate: dueDate ?? this.dueDate,
        priority: priority ?? this.priority,
        isCompleted: isCompleted ?? this.isCompleted,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  AcademicTaskTableData copyWithCompanion(AcademicTasksCompanion data) {
    return AcademicTaskTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      courseName:
          data.courseName.present ? data.courseName.value : this.courseName,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      priority: data.priority.present ? data.priority.value : this.priority,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicTaskTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('courseName: $courseName, ')
          ..write('taskType: $taskType, ')
          ..write('dueDate: $dueDate, ')
          ..write('priority: $priority, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, courseName, taskType, dueDate,
      priority, isCompleted, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicTaskTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.courseName == this.courseName &&
          other.taskType == this.taskType &&
          other.dueDate == this.dueDate &&
          other.priority == this.priority &&
          other.isCompleted == this.isCompleted &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class AcademicTasksCompanion extends UpdateCompanion<AcademicTaskTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> courseName;
  final Value<String> taskType;
  final Value<DateTime> dueDate;
  final Value<String> priority;
  final Value<bool> isCompleted;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AcademicTasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.courseName = const Value.absent(),
    this.taskType = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.priority = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicTasksCompanion.insert({
    required String id,
    required String title,
    this.courseName = const Value.absent(),
    required String taskType,
    required DateTime dueDate,
    this.priority = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        taskType = Value(taskType),
        dueDate = Value(dueDate),
        createdAt = Value(createdAt);
  static Insertable<AcademicTaskTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? courseName,
    Expression<String>? taskType,
    Expression<DateTime>? dueDate,
    Expression<String>? priority,
    Expression<bool>? isCompleted,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (courseName != null) 'course_name': courseName,
      if (taskType != null) 'task_type': taskType,
      if (dueDate != null) 'due_date': dueDate,
      if (priority != null) 'priority': priority,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicTasksCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String?>? courseName,
      Value<String>? taskType,
      Value<DateTime>? dueDate,
      Value<String>? priority,
      Value<bool>? isCompleted,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return AcademicTasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      taskType: taskType ?? this.taskType,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (courseName.present) {
      map['course_name'] = Variable<String>(courseName.value);
    }
    if (taskType.present) {
      map['task_type'] = Variable<String>(taskType.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicTasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('courseName: $courseName, ')
          ..write('taskType: $taskType, ')
          ..write('dueDate: $dueDate, ')
          ..write('priority: $priority, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MessMealLogsTable extends MessMealLogs
    with TableInfo<$MessMealLogsTable, MessMealLogTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessMealLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mealDateMeta =
      const VerificationMeta('mealDate');
  @override
  late final GeneratedColumn<DateTime> mealDate = GeneratedColumn<DateTime>(
      'meal_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _breakfastMeta =
      const VerificationMeta('breakfast');
  @override
  late final GeneratedColumn<bool> breakfast = GeneratedColumn<bool>(
      'breakfast', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("breakfast" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lunchMeta = const VerificationMeta('lunch');
  @override
  late final GeneratedColumn<bool> lunch = GeneratedColumn<bool>(
      'lunch', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("lunch" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _dinnerMeta = const VerificationMeta('dinner');
  @override
  late final GeneratedColumn<bool> dinner = GeneratedColumn<bool>(
      'dinner', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("dinner" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _dailyRateCentsMeta =
      const VerificationMeta('dailyRateCents');
  @override
  late final GeneratedColumn<int> dailyRateCents = GeneratedColumn<int>(
      'daily_rate_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        mealDate,
        breakfast,
        lunch,
        dinner,
        dailyRateCents,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mess_meal_logs';
  @override
  VerificationContext validateIntegrity(
      Insertable<MessMealLogTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_date')) {
      context.handle(_mealDateMeta,
          mealDate.isAcceptableOrUnknown(data['meal_date']!, _mealDateMeta));
    } else if (isInserting) {
      context.missing(_mealDateMeta);
    }
    if (data.containsKey('breakfast')) {
      context.handle(_breakfastMeta,
          breakfast.isAcceptableOrUnknown(data['breakfast']!, _breakfastMeta));
    }
    if (data.containsKey('lunch')) {
      context.handle(
          _lunchMeta, lunch.isAcceptableOrUnknown(data['lunch']!, _lunchMeta));
    }
    if (data.containsKey('dinner')) {
      context.handle(_dinnerMeta,
          dinner.isAcceptableOrUnknown(data['dinner']!, _dinnerMeta));
    }
    if (data.containsKey('daily_rate_cents')) {
      context.handle(
          _dailyRateCentsMeta,
          dailyRateCents.isAcceptableOrUnknown(
              data['daily_rate_cents']!, _dailyRateCentsMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessMealLogTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessMealLogTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      mealDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}meal_date'])!,
      breakfast: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}breakfast'])!,
      lunch: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}lunch'])!,
      dinner: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}dinner'])!,
      dailyRateCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}daily_rate_cents'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $MessMealLogsTable createAlias(String alias) {
    return $MessMealLogsTable(attachedDatabase, alias);
  }
}

class MessMealLogTableData extends DataClass
    implements Insertable<MessMealLogTableData> {
  final String id;
  final DateTime mealDate;
  final bool breakfast;
  final bool lunch;
  final bool dinner;
  final int dailyRateCents;
  final String? notes;
  final DateTime createdAt;
  const MessMealLogTableData(
      {required this.id,
      required this.mealDate,
      required this.breakfast,
      required this.lunch,
      required this.dinner,
      required this.dailyRateCents,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_date'] = Variable<DateTime>(mealDate);
    map['breakfast'] = Variable<bool>(breakfast);
    map['lunch'] = Variable<bool>(lunch);
    map['dinner'] = Variable<bool>(dinner);
    map['daily_rate_cents'] = Variable<int>(dailyRateCents);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MessMealLogsCompanion toCompanion(bool nullToAbsent) {
    return MessMealLogsCompanion(
      id: Value(id),
      mealDate: Value(mealDate),
      breakfast: Value(breakfast),
      lunch: Value(lunch),
      dinner: Value(dinner),
      dailyRateCents: Value(dailyRateCents),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory MessMealLogTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessMealLogTableData(
      id: serializer.fromJson<String>(json['id']),
      mealDate: serializer.fromJson<DateTime>(json['mealDate']),
      breakfast: serializer.fromJson<bool>(json['breakfast']),
      lunch: serializer.fromJson<bool>(json['lunch']),
      dinner: serializer.fromJson<bool>(json['dinner']),
      dailyRateCents: serializer.fromJson<int>(json['dailyRateCents']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealDate': serializer.toJson<DateTime>(mealDate),
      'breakfast': serializer.toJson<bool>(breakfast),
      'lunch': serializer.toJson<bool>(lunch),
      'dinner': serializer.toJson<bool>(dinner),
      'dailyRateCents': serializer.toJson<int>(dailyRateCents),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MessMealLogTableData copyWith(
          {String? id,
          DateTime? mealDate,
          bool? breakfast,
          bool? lunch,
          bool? dinner,
          int? dailyRateCents,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      MessMealLogTableData(
        id: id ?? this.id,
        mealDate: mealDate ?? this.mealDate,
        breakfast: breakfast ?? this.breakfast,
        lunch: lunch ?? this.lunch,
        dinner: dinner ?? this.dinner,
        dailyRateCents: dailyRateCents ?? this.dailyRateCents,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  MessMealLogTableData copyWithCompanion(MessMealLogsCompanion data) {
    return MessMealLogTableData(
      id: data.id.present ? data.id.value : this.id,
      mealDate: data.mealDate.present ? data.mealDate.value : this.mealDate,
      breakfast: data.breakfast.present ? data.breakfast.value : this.breakfast,
      lunch: data.lunch.present ? data.lunch.value : this.lunch,
      dinner: data.dinner.present ? data.dinner.value : this.dinner,
      dailyRateCents: data.dailyRateCents.present
          ? data.dailyRateCents.value
          : this.dailyRateCents,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessMealLogTableData(')
          ..write('id: $id, ')
          ..write('mealDate: $mealDate, ')
          ..write('breakfast: $breakfast, ')
          ..write('lunch: $lunch, ')
          ..write('dinner: $dinner, ')
          ..write('dailyRateCents: $dailyRateCents, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, mealDate, breakfast, lunch, dinner, dailyRateCents, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessMealLogTableData &&
          other.id == this.id &&
          other.mealDate == this.mealDate &&
          other.breakfast == this.breakfast &&
          other.lunch == this.lunch &&
          other.dinner == this.dinner &&
          other.dailyRateCents == this.dailyRateCents &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class MessMealLogsCompanion extends UpdateCompanion<MessMealLogTableData> {
  final Value<String> id;
  final Value<DateTime> mealDate;
  final Value<bool> breakfast;
  final Value<bool> lunch;
  final Value<bool> dinner;
  final Value<int> dailyRateCents;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MessMealLogsCompanion({
    this.id = const Value.absent(),
    this.mealDate = const Value.absent(),
    this.breakfast = const Value.absent(),
    this.lunch = const Value.absent(),
    this.dinner = const Value.absent(),
    this.dailyRateCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessMealLogsCompanion.insert({
    required String id,
    required DateTime mealDate,
    this.breakfast = const Value.absent(),
    this.lunch = const Value.absent(),
    this.dinner = const Value.absent(),
    this.dailyRateCents = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        mealDate = Value(mealDate),
        createdAt = Value(createdAt);
  static Insertable<MessMealLogTableData> custom({
    Expression<String>? id,
    Expression<DateTime>? mealDate,
    Expression<bool>? breakfast,
    Expression<bool>? lunch,
    Expression<bool>? dinner,
    Expression<int>? dailyRateCents,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealDate != null) 'meal_date': mealDate,
      if (breakfast != null) 'breakfast': breakfast,
      if (lunch != null) 'lunch': lunch,
      if (dinner != null) 'dinner': dinner,
      if (dailyRateCents != null) 'daily_rate_cents': dailyRateCents,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessMealLogsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? mealDate,
      Value<bool>? breakfast,
      Value<bool>? lunch,
      Value<bool>? dinner,
      Value<int>? dailyRateCents,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return MessMealLogsCompanion(
      id: id ?? this.id,
      mealDate: mealDate ?? this.mealDate,
      breakfast: breakfast ?? this.breakfast,
      lunch: lunch ?? this.lunch,
      dinner: dinner ?? this.dinner,
      dailyRateCents: dailyRateCents ?? this.dailyRateCents,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealDate.present) {
      map['meal_date'] = Variable<DateTime>(mealDate.value);
    }
    if (breakfast.present) {
      map['breakfast'] = Variable<bool>(breakfast.value);
    }
    if (lunch.present) {
      map['lunch'] = Variable<bool>(lunch.value);
    }
    if (dinner.present) {
      map['dinner'] = Variable<bool>(dinner.value);
    }
    if (dailyRateCents.present) {
      map['daily_rate_cents'] = Variable<int>(dailyRateCents.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessMealLogsCompanion(')
          ..write('id: $id, ')
          ..write('mealDate: $mealDate, ')
          ..write('breakfast: $breakfast, ')
          ..write('lunch: $lunch, ')
          ..write('dinner: $dinner, ')
          ..write('dailyRateCents: $dailyRateCents, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BillSplitsTable extends BillSplits
    with TableInfo<$BillSplitsTable, BillSplitTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BillSplitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountCentsMeta =
      const VerificationMeta('totalAmountCents');
  @override
  late final GeneratedColumn<int> totalAmountCents = GeneratedColumn<int>(
      'total_amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _splitModeMeta =
      const VerificationMeta('splitMode');
  @override
  late final GeneratedColumn<String> splitMode = GeneratedColumn<String>(
      'split_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('equal'));
  static const VerificationMeta _paidByMeMeta =
      const VerificationMeta('paidByMe');
  @override
  late final GeneratedColumn<bool> paidByMe = GeneratedColumn<bool>(
      'paid_by_me', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("paid_by_me" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        category,
        totalAmountCents,
        splitMode,
        paidByMe,
        notes,
        date,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bill_splits';
  @override
  VerificationContext validateIntegrity(Insertable<BillSplitTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('total_amount_cents')) {
      context.handle(
          _totalAmountCentsMeta,
          totalAmountCents.isAcceptableOrUnknown(
              data['total_amount_cents']!, _totalAmountCentsMeta));
    } else if (isInserting) {
      context.missing(_totalAmountCentsMeta);
    }
    if (data.containsKey('split_mode')) {
      context.handle(_splitModeMeta,
          splitMode.isAcceptableOrUnknown(data['split_mode']!, _splitModeMeta));
    }
    if (data.containsKey('paid_by_me')) {
      context.handle(_paidByMeMeta,
          paidByMe.isAcceptableOrUnknown(data['paid_by_me']!, _paidByMeMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BillSplitTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BillSplitTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      totalAmountCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_amount_cents'])!,
      splitMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}split_mode'])!,
      paidByMe: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}paid_by_me'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $BillSplitsTable createAlias(String alias) {
    return $BillSplitsTable(attachedDatabase, alias);
  }
}

class BillSplitTableData extends DataClass
    implements Insertable<BillSplitTableData> {
  final String id;
  final String title;
  final String category;
  final int totalAmountCents;
  final String splitMode;
  final bool paidByMe;
  final String? notes;
  final DateTime date;
  final DateTime createdAt;
  const BillSplitTableData(
      {required this.id,
      required this.title,
      required this.category,
      required this.totalAmountCents,
      required this.splitMode,
      required this.paidByMe,
      this.notes,
      required this.date,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['total_amount_cents'] = Variable<int>(totalAmountCents);
    map['split_mode'] = Variable<String>(splitMode);
    map['paid_by_me'] = Variable<bool>(paidByMe);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['date'] = Variable<DateTime>(date);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BillSplitsCompanion toCompanion(bool nullToAbsent) {
    return BillSplitsCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      totalAmountCents: Value(totalAmountCents),
      splitMode: Value(splitMode),
      paidByMe: Value(paidByMe),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      date: Value(date),
      createdAt: Value(createdAt),
    );
  }

  factory BillSplitTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BillSplitTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      totalAmountCents: serializer.fromJson<int>(json['totalAmountCents']),
      splitMode: serializer.fromJson<String>(json['splitMode']),
      paidByMe: serializer.fromJson<bool>(json['paidByMe']),
      notes: serializer.fromJson<String?>(json['notes']),
      date: serializer.fromJson<DateTime>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'totalAmountCents': serializer.toJson<int>(totalAmountCents),
      'splitMode': serializer.toJson<String>(splitMode),
      'paidByMe': serializer.toJson<bool>(paidByMe),
      'notes': serializer.toJson<String?>(notes),
      'date': serializer.toJson<DateTime>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BillSplitTableData copyWith(
          {String? id,
          String? title,
          String? category,
          int? totalAmountCents,
          String? splitMode,
          bool? paidByMe,
          Value<String?> notes = const Value.absent(),
          DateTime? date,
          DateTime? createdAt}) =>
      BillSplitTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        category: category ?? this.category,
        totalAmountCents: totalAmountCents ?? this.totalAmountCents,
        splitMode: splitMode ?? this.splitMode,
        paidByMe: paidByMe ?? this.paidByMe,
        notes: notes.present ? notes.value : this.notes,
        date: date ?? this.date,
        createdAt: createdAt ?? this.createdAt,
      );
  BillSplitTableData copyWithCompanion(BillSplitsCompanion data) {
    return BillSplitTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      totalAmountCents: data.totalAmountCents.present
          ? data.totalAmountCents.value
          : this.totalAmountCents,
      splitMode: data.splitMode.present ? data.splitMode.value : this.splitMode,
      paidByMe: data.paidByMe.present ? data.paidByMe.value : this.paidByMe,
      notes: data.notes.present ? data.notes.value : this.notes,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BillSplitTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('splitMode: $splitMode, ')
          ..write('paidByMe: $paidByMe, ')
          ..write('notes: $notes, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, category, totalAmountCents,
      splitMode, paidByMe, notes, date, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BillSplitTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.totalAmountCents == this.totalAmountCents &&
          other.splitMode == this.splitMode &&
          other.paidByMe == this.paidByMe &&
          other.notes == this.notes &&
          other.date == this.date &&
          other.createdAt == this.createdAt);
}

class BillSplitsCompanion extends UpdateCompanion<BillSplitTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> category;
  final Value<int> totalAmountCents;
  final Value<String> splitMode;
  final Value<bool> paidByMe;
  final Value<String?> notes;
  final Value<DateTime> date;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BillSplitsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.totalAmountCents = const Value.absent(),
    this.splitMode = const Value.absent(),
    this.paidByMe = const Value.absent(),
    this.notes = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BillSplitsCompanion.insert({
    required String id,
    required String title,
    required String category,
    required int totalAmountCents,
    this.splitMode = const Value.absent(),
    this.paidByMe = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime date,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        category = Value(category),
        totalAmountCents = Value(totalAmountCents),
        date = Value(date),
        createdAt = Value(createdAt);
  static Insertable<BillSplitTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<int>? totalAmountCents,
    Expression<String>? splitMode,
    Expression<bool>? paidByMe,
    Expression<String>? notes,
    Expression<DateTime>? date,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (totalAmountCents != null) 'total_amount_cents': totalAmountCents,
      if (splitMode != null) 'split_mode': splitMode,
      if (paidByMe != null) 'paid_by_me': paidByMe,
      if (notes != null) 'notes': notes,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BillSplitsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? category,
      Value<int>? totalAmountCents,
      Value<String>? splitMode,
      Value<bool>? paidByMe,
      Value<String?>? notes,
      Value<DateTime>? date,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return BillSplitsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      totalAmountCents: totalAmountCents ?? this.totalAmountCents,
      splitMode: splitMode ?? this.splitMode,
      paidByMe: paidByMe ?? this.paidByMe,
      notes: notes ?? this.notes,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (totalAmountCents.present) {
      map['total_amount_cents'] = Variable<int>(totalAmountCents.value);
    }
    if (splitMode.present) {
      map['split_mode'] = Variable<String>(splitMode.value);
    }
    if (paidByMe.present) {
      map['paid_by_me'] = Variable<bool>(paidByMe.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BillSplitsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('splitMode: $splitMode, ')
          ..write('paidByMe: $paidByMe, ')
          ..write('notes: $notes, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BillSplitParticipantsTable extends BillSplitParticipants
    with TableInfo<$BillSplitParticipantsTable, BillSplitParticipantTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BillSplitParticipantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _splitIdMeta =
      const VerificationMeta('splitId');
  @override
  late final GeneratedColumn<String> splitId = GeneratedColumn<String>(
      'split_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _shareCentsMeta =
      const VerificationMeta('shareCents');
  @override
  late final GeneratedColumn<int> shareCents = GeneratedColumn<int>(
      'share_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _paidCentsMeta =
      const VerificationMeta('paidCents');
  @override
  late final GeneratedColumn<int> paidCents = GeneratedColumn<int>(
      'paid_cents', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isSettledMeta =
      const VerificationMeta('isSettled');
  @override
  late final GeneratedColumn<bool> isSettled = GeneratedColumn<bool>(
      'is_settled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_settled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _khataRecordIdMeta =
      const VerificationMeta('khataRecordId');
  @override
  late final GeneratedColumn<int> khataRecordId = GeneratedColumn<int>(
      'khata_record_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, splitId, name, shareCents, paidCents, isSettled, khataRecordId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bill_split_participants';
  @override
  VerificationContext validateIntegrity(
      Insertable<BillSplitParticipantTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('split_id')) {
      context.handle(_splitIdMeta,
          splitId.isAcceptableOrUnknown(data['split_id']!, _splitIdMeta));
    } else if (isInserting) {
      context.missing(_splitIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('share_cents')) {
      context.handle(
          _shareCentsMeta,
          shareCents.isAcceptableOrUnknown(
              data['share_cents']!, _shareCentsMeta));
    } else if (isInserting) {
      context.missing(_shareCentsMeta);
    }
    if (data.containsKey('paid_cents')) {
      context.handle(_paidCentsMeta,
          paidCents.isAcceptableOrUnknown(data['paid_cents']!, _paidCentsMeta));
    }
    if (data.containsKey('is_settled')) {
      context.handle(_isSettledMeta,
          isSettled.isAcceptableOrUnknown(data['is_settled']!, _isSettledMeta));
    }
    if (data.containsKey('khata_record_id')) {
      context.handle(
          _khataRecordIdMeta,
          khataRecordId.isAcceptableOrUnknown(
              data['khata_record_id']!, _khataRecordIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BillSplitParticipantTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BillSplitParticipantTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      splitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}split_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      shareCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}share_cents'])!,
      paidCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}paid_cents'])!,
      isSettled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_settled'])!,
      khataRecordId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}khata_record_id']),
    );
  }

  @override
  $BillSplitParticipantsTable createAlias(String alias) {
    return $BillSplitParticipantsTable(attachedDatabase, alias);
  }
}

class BillSplitParticipantTableData extends DataClass
    implements Insertable<BillSplitParticipantTableData> {
  final String id;
  final String splitId;
  final String name;
  final int shareCents;
  final int paidCents;
  final bool isSettled;
  final int? khataRecordId;
  const BillSplitParticipantTableData(
      {required this.id,
      required this.splitId,
      required this.name,
      required this.shareCents,
      required this.paidCents,
      required this.isSettled,
      this.khataRecordId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['split_id'] = Variable<String>(splitId);
    map['name'] = Variable<String>(name);
    map['share_cents'] = Variable<int>(shareCents);
    map['paid_cents'] = Variable<int>(paidCents);
    map['is_settled'] = Variable<bool>(isSettled);
    if (!nullToAbsent || khataRecordId != null) {
      map['khata_record_id'] = Variable<int>(khataRecordId);
    }
    return map;
  }

  BillSplitParticipantsCompanion toCompanion(bool nullToAbsent) {
    return BillSplitParticipantsCompanion(
      id: Value(id),
      splitId: Value(splitId),
      name: Value(name),
      shareCents: Value(shareCents),
      paidCents: Value(paidCents),
      isSettled: Value(isSettled),
      khataRecordId: khataRecordId == null && nullToAbsent
          ? const Value.absent()
          : Value(khataRecordId),
    );
  }

  factory BillSplitParticipantTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BillSplitParticipantTableData(
      id: serializer.fromJson<String>(json['id']),
      splitId: serializer.fromJson<String>(json['splitId']),
      name: serializer.fromJson<String>(json['name']),
      shareCents: serializer.fromJson<int>(json['shareCents']),
      paidCents: serializer.fromJson<int>(json['paidCents']),
      isSettled: serializer.fromJson<bool>(json['isSettled']),
      khataRecordId: serializer.fromJson<int?>(json['khataRecordId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'splitId': serializer.toJson<String>(splitId),
      'name': serializer.toJson<String>(name),
      'shareCents': serializer.toJson<int>(shareCents),
      'paidCents': serializer.toJson<int>(paidCents),
      'isSettled': serializer.toJson<bool>(isSettled),
      'khataRecordId': serializer.toJson<int?>(khataRecordId),
    };
  }

  BillSplitParticipantTableData copyWith(
          {String? id,
          String? splitId,
          String? name,
          int? shareCents,
          int? paidCents,
          bool? isSettled,
          Value<int?> khataRecordId = const Value.absent()}) =>
      BillSplitParticipantTableData(
        id: id ?? this.id,
        splitId: splitId ?? this.splitId,
        name: name ?? this.name,
        shareCents: shareCents ?? this.shareCents,
        paidCents: paidCents ?? this.paidCents,
        isSettled: isSettled ?? this.isSettled,
        khataRecordId:
            khataRecordId.present ? khataRecordId.value : this.khataRecordId,
      );
  BillSplitParticipantTableData copyWithCompanion(
      BillSplitParticipantsCompanion data) {
    return BillSplitParticipantTableData(
      id: data.id.present ? data.id.value : this.id,
      splitId: data.splitId.present ? data.splitId.value : this.splitId,
      name: data.name.present ? data.name.value : this.name,
      shareCents:
          data.shareCents.present ? data.shareCents.value : this.shareCents,
      paidCents: data.paidCents.present ? data.paidCents.value : this.paidCents,
      isSettled: data.isSettled.present ? data.isSettled.value : this.isSettled,
      khataRecordId: data.khataRecordId.present
          ? data.khataRecordId.value
          : this.khataRecordId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BillSplitParticipantTableData(')
          ..write('id: $id, ')
          ..write('splitId: $splitId, ')
          ..write('name: $name, ')
          ..write('shareCents: $shareCents, ')
          ..write('paidCents: $paidCents, ')
          ..write('isSettled: $isSettled, ')
          ..write('khataRecordId: $khataRecordId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, splitId, name, shareCents, paidCents, isSettled, khataRecordId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BillSplitParticipantTableData &&
          other.id == this.id &&
          other.splitId == this.splitId &&
          other.name == this.name &&
          other.shareCents == this.shareCents &&
          other.paidCents == this.paidCents &&
          other.isSettled == this.isSettled &&
          other.khataRecordId == this.khataRecordId);
}

class BillSplitParticipantsCompanion
    extends UpdateCompanion<BillSplitParticipantTableData> {
  final Value<String> id;
  final Value<String> splitId;
  final Value<String> name;
  final Value<int> shareCents;
  final Value<int> paidCents;
  final Value<bool> isSettled;
  final Value<int?> khataRecordId;
  final Value<int> rowid;
  const BillSplitParticipantsCompanion({
    this.id = const Value.absent(),
    this.splitId = const Value.absent(),
    this.name = const Value.absent(),
    this.shareCents = const Value.absent(),
    this.paidCents = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.khataRecordId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BillSplitParticipantsCompanion.insert({
    required String id,
    required String splitId,
    required String name,
    required int shareCents,
    this.paidCents = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.khataRecordId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        splitId = Value(splitId),
        name = Value(name),
        shareCents = Value(shareCents);
  static Insertable<BillSplitParticipantTableData> custom({
    Expression<String>? id,
    Expression<String>? splitId,
    Expression<String>? name,
    Expression<int>? shareCents,
    Expression<int>? paidCents,
    Expression<bool>? isSettled,
    Expression<int>? khataRecordId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (splitId != null) 'split_id': splitId,
      if (name != null) 'name': name,
      if (shareCents != null) 'share_cents': shareCents,
      if (paidCents != null) 'paid_cents': paidCents,
      if (isSettled != null) 'is_settled': isSettled,
      if (khataRecordId != null) 'khata_record_id': khataRecordId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BillSplitParticipantsCompanion copyWith(
      {Value<String>? id,
      Value<String>? splitId,
      Value<String>? name,
      Value<int>? shareCents,
      Value<int>? paidCents,
      Value<bool>? isSettled,
      Value<int?>? khataRecordId,
      Value<int>? rowid}) {
    return BillSplitParticipantsCompanion(
      id: id ?? this.id,
      splitId: splitId ?? this.splitId,
      name: name ?? this.name,
      shareCents: shareCents ?? this.shareCents,
      paidCents: paidCents ?? this.paidCents,
      isSettled: isSettled ?? this.isSettled,
      khataRecordId: khataRecordId ?? this.khataRecordId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (splitId.present) {
      map['split_id'] = Variable<String>(splitId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (shareCents.present) {
      map['share_cents'] = Variable<int>(shareCents.value);
    }
    if (paidCents.present) {
      map['paid_cents'] = Variable<int>(paidCents.value);
    }
    if (isSettled.present) {
      map['is_settled'] = Variable<bool>(isSettled.value);
    }
    if (khataRecordId.present) {
      map['khata_record_id'] = Variable<int>(khataRecordId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BillSplitParticipantsCompanion(')
          ..write('id: $id, ')
          ..write('splitId: $splitId, ')
          ..write('name: $name, ')
          ..write('shareCents: $shareCents, ')
          ..write('paidCents: $paidCents, ')
          ..write('isSettled: $isSettled, ')
          ..write('khataRecordId: $khataRecordId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KametiGroupsTable extends KametiGroups
    with TableInfo<$KametiGroupsTable, KametiGroupTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KametiGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _monthlyContributionCentsMeta =
      const VerificationMeta('monthlyContributionCents');
  @override
  late final GeneratedColumn<int> monthlyContributionCents =
      GeneratedColumn<int>('monthly_contribution_cents', aliasedName, false,
          type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalMembersMeta =
      const VerificationMeta('totalMembers');
  @override
  late final GeneratedColumn<int> totalMembers = GeneratedColumn<int>(
      'total_members', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _paidMonthsMeta =
      const VerificationMeta('paidMonths');
  @override
  late final GeneratedColumn<int> paidMonths = GeneratedColumn<int>(
      'paid_months', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _myTurnMonthMeta =
      const VerificationMeta('myTurnMonth');
  @override
  late final GeneratedColumn<int> myTurnMonth = GeneratedColumn<int>(
      'my_turn_month', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _hasReceivedPayoutMeta =
      const VerificationMeta('hasReceivedPayout');
  @override
  late final GeneratedColumn<bool> hasReceivedPayout = GeneratedColumn<bool>(
      'has_received_payout', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_received_payout" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        monthlyContributionCents,
        totalMembers,
        paidMonths,
        myTurnMonth,
        hasReceivedPayout,
        startDate,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kameti_groups';
  @override
  VerificationContext validateIntegrity(
      Insertable<KametiGroupTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('monthly_contribution_cents')) {
      context.handle(
          _monthlyContributionCentsMeta,
          monthlyContributionCents.isAcceptableOrUnknown(
              data['monthly_contribution_cents']!,
              _monthlyContributionCentsMeta));
    } else if (isInserting) {
      context.missing(_monthlyContributionCentsMeta);
    }
    if (data.containsKey('total_members')) {
      context.handle(
          _totalMembersMeta,
          totalMembers.isAcceptableOrUnknown(
              data['total_members']!, _totalMembersMeta));
    } else if (isInserting) {
      context.missing(_totalMembersMeta);
    }
    if (data.containsKey('paid_months')) {
      context.handle(
          _paidMonthsMeta,
          paidMonths.isAcceptableOrUnknown(
              data['paid_months']!, _paidMonthsMeta));
    }
    if (data.containsKey('my_turn_month')) {
      context.handle(
          _myTurnMonthMeta,
          myTurnMonth.isAcceptableOrUnknown(
              data['my_turn_month']!, _myTurnMonthMeta));
    }
    if (data.containsKey('has_received_payout')) {
      context.handle(
          _hasReceivedPayoutMeta,
          hasReceivedPayout.isAcceptableOrUnknown(
              data['has_received_payout']!, _hasReceivedPayoutMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KametiGroupTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KametiGroupTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      monthlyContributionCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}monthly_contribution_cents'])!,
      totalMembers: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_members'])!,
      paidMonths: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}paid_months'])!,
      myTurnMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}my_turn_month'])!,
      hasReceivedPayout: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}has_received_payout'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $KametiGroupsTable createAlias(String alias) {
    return $KametiGroupsTable(attachedDatabase, alias);
  }
}

class KametiGroupTableData extends DataClass
    implements Insertable<KametiGroupTableData> {
  final String id;
  final String name;
  final int monthlyContributionCents;
  final int totalMembers;
  final int paidMonths;
  final int myTurnMonth;
  final bool hasReceivedPayout;
  final DateTime startDate;
  final String? notes;
  final DateTime createdAt;
  const KametiGroupTableData(
      {required this.id,
      required this.name,
      required this.monthlyContributionCents,
      required this.totalMembers,
      required this.paidMonths,
      required this.myTurnMonth,
      required this.hasReceivedPayout,
      required this.startDate,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['monthly_contribution_cents'] = Variable<int>(monthlyContributionCents);
    map['total_members'] = Variable<int>(totalMembers);
    map['paid_months'] = Variable<int>(paidMonths);
    map['my_turn_month'] = Variable<int>(myTurnMonth);
    map['has_received_payout'] = Variable<bool>(hasReceivedPayout);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  KametiGroupsCompanion toCompanion(bool nullToAbsent) {
    return KametiGroupsCompanion(
      id: Value(id),
      name: Value(name),
      monthlyContributionCents: Value(monthlyContributionCents),
      totalMembers: Value(totalMembers),
      paidMonths: Value(paidMonths),
      myTurnMonth: Value(myTurnMonth),
      hasReceivedPayout: Value(hasReceivedPayout),
      startDate: Value(startDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory KametiGroupTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KametiGroupTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      monthlyContributionCents:
          serializer.fromJson<int>(json['monthlyContributionCents']),
      totalMembers: serializer.fromJson<int>(json['totalMembers']),
      paidMonths: serializer.fromJson<int>(json['paidMonths']),
      myTurnMonth: serializer.fromJson<int>(json['myTurnMonth']),
      hasReceivedPayout: serializer.fromJson<bool>(json['hasReceivedPayout']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'monthlyContributionCents':
          serializer.toJson<int>(monthlyContributionCents),
      'totalMembers': serializer.toJson<int>(totalMembers),
      'paidMonths': serializer.toJson<int>(paidMonths),
      'myTurnMonth': serializer.toJson<int>(myTurnMonth),
      'hasReceivedPayout': serializer.toJson<bool>(hasReceivedPayout),
      'startDate': serializer.toJson<DateTime>(startDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  KametiGroupTableData copyWith(
          {String? id,
          String? name,
          int? monthlyContributionCents,
          int? totalMembers,
          int? paidMonths,
          int? myTurnMonth,
          bool? hasReceivedPayout,
          DateTime? startDate,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      KametiGroupTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        monthlyContributionCents:
            monthlyContributionCents ?? this.monthlyContributionCents,
        totalMembers: totalMembers ?? this.totalMembers,
        paidMonths: paidMonths ?? this.paidMonths,
        myTurnMonth: myTurnMonth ?? this.myTurnMonth,
        hasReceivedPayout: hasReceivedPayout ?? this.hasReceivedPayout,
        startDate: startDate ?? this.startDate,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  KametiGroupTableData copyWithCompanion(KametiGroupsCompanion data) {
    return KametiGroupTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      monthlyContributionCents: data.monthlyContributionCents.present
          ? data.monthlyContributionCents.value
          : this.monthlyContributionCents,
      totalMembers: data.totalMembers.present
          ? data.totalMembers.value
          : this.totalMembers,
      paidMonths:
          data.paidMonths.present ? data.paidMonths.value : this.paidMonths,
      myTurnMonth:
          data.myTurnMonth.present ? data.myTurnMonth.value : this.myTurnMonth,
      hasReceivedPayout: data.hasReceivedPayout.present
          ? data.hasReceivedPayout.value
          : this.hasReceivedPayout,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KametiGroupTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('monthlyContributionCents: $monthlyContributionCents, ')
          ..write('totalMembers: $totalMembers, ')
          ..write('paidMonths: $paidMonths, ')
          ..write('myTurnMonth: $myTurnMonth, ')
          ..write('hasReceivedPayout: $hasReceivedPayout, ')
          ..write('startDate: $startDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      monthlyContributionCents,
      totalMembers,
      paidMonths,
      myTurnMonth,
      hasReceivedPayout,
      startDate,
      notes,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KametiGroupTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.monthlyContributionCents == this.monthlyContributionCents &&
          other.totalMembers == this.totalMembers &&
          other.paidMonths == this.paidMonths &&
          other.myTurnMonth == this.myTurnMonth &&
          other.hasReceivedPayout == this.hasReceivedPayout &&
          other.startDate == this.startDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class KametiGroupsCompanion extends UpdateCompanion<KametiGroupTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> monthlyContributionCents;
  final Value<int> totalMembers;
  final Value<int> paidMonths;
  final Value<int> myTurnMonth;
  final Value<bool> hasReceivedPayout;
  final Value<DateTime> startDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const KametiGroupsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.monthlyContributionCents = const Value.absent(),
    this.totalMembers = const Value.absent(),
    this.paidMonths = const Value.absent(),
    this.myTurnMonth = const Value.absent(),
    this.hasReceivedPayout = const Value.absent(),
    this.startDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KametiGroupsCompanion.insert({
    required String id,
    required String name,
    required int monthlyContributionCents,
    required int totalMembers,
    this.paidMonths = const Value.absent(),
    this.myTurnMonth = const Value.absent(),
    this.hasReceivedPayout = const Value.absent(),
    required DateTime startDate,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        monthlyContributionCents = Value(monthlyContributionCents),
        totalMembers = Value(totalMembers),
        startDate = Value(startDate),
        createdAt = Value(createdAt);
  static Insertable<KametiGroupTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? monthlyContributionCents,
    Expression<int>? totalMembers,
    Expression<int>? paidMonths,
    Expression<int>? myTurnMonth,
    Expression<bool>? hasReceivedPayout,
    Expression<DateTime>? startDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (monthlyContributionCents != null)
        'monthly_contribution_cents': monthlyContributionCents,
      if (totalMembers != null) 'total_members': totalMembers,
      if (paidMonths != null) 'paid_months': paidMonths,
      if (myTurnMonth != null) 'my_turn_month': myTurnMonth,
      if (hasReceivedPayout != null) 'has_received_payout': hasReceivedPayout,
      if (startDate != null) 'start_date': startDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KametiGroupsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? monthlyContributionCents,
      Value<int>? totalMembers,
      Value<int>? paidMonths,
      Value<int>? myTurnMonth,
      Value<bool>? hasReceivedPayout,
      Value<DateTime>? startDate,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return KametiGroupsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      monthlyContributionCents:
          monthlyContributionCents ?? this.monthlyContributionCents,
      totalMembers: totalMembers ?? this.totalMembers,
      paidMonths: paidMonths ?? this.paidMonths,
      myTurnMonth: myTurnMonth ?? this.myTurnMonth,
      hasReceivedPayout: hasReceivedPayout ?? this.hasReceivedPayout,
      startDate: startDate ?? this.startDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (monthlyContributionCents.present) {
      map['monthly_contribution_cents'] =
          Variable<int>(monthlyContributionCents.value);
    }
    if (totalMembers.present) {
      map['total_members'] = Variable<int>(totalMembers.value);
    }
    if (paidMonths.present) {
      map['paid_months'] = Variable<int>(paidMonths.value);
    }
    if (myTurnMonth.present) {
      map['my_turn_month'] = Variable<int>(myTurnMonth.value);
    }
    if (hasReceivedPayout.present) {
      map['has_received_payout'] = Variable<bool>(hasReceivedPayout.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KametiGroupsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('monthlyContributionCents: $monthlyContributionCents, ')
          ..write('totalMembers: $totalMembers, ')
          ..write('paidMonths: $paidMonths, ')
          ..write('myTurnMonth: $myTurnMonth, ')
          ..write('hasReceivedPayout: $hasReceivedPayout, ')
          ..write('startDate: $startDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudentFeesTable extends StudentFees
    with TableInfo<$StudentFeesTable, StudentFeeTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentFeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _feeTypeMeta =
      const VerificationMeta('feeType');
  @override
  late final GeneratedColumn<String> feeType = GeneratedColumn<String>(
      'fee_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountCentsMeta =
      const VerificationMeta('totalAmountCents');
  @override
  late final GeneratedColumn<int> totalAmountCents = GeneratedColumn<int>(
      'total_amount_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _scholarshipDiscountCentsMeta =
      const VerificationMeta('scholarshipDiscountCents');
  @override
  late final GeneratedColumn<int> scholarshipDiscountCents =
      GeneratedColumn<int>('scholarship_discount_cents', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(0));
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isPaidMeta = const VerificationMeta('isPaid');
  @override
  late final GeneratedColumn<bool> isPaid = GeneratedColumn<bool>(
      'is_paid', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_paid" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _paidDateMeta =
      const VerificationMeta('paidDate');
  @override
  late final GeneratedColumn<DateTime> paidDate = GeneratedColumn<DateTime>(
      'paid_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        feeType,
        totalAmountCents,
        scholarshipDiscountCents,
        dueDate,
        isPaid,
        paidDate,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_fees';
  @override
  VerificationContext validateIntegrity(
      Insertable<StudentFeeTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('fee_type')) {
      context.handle(_feeTypeMeta,
          feeType.isAcceptableOrUnknown(data['fee_type']!, _feeTypeMeta));
    } else if (isInserting) {
      context.missing(_feeTypeMeta);
    }
    if (data.containsKey('total_amount_cents')) {
      context.handle(
          _totalAmountCentsMeta,
          totalAmountCents.isAcceptableOrUnknown(
              data['total_amount_cents']!, _totalAmountCentsMeta));
    } else if (isInserting) {
      context.missing(_totalAmountCentsMeta);
    }
    if (data.containsKey('scholarship_discount_cents')) {
      context.handle(
          _scholarshipDiscountCentsMeta,
          scholarshipDiscountCents.isAcceptableOrUnknown(
              data['scholarship_discount_cents']!,
              _scholarshipDiscountCentsMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('is_paid')) {
      context.handle(_isPaidMeta,
          isPaid.isAcceptableOrUnknown(data['is_paid']!, _isPaidMeta));
    }
    if (data.containsKey('paid_date')) {
      context.handle(_paidDateMeta,
          paidDate.isAcceptableOrUnknown(data['paid_date']!, _paidDateMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentFeeTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentFeeTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      feeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fee_type'])!,
      totalAmountCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_amount_cents'])!,
      scholarshipDiscountCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}scholarship_discount_cents'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date'])!,
      isPaid: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_paid'])!,
      paidDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}paid_date']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $StudentFeesTable createAlias(String alias) {
    return $StudentFeesTable(attachedDatabase, alias);
  }
}

class StudentFeeTableData extends DataClass
    implements Insertable<StudentFeeTableData> {
  final String id;
  final String title;
  final String feeType;
  final int totalAmountCents;
  final int scholarshipDiscountCents;
  final DateTime dueDate;
  final bool isPaid;
  final DateTime? paidDate;
  final String? notes;
  final DateTime createdAt;
  const StudentFeeTableData(
      {required this.id,
      required this.title,
      required this.feeType,
      required this.totalAmountCents,
      required this.scholarshipDiscountCents,
      required this.dueDate,
      required this.isPaid,
      this.paidDate,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['fee_type'] = Variable<String>(feeType);
    map['total_amount_cents'] = Variable<int>(totalAmountCents);
    map['scholarship_discount_cents'] = Variable<int>(scholarshipDiscountCents);
    map['due_date'] = Variable<DateTime>(dueDate);
    map['is_paid'] = Variable<bool>(isPaid);
    if (!nullToAbsent || paidDate != null) {
      map['paid_date'] = Variable<DateTime>(paidDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentFeesCompanion toCompanion(bool nullToAbsent) {
    return StudentFeesCompanion(
      id: Value(id),
      title: Value(title),
      feeType: Value(feeType),
      totalAmountCents: Value(totalAmountCents),
      scholarshipDiscountCents: Value(scholarshipDiscountCents),
      dueDate: Value(dueDate),
      isPaid: Value(isPaid),
      paidDate: paidDate == null && nullToAbsent
          ? const Value.absent()
          : Value(paidDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory StudentFeeTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentFeeTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      feeType: serializer.fromJson<String>(json['feeType']),
      totalAmountCents: serializer.fromJson<int>(json['totalAmountCents']),
      scholarshipDiscountCents:
          serializer.fromJson<int>(json['scholarshipDiscountCents']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      isPaid: serializer.fromJson<bool>(json['isPaid']),
      paidDate: serializer.fromJson<DateTime?>(json['paidDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'feeType': serializer.toJson<String>(feeType),
      'totalAmountCents': serializer.toJson<int>(totalAmountCents),
      'scholarshipDiscountCents':
          serializer.toJson<int>(scholarshipDiscountCents),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'isPaid': serializer.toJson<bool>(isPaid),
      'paidDate': serializer.toJson<DateTime?>(paidDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudentFeeTableData copyWith(
          {String? id,
          String? title,
          String? feeType,
          int? totalAmountCents,
          int? scholarshipDiscountCents,
          DateTime? dueDate,
          bool? isPaid,
          Value<DateTime?> paidDate = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      StudentFeeTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        feeType: feeType ?? this.feeType,
        totalAmountCents: totalAmountCents ?? this.totalAmountCents,
        scholarshipDiscountCents:
            scholarshipDiscountCents ?? this.scholarshipDiscountCents,
        dueDate: dueDate ?? this.dueDate,
        isPaid: isPaid ?? this.isPaid,
        paidDate: paidDate.present ? paidDate.value : this.paidDate,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  StudentFeeTableData copyWithCompanion(StudentFeesCompanion data) {
    return StudentFeeTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      feeType: data.feeType.present ? data.feeType.value : this.feeType,
      totalAmountCents: data.totalAmountCents.present
          ? data.totalAmountCents.value
          : this.totalAmountCents,
      scholarshipDiscountCents: data.scholarshipDiscountCents.present
          ? data.scholarshipDiscountCents.value
          : this.scholarshipDiscountCents,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      isPaid: data.isPaid.present ? data.isPaid.value : this.isPaid,
      paidDate: data.paidDate.present ? data.paidDate.value : this.paidDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentFeeTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('feeType: $feeType, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('scholarshipDiscountCents: $scholarshipDiscountCents, ')
          ..write('dueDate: $dueDate, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidDate: $paidDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, feeType, totalAmountCents,
      scholarshipDiscountCents, dueDate, isPaid, paidDate, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentFeeTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.feeType == this.feeType &&
          other.totalAmountCents == this.totalAmountCents &&
          other.scholarshipDiscountCents == this.scholarshipDiscountCents &&
          other.dueDate == this.dueDate &&
          other.isPaid == this.isPaid &&
          other.paidDate == this.paidDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class StudentFeesCompanion extends UpdateCompanion<StudentFeeTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> feeType;
  final Value<int> totalAmountCents;
  final Value<int> scholarshipDiscountCents;
  final Value<DateTime> dueDate;
  final Value<bool> isPaid;
  final Value<DateTime?> paidDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StudentFeesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.feeType = const Value.absent(),
    this.totalAmountCents = const Value.absent(),
    this.scholarshipDiscountCents = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.paidDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentFeesCompanion.insert({
    required String id,
    required String title,
    required String feeType,
    required int totalAmountCents,
    this.scholarshipDiscountCents = const Value.absent(),
    required DateTime dueDate,
    this.isPaid = const Value.absent(),
    this.paidDate = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        feeType = Value(feeType),
        totalAmountCents = Value(totalAmountCents),
        dueDate = Value(dueDate),
        createdAt = Value(createdAt);
  static Insertable<StudentFeeTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? feeType,
    Expression<int>? totalAmountCents,
    Expression<int>? scholarshipDiscountCents,
    Expression<DateTime>? dueDate,
    Expression<bool>? isPaid,
    Expression<DateTime>? paidDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (feeType != null) 'fee_type': feeType,
      if (totalAmountCents != null) 'total_amount_cents': totalAmountCents,
      if (scholarshipDiscountCents != null)
        'scholarship_discount_cents': scholarshipDiscountCents,
      if (dueDate != null) 'due_date': dueDate,
      if (isPaid != null) 'is_paid': isPaid,
      if (paidDate != null) 'paid_date': paidDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentFeesCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? feeType,
      Value<int>? totalAmountCents,
      Value<int>? scholarshipDiscountCents,
      Value<DateTime>? dueDate,
      Value<bool>? isPaid,
      Value<DateTime?>? paidDate,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return StudentFeesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      feeType: feeType ?? this.feeType,
      totalAmountCents: totalAmountCents ?? this.totalAmountCents,
      scholarshipDiscountCents:
          scholarshipDiscountCents ?? this.scholarshipDiscountCents,
      dueDate: dueDate ?? this.dueDate,
      isPaid: isPaid ?? this.isPaid,
      paidDate: paidDate ?? this.paidDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (feeType.present) {
      map['fee_type'] = Variable<String>(feeType.value);
    }
    if (totalAmountCents.present) {
      map['total_amount_cents'] = Variable<int>(totalAmountCents.value);
    }
    if (scholarshipDiscountCents.present) {
      map['scholarship_discount_cents'] =
          Variable<int>(scholarshipDiscountCents.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (isPaid.present) {
      map['is_paid'] = Variable<bool>(isPaid.value);
    }
    if (paidDate.present) {
      map['paid_date'] = Variable<DateTime>(paidDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentFeesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('feeType: $feeType, ')
          ..write('totalAmountCents: $totalAmountCents, ')
          ..write('scholarshipDiscountCents: $scholarshipDiscountCents, ')
          ..write('dueDate: $dueDate, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidDate: $paidDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TuitionStudentsTable extends TuitionStudents
    with TableInfo<$TuitionStudentsTable, TuitionStudentTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TuitionStudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _studentNameMeta =
      const VerificationMeta('studentName');
  @override
  late final GeneratedColumn<String> studentName = GeneratedColumn<String>(
      'student_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _subjectMeta =
      const VerificationMeta('subject');
  @override
  late final GeneratedColumn<String> subject = GeneratedColumn<String>(
      'subject', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _monthlyFeeCentsMeta =
      const VerificationMeta('monthlyFeeCents');
  @override
  late final GeneratedColumn<int> monthlyFeeCents = GeneratedColumn<int>(
      'monthly_fee_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _classesTargetMeta =
      const VerificationMeta('classesTarget');
  @override
  late final GeneratedColumn<int> classesTarget = GeneratedColumn<int>(
      'classes_target', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(20));
  static const VerificationMeta _classesCompletedMeta =
      const VerificationMeta('classesCompleted');
  @override
  late final GeneratedColumn<int> classesCompleted = GeneratedColumn<int>(
      'classes_completed', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isCurrentMonthPaidMeta =
      const VerificationMeta('isCurrentMonthPaid');
  @override
  late final GeneratedColumn<bool> isCurrentMonthPaid = GeneratedColumn<bool>(
      'is_current_month_paid', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_current_month_paid" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lastPaidDateMeta =
      const VerificationMeta('lastPaidDate');
  @override
  late final GeneratedColumn<DateTime> lastPaidDate = GeneratedColumn<DateTime>(
      'last_paid_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        studentName,
        subject,
        monthlyFeeCents,
        classesTarget,
        classesCompleted,
        isCurrentMonthPaid,
        lastPaidDate,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tuition_students';
  @override
  VerificationContext validateIntegrity(
      Insertable<TuitionStudentTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('student_name')) {
      context.handle(
          _studentNameMeta,
          studentName.isAcceptableOrUnknown(
              data['student_name']!, _studentNameMeta));
    } else if (isInserting) {
      context.missing(_studentNameMeta);
    }
    if (data.containsKey('subject')) {
      context.handle(_subjectMeta,
          subject.isAcceptableOrUnknown(data['subject']!, _subjectMeta));
    } else if (isInserting) {
      context.missing(_subjectMeta);
    }
    if (data.containsKey('monthly_fee_cents')) {
      context.handle(
          _monthlyFeeCentsMeta,
          monthlyFeeCents.isAcceptableOrUnknown(
              data['monthly_fee_cents']!, _monthlyFeeCentsMeta));
    } else if (isInserting) {
      context.missing(_monthlyFeeCentsMeta);
    }
    if (data.containsKey('classes_target')) {
      context.handle(
          _classesTargetMeta,
          classesTarget.isAcceptableOrUnknown(
              data['classes_target']!, _classesTargetMeta));
    }
    if (data.containsKey('classes_completed')) {
      context.handle(
          _classesCompletedMeta,
          classesCompleted.isAcceptableOrUnknown(
              data['classes_completed']!, _classesCompletedMeta));
    }
    if (data.containsKey('is_current_month_paid')) {
      context.handle(
          _isCurrentMonthPaidMeta,
          isCurrentMonthPaid.isAcceptableOrUnknown(
              data['is_current_month_paid']!, _isCurrentMonthPaidMeta));
    }
    if (data.containsKey('last_paid_date')) {
      context.handle(
          _lastPaidDateMeta,
          lastPaidDate.isAcceptableOrUnknown(
              data['last_paid_date']!, _lastPaidDateMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TuitionStudentTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TuitionStudentTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      studentName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}student_name'])!,
      subject: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subject'])!,
      monthlyFeeCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}monthly_fee_cents'])!,
      classesTarget: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}classes_target'])!,
      classesCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}classes_completed'])!,
      isCurrentMonthPaid: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_current_month_paid'])!,
      lastPaidDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_paid_date']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $TuitionStudentsTable createAlias(String alias) {
    return $TuitionStudentsTable(attachedDatabase, alias);
  }
}

class TuitionStudentTableData extends DataClass
    implements Insertable<TuitionStudentTableData> {
  final String id;
  final String studentName;
  final String subject;
  final int monthlyFeeCents;
  final int classesTarget;
  final int classesCompleted;
  final bool isCurrentMonthPaid;
  final DateTime? lastPaidDate;
  final String? notes;
  final DateTime createdAt;
  const TuitionStudentTableData(
      {required this.id,
      required this.studentName,
      required this.subject,
      required this.monthlyFeeCents,
      required this.classesTarget,
      required this.classesCompleted,
      required this.isCurrentMonthPaid,
      this.lastPaidDate,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['student_name'] = Variable<String>(studentName);
    map['subject'] = Variable<String>(subject);
    map['monthly_fee_cents'] = Variable<int>(monthlyFeeCents);
    map['classes_target'] = Variable<int>(classesTarget);
    map['classes_completed'] = Variable<int>(classesCompleted);
    map['is_current_month_paid'] = Variable<bool>(isCurrentMonthPaid);
    if (!nullToAbsent || lastPaidDate != null) {
      map['last_paid_date'] = Variable<DateTime>(lastPaidDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TuitionStudentsCompanion toCompanion(bool nullToAbsent) {
    return TuitionStudentsCompanion(
      id: Value(id),
      studentName: Value(studentName),
      subject: Value(subject),
      monthlyFeeCents: Value(monthlyFeeCents),
      classesTarget: Value(classesTarget),
      classesCompleted: Value(classesCompleted),
      isCurrentMonthPaid: Value(isCurrentMonthPaid),
      lastPaidDate: lastPaidDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPaidDate),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory TuitionStudentTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TuitionStudentTableData(
      id: serializer.fromJson<String>(json['id']),
      studentName: serializer.fromJson<String>(json['studentName']),
      subject: serializer.fromJson<String>(json['subject']),
      monthlyFeeCents: serializer.fromJson<int>(json['monthlyFeeCents']),
      classesTarget: serializer.fromJson<int>(json['classesTarget']),
      classesCompleted: serializer.fromJson<int>(json['classesCompleted']),
      isCurrentMonthPaid: serializer.fromJson<bool>(json['isCurrentMonthPaid']),
      lastPaidDate: serializer.fromJson<DateTime?>(json['lastPaidDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'studentName': serializer.toJson<String>(studentName),
      'subject': serializer.toJson<String>(subject),
      'monthlyFeeCents': serializer.toJson<int>(monthlyFeeCents),
      'classesTarget': serializer.toJson<int>(classesTarget),
      'classesCompleted': serializer.toJson<int>(classesCompleted),
      'isCurrentMonthPaid': serializer.toJson<bool>(isCurrentMonthPaid),
      'lastPaidDate': serializer.toJson<DateTime?>(lastPaidDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TuitionStudentTableData copyWith(
          {String? id,
          String? studentName,
          String? subject,
          int? monthlyFeeCents,
          int? classesTarget,
          int? classesCompleted,
          bool? isCurrentMonthPaid,
          Value<DateTime?> lastPaidDate = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      TuitionStudentTableData(
        id: id ?? this.id,
        studentName: studentName ?? this.studentName,
        subject: subject ?? this.subject,
        monthlyFeeCents: monthlyFeeCents ?? this.monthlyFeeCents,
        classesTarget: classesTarget ?? this.classesTarget,
        classesCompleted: classesCompleted ?? this.classesCompleted,
        isCurrentMonthPaid: isCurrentMonthPaid ?? this.isCurrentMonthPaid,
        lastPaidDate:
            lastPaidDate.present ? lastPaidDate.value : this.lastPaidDate,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  TuitionStudentTableData copyWithCompanion(TuitionStudentsCompanion data) {
    return TuitionStudentTableData(
      id: data.id.present ? data.id.value : this.id,
      studentName:
          data.studentName.present ? data.studentName.value : this.studentName,
      subject: data.subject.present ? data.subject.value : this.subject,
      monthlyFeeCents: data.monthlyFeeCents.present
          ? data.monthlyFeeCents.value
          : this.monthlyFeeCents,
      classesTarget: data.classesTarget.present
          ? data.classesTarget.value
          : this.classesTarget,
      classesCompleted: data.classesCompleted.present
          ? data.classesCompleted.value
          : this.classesCompleted,
      isCurrentMonthPaid: data.isCurrentMonthPaid.present
          ? data.isCurrentMonthPaid.value
          : this.isCurrentMonthPaid,
      lastPaidDate: data.lastPaidDate.present
          ? data.lastPaidDate.value
          : this.lastPaidDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TuitionStudentTableData(')
          ..write('id: $id, ')
          ..write('studentName: $studentName, ')
          ..write('subject: $subject, ')
          ..write('monthlyFeeCents: $monthlyFeeCents, ')
          ..write('classesTarget: $classesTarget, ')
          ..write('classesCompleted: $classesCompleted, ')
          ..write('isCurrentMonthPaid: $isCurrentMonthPaid, ')
          ..write('lastPaidDate: $lastPaidDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      studentName,
      subject,
      monthlyFeeCents,
      classesTarget,
      classesCompleted,
      isCurrentMonthPaid,
      lastPaidDate,
      notes,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TuitionStudentTableData &&
          other.id == this.id &&
          other.studentName == this.studentName &&
          other.subject == this.subject &&
          other.monthlyFeeCents == this.monthlyFeeCents &&
          other.classesTarget == this.classesTarget &&
          other.classesCompleted == this.classesCompleted &&
          other.isCurrentMonthPaid == this.isCurrentMonthPaid &&
          other.lastPaidDate == this.lastPaidDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class TuitionStudentsCompanion
    extends UpdateCompanion<TuitionStudentTableData> {
  final Value<String> id;
  final Value<String> studentName;
  final Value<String> subject;
  final Value<int> monthlyFeeCents;
  final Value<int> classesTarget;
  final Value<int> classesCompleted;
  final Value<bool> isCurrentMonthPaid;
  final Value<DateTime?> lastPaidDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TuitionStudentsCompanion({
    this.id = const Value.absent(),
    this.studentName = const Value.absent(),
    this.subject = const Value.absent(),
    this.monthlyFeeCents = const Value.absent(),
    this.classesTarget = const Value.absent(),
    this.classesCompleted = const Value.absent(),
    this.isCurrentMonthPaid = const Value.absent(),
    this.lastPaidDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TuitionStudentsCompanion.insert({
    required String id,
    required String studentName,
    required String subject,
    required int monthlyFeeCents,
    this.classesTarget = const Value.absent(),
    this.classesCompleted = const Value.absent(),
    this.isCurrentMonthPaid = const Value.absent(),
    this.lastPaidDate = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        studentName = Value(studentName),
        subject = Value(subject),
        monthlyFeeCents = Value(monthlyFeeCents),
        createdAt = Value(createdAt);
  static Insertable<TuitionStudentTableData> custom({
    Expression<String>? id,
    Expression<String>? studentName,
    Expression<String>? subject,
    Expression<int>? monthlyFeeCents,
    Expression<int>? classesTarget,
    Expression<int>? classesCompleted,
    Expression<bool>? isCurrentMonthPaid,
    Expression<DateTime>? lastPaidDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentName != null) 'student_name': studentName,
      if (subject != null) 'subject': subject,
      if (monthlyFeeCents != null) 'monthly_fee_cents': monthlyFeeCents,
      if (classesTarget != null) 'classes_target': classesTarget,
      if (classesCompleted != null) 'classes_completed': classesCompleted,
      if (isCurrentMonthPaid != null)
        'is_current_month_paid': isCurrentMonthPaid,
      if (lastPaidDate != null) 'last_paid_date': lastPaidDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TuitionStudentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? studentName,
      Value<String>? subject,
      Value<int>? monthlyFeeCents,
      Value<int>? classesTarget,
      Value<int>? classesCompleted,
      Value<bool>? isCurrentMonthPaid,
      Value<DateTime?>? lastPaidDate,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return TuitionStudentsCompanion(
      id: id ?? this.id,
      studentName: studentName ?? this.studentName,
      subject: subject ?? this.subject,
      monthlyFeeCents: monthlyFeeCents ?? this.monthlyFeeCents,
      classesTarget: classesTarget ?? this.classesTarget,
      classesCompleted: classesCompleted ?? this.classesCompleted,
      isCurrentMonthPaid: isCurrentMonthPaid ?? this.isCurrentMonthPaid,
      lastPaidDate: lastPaidDate ?? this.lastPaidDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (studentName.present) {
      map['student_name'] = Variable<String>(studentName.value);
    }
    if (subject.present) {
      map['subject'] = Variable<String>(subject.value);
    }
    if (monthlyFeeCents.present) {
      map['monthly_fee_cents'] = Variable<int>(monthlyFeeCents.value);
    }
    if (classesTarget.present) {
      map['classes_target'] = Variable<int>(classesTarget.value);
    }
    if (classesCompleted.present) {
      map['classes_completed'] = Variable<int>(classesCompleted.value);
    }
    if (isCurrentMonthPaid.present) {
      map['is_current_month_paid'] = Variable<bool>(isCurrentMonthPaid.value);
    }
    if (lastPaidDate.present) {
      map['last_paid_date'] = Variable<DateTime>(lastPaidDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TuitionStudentsCompanion(')
          ..write('id: $id, ')
          ..write('studentName: $studentName, ')
          ..write('subject: $subject, ')
          ..write('monthlyFeeCents: $monthlyFeeCents, ')
          ..write('classesTarget: $classesTarget, ')
          ..write('classesCompleted: $classesCompleted, ')
          ..write('isCurrentMonthPaid: $isCurrentMonthPaid, ')
          ..write('lastPaidDate: $lastPaidDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BorrowedItemsTable extends BorrowedItems
    with TableInfo<$BorrowedItemsTable, BorrowedItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BorrowedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _itemNameMeta =
      const VerificationMeta('itemName');
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
      'item_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _personNameMeta =
      const VerificationMeta('personName');
  @override
  late final GeneratedColumn<String> personName = GeneratedColumn<String>(
      'person_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _directionMeta =
      const VerificationMeta('direction');
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
      'direction', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isReturnedMeta =
      const VerificationMeta('isReturned');
  @override
  late final GeneratedColumn<bool> isReturned = GeneratedColumn<bool>(
      'is_returned', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_returned" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        itemName,
        personName,
        direction,
        dueDate,
        isReturned,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'borrowed_items';
  @override
  VerificationContext validateIntegrity(
      Insertable<BorrowedItemTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(_itemNameMeta,
          itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta));
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('person_name')) {
      context.handle(
          _personNameMeta,
          personName.isAcceptableOrUnknown(
              data['person_name']!, _personNameMeta));
    } else if (isInserting) {
      context.missing(_personNameMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(_directionMeta,
          direction.isAcceptableOrUnknown(data['direction']!, _directionMeta));
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    if (data.containsKey('is_returned')) {
      context.handle(
          _isReturnedMeta,
          isReturned.isAcceptableOrUnknown(
              data['is_returned']!, _isReturnedMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BorrowedItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BorrowedItemTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      itemName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_name'])!,
      personName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}person_name'])!,
      direction: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date']),
      isReturned: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_returned'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $BorrowedItemsTable createAlias(String alias) {
    return $BorrowedItemsTable(attachedDatabase, alias);
  }
}

class BorrowedItemTableData extends DataClass
    implements Insertable<BorrowedItemTableData> {
  final String id;
  final String itemName;
  final String personName;
  final String direction;
  final DateTime? dueDate;
  final bool isReturned;
  final String? notes;
  final DateTime createdAt;
  const BorrowedItemTableData(
      {required this.id,
      required this.itemName,
      required this.personName,
      required this.direction,
      this.dueDate,
      required this.isReturned,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_name'] = Variable<String>(itemName);
    map['person_name'] = Variable<String>(personName);
    map['direction'] = Variable<String>(direction);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    map['is_returned'] = Variable<bool>(isReturned);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BorrowedItemsCompanion toCompanion(bool nullToAbsent) {
    return BorrowedItemsCompanion(
      id: Value(id),
      itemName: Value(itemName),
      personName: Value(personName),
      direction: Value(direction),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      isReturned: Value(isReturned),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory BorrowedItemTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BorrowedItemTableData(
      id: serializer.fromJson<String>(json['id']),
      itemName: serializer.fromJson<String>(json['itemName']),
      personName: serializer.fromJson<String>(json['personName']),
      direction: serializer.fromJson<String>(json['direction']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      isReturned: serializer.fromJson<bool>(json['isReturned']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemName': serializer.toJson<String>(itemName),
      'personName': serializer.toJson<String>(personName),
      'direction': serializer.toJson<String>(direction),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'isReturned': serializer.toJson<bool>(isReturned),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BorrowedItemTableData copyWith(
          {String? id,
          String? itemName,
          String? personName,
          String? direction,
          Value<DateTime?> dueDate = const Value.absent(),
          bool? isReturned,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      BorrowedItemTableData(
        id: id ?? this.id,
        itemName: itemName ?? this.itemName,
        personName: personName ?? this.personName,
        direction: direction ?? this.direction,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
        isReturned: isReturned ?? this.isReturned,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  BorrowedItemTableData copyWithCompanion(BorrowedItemsCompanion data) {
    return BorrowedItemTableData(
      id: data.id.present ? data.id.value : this.id,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      personName:
          data.personName.present ? data.personName.value : this.personName,
      direction: data.direction.present ? data.direction.value : this.direction,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      isReturned:
          data.isReturned.present ? data.isReturned.value : this.isReturned,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BorrowedItemTableData(')
          ..write('id: $id, ')
          ..write('itemName: $itemName, ')
          ..write('personName: $personName, ')
          ..write('direction: $direction, ')
          ..write('dueDate: $dueDate, ')
          ..write('isReturned: $isReturned, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemName, personName, direction, dueDate,
      isReturned, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BorrowedItemTableData &&
          other.id == this.id &&
          other.itemName == this.itemName &&
          other.personName == this.personName &&
          other.direction == this.direction &&
          other.dueDate == this.dueDate &&
          other.isReturned == this.isReturned &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class BorrowedItemsCompanion extends UpdateCompanion<BorrowedItemTableData> {
  final Value<String> id;
  final Value<String> itemName;
  final Value<String> personName;
  final Value<String> direction;
  final Value<DateTime?> dueDate;
  final Value<bool> isReturned;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BorrowedItemsCompanion({
    this.id = const Value.absent(),
    this.itemName = const Value.absent(),
    this.personName = const Value.absent(),
    this.direction = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isReturned = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BorrowedItemsCompanion.insert({
    required String id,
    required String itemName,
    required String personName,
    required String direction,
    this.dueDate = const Value.absent(),
    this.isReturned = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        itemName = Value(itemName),
        personName = Value(personName),
        direction = Value(direction),
        createdAt = Value(createdAt);
  static Insertable<BorrowedItemTableData> custom({
    Expression<String>? id,
    Expression<String>? itemName,
    Expression<String>? personName,
    Expression<String>? direction,
    Expression<DateTime>? dueDate,
    Expression<bool>? isReturned,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemName != null) 'item_name': itemName,
      if (personName != null) 'person_name': personName,
      if (direction != null) 'direction': direction,
      if (dueDate != null) 'due_date': dueDate,
      if (isReturned != null) 'is_returned': isReturned,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BorrowedItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? itemName,
      Value<String>? personName,
      Value<String>? direction,
      Value<DateTime?>? dueDate,
      Value<bool>? isReturned,
      Value<String?>? notes,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return BorrowedItemsCompanion(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      personName: personName ?? this.personName,
      direction: direction ?? this.direction,
      dueDate: dueDate ?? this.dueDate,
      isReturned: isReturned ?? this.isReturned,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (personName.present) {
      map['person_name'] = Variable<String>(personName.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (isReturned.present) {
      map['is_returned'] = Variable<bool>(isReturned.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BorrowedItemsCompanion(')
          ..write('id: $id, ')
          ..write('itemName: $itemName, ')
          ..write('personName: $personName, ')
          ..write('direction: $direction, ')
          ..write('dueDate: $dueDate, ')
          ..write('isReturned: $isReturned, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyHabitsTable extends StudyHabits
    with TableInfo<$StudyHabitsTable, StudyHabitTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyHabitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _streakMeta = const VerificationMeta('streak');
  @override
  late final GeneratedColumn<int> streak = GeneratedColumn<int>(
      'streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastCompletedDateMeta =
      const VerificationMeta('lastCompletedDate');
  @override
  late final GeneratedColumn<String> lastCompletedDate =
      GeneratedColumn<String>('last_completed_date', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _totalCompletionsMeta =
      const VerificationMeta('totalCompletions');
  @override
  late final GeneratedColumn<int> totalCompletions = GeneratedColumn<int>(
      'total_completions', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        category,
        streak,
        lastCompletedDate,
        totalCompletions,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_habits';
  @override
  VerificationContext validateIntegrity(
      Insertable<StudyHabitTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('streak')) {
      context.handle(_streakMeta,
          streak.isAcceptableOrUnknown(data['streak']!, _streakMeta));
    }
    if (data.containsKey('last_completed_date')) {
      context.handle(
          _lastCompletedDateMeta,
          lastCompletedDate.isAcceptableOrUnknown(
              data['last_completed_date']!, _lastCompletedDateMeta));
    }
    if (data.containsKey('total_completions')) {
      context.handle(
          _totalCompletionsMeta,
          totalCompletions.isAcceptableOrUnknown(
              data['total_completions']!, _totalCompletionsMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudyHabitTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyHabitTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      streak: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}streak'])!,
      lastCompletedDate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_completed_date']),
      totalCompletions: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_completions'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $StudyHabitsTable createAlias(String alias) {
    return $StudyHabitsTable(attachedDatabase, alias);
  }
}

class StudyHabitTableData extends DataClass
    implements Insertable<StudyHabitTableData> {
  final String id;
  final String title;
  final String category;
  final int streak;
  final String? lastCompletedDate;
  final int totalCompletions;
  final DateTime createdAt;
  const StudyHabitTableData(
      {required this.id,
      required this.title,
      required this.category,
      required this.streak,
      this.lastCompletedDate,
      required this.totalCompletions,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['streak'] = Variable<int>(streak);
    if (!nullToAbsent || lastCompletedDate != null) {
      map['last_completed_date'] = Variable<String>(lastCompletedDate);
    }
    map['total_completions'] = Variable<int>(totalCompletions);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudyHabitsCompanion toCompanion(bool nullToAbsent) {
    return StudyHabitsCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      streak: Value(streak),
      lastCompletedDate: lastCompletedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCompletedDate),
      totalCompletions: Value(totalCompletions),
      createdAt: Value(createdAt),
    );
  }

  factory StudyHabitTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyHabitTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      streak: serializer.fromJson<int>(json['streak']),
      lastCompletedDate:
          serializer.fromJson<String?>(json['lastCompletedDate']),
      totalCompletions: serializer.fromJson<int>(json['totalCompletions']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'streak': serializer.toJson<int>(streak),
      'lastCompletedDate': serializer.toJson<String?>(lastCompletedDate),
      'totalCompletions': serializer.toJson<int>(totalCompletions),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudyHabitTableData copyWith(
          {String? id,
          String? title,
          String? category,
          int? streak,
          Value<String?> lastCompletedDate = const Value.absent(),
          int? totalCompletions,
          DateTime? createdAt}) =>
      StudyHabitTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        category: category ?? this.category,
        streak: streak ?? this.streak,
        lastCompletedDate: lastCompletedDate.present
            ? lastCompletedDate.value
            : this.lastCompletedDate,
        totalCompletions: totalCompletions ?? this.totalCompletions,
        createdAt: createdAt ?? this.createdAt,
      );
  StudyHabitTableData copyWithCompanion(StudyHabitsCompanion data) {
    return StudyHabitTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      streak: data.streak.present ? data.streak.value : this.streak,
      lastCompletedDate: data.lastCompletedDate.present
          ? data.lastCompletedDate.value
          : this.lastCompletedDate,
      totalCompletions: data.totalCompletions.present
          ? data.totalCompletions.value
          : this.totalCompletions,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyHabitTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('streak: $streak, ')
          ..write('lastCompletedDate: $lastCompletedDate, ')
          ..write('totalCompletions: $totalCompletions, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, category, streak,
      lastCompletedDate, totalCompletions, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyHabitTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.streak == this.streak &&
          other.lastCompletedDate == this.lastCompletedDate &&
          other.totalCompletions == this.totalCompletions &&
          other.createdAt == this.createdAt);
}

class StudyHabitsCompanion extends UpdateCompanion<StudyHabitTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> category;
  final Value<int> streak;
  final Value<String?> lastCompletedDate;
  final Value<int> totalCompletions;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StudyHabitsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.streak = const Value.absent(),
    this.lastCompletedDate = const Value.absent(),
    this.totalCompletions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyHabitsCompanion.insert({
    required String id,
    required String title,
    required String category,
    this.streak = const Value.absent(),
    this.lastCompletedDate = const Value.absent(),
    this.totalCompletions = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        category = Value(category),
        createdAt = Value(createdAt);
  static Insertable<StudyHabitTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<int>? streak,
    Expression<String>? lastCompletedDate,
    Expression<int>? totalCompletions,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (streak != null) 'streak': streak,
      if (lastCompletedDate != null) 'last_completed_date': lastCompletedDate,
      if (totalCompletions != null) 'total_completions': totalCompletions,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyHabitsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? category,
      Value<int>? streak,
      Value<String?>? lastCompletedDate,
      Value<int>? totalCompletions,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return StudyHabitsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      streak: streak ?? this.streak,
      lastCompletedDate: lastCompletedDate ?? this.lastCompletedDate,
      totalCompletions: totalCompletions ?? this.totalCompletions,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (streak.present) {
      map['streak'] = Variable<int>(streak.value);
    }
    if (lastCompletedDate.present) {
      map['last_completed_date'] = Variable<String>(lastCompletedDate.value);
    }
    if (totalCompletions.present) {
      map['total_completions'] = Variable<int>(totalCompletions.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyHabitsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('streak: $streak, ')
          ..write('lastCompletedDate: $lastCompletedDate, ')
          ..write('totalCompletions: $totalCompletions, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RunSessionsTable extends RunSessions
    with TableInfo<$RunSessionsTable, RunSessionTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RunSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _activityTypeMeta =
      const VerificationMeta('activityType');
  @override
  late final GeneratedColumn<String> activityType = GeneratedColumn<String>(
      'activity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _distanceMetersMeta =
      const VerificationMeta('distanceMeters');
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
      'distance_meters', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _caloriesBurnedMeta =
      const VerificationMeta('caloriesBurned');
  @override
  late final GeneratedColumn<int> caloriesBurned = GeneratedColumn<int>(
      'calories_burned', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _avgPaceSecPerKmMeta =
      const VerificationMeta('avgPaceSecPerKm');
  @override
  late final GeneratedColumn<int> avgPaceSecPerKm = GeneratedColumn<int>(
      'avg_pace_sec_per_km', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _usedGpsMeta =
      const VerificationMeta('usedGps');
  @override
  late final GeneratedColumn<bool> usedGps = GeneratedColumn<bool>(
      'used_gps', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("used_gps" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        activityType,
        distanceMeters,
        durationSeconds,
        caloriesBurned,
        avgPaceSecPerKm,
        usedGps,
        notes,
        date,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'run_sessions';
  @override
  VerificationContext validateIntegrity(
      Insertable<RunSessionTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('activity_type')) {
      context.handle(
          _activityTypeMeta,
          activityType.isAcceptableOrUnknown(
              data['activity_type']!, _activityTypeMeta));
    } else if (isInserting) {
      context.missing(_activityTypeMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
          _distanceMetersMeta,
          distanceMeters.isAcceptableOrUnknown(
              data['distance_meters']!, _distanceMetersMeta));
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('calories_burned')) {
      context.handle(
          _caloriesBurnedMeta,
          caloriesBurned.isAcceptableOrUnknown(
              data['calories_burned']!, _caloriesBurnedMeta));
    }
    if (data.containsKey('avg_pace_sec_per_km')) {
      context.handle(
          _avgPaceSecPerKmMeta,
          avgPaceSecPerKm.isAcceptableOrUnknown(
              data['avg_pace_sec_per_km']!, _avgPaceSecPerKmMeta));
    }
    if (data.containsKey('used_gps')) {
      context.handle(_usedGpsMeta,
          usedGps.isAcceptableOrUnknown(data['used_gps']!, _usedGpsMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RunSessionTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RunSessionTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      activityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}activity_type'])!,
      distanceMeters: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}distance_meters'])!,
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds'])!,
      caloriesBurned: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}calories_burned'])!,
      avgPaceSecPerKm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}avg_pace_sec_per_km'])!,
      usedGps: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}used_gps'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RunSessionsTable createAlias(String alias) {
    return $RunSessionsTable(attachedDatabase, alias);
  }
}

class RunSessionTableData extends DataClass
    implements Insertable<RunSessionTableData> {
  final String id;
  final String activityType;
  final int distanceMeters;
  final int durationSeconds;
  final int caloriesBurned;
  final int avgPaceSecPerKm;
  final bool usedGps;
  final String? notes;
  final DateTime date;
  final DateTime createdAt;
  const RunSessionTableData(
      {required this.id,
      required this.activityType,
      required this.distanceMeters,
      required this.durationSeconds,
      required this.caloriesBurned,
      required this.avgPaceSecPerKm,
      required this.usedGps,
      this.notes,
      required this.date,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['activity_type'] = Variable<String>(activityType);
    map['distance_meters'] = Variable<int>(distanceMeters);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['calories_burned'] = Variable<int>(caloriesBurned);
    map['avg_pace_sec_per_km'] = Variable<int>(avgPaceSecPerKm);
    map['used_gps'] = Variable<bool>(usedGps);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['date'] = Variable<DateTime>(date);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RunSessionsCompanion toCompanion(bool nullToAbsent) {
    return RunSessionsCompanion(
      id: Value(id),
      activityType: Value(activityType),
      distanceMeters: Value(distanceMeters),
      durationSeconds: Value(durationSeconds),
      caloriesBurned: Value(caloriesBurned),
      avgPaceSecPerKm: Value(avgPaceSecPerKm),
      usedGps: Value(usedGps),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      date: Value(date),
      createdAt: Value(createdAt),
    );
  }

  factory RunSessionTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RunSessionTableData(
      id: serializer.fromJson<String>(json['id']),
      activityType: serializer.fromJson<String>(json['activityType']),
      distanceMeters: serializer.fromJson<int>(json['distanceMeters']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      caloriesBurned: serializer.fromJson<int>(json['caloriesBurned']),
      avgPaceSecPerKm: serializer.fromJson<int>(json['avgPaceSecPerKm']),
      usedGps: serializer.fromJson<bool>(json['usedGps']),
      notes: serializer.fromJson<String?>(json['notes']),
      date: serializer.fromJson<DateTime>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'activityType': serializer.toJson<String>(activityType),
      'distanceMeters': serializer.toJson<int>(distanceMeters),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'caloriesBurned': serializer.toJson<int>(caloriesBurned),
      'avgPaceSecPerKm': serializer.toJson<int>(avgPaceSecPerKm),
      'usedGps': serializer.toJson<bool>(usedGps),
      'notes': serializer.toJson<String?>(notes),
      'date': serializer.toJson<DateTime>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RunSessionTableData copyWith(
          {String? id,
          String? activityType,
          int? distanceMeters,
          int? durationSeconds,
          int? caloriesBurned,
          int? avgPaceSecPerKm,
          bool? usedGps,
          Value<String?> notes = const Value.absent(),
          DateTime? date,
          DateTime? createdAt}) =>
      RunSessionTableData(
        id: id ?? this.id,
        activityType: activityType ?? this.activityType,
        distanceMeters: distanceMeters ?? this.distanceMeters,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        caloriesBurned: caloriesBurned ?? this.caloriesBurned,
        avgPaceSecPerKm: avgPaceSecPerKm ?? this.avgPaceSecPerKm,
        usedGps: usedGps ?? this.usedGps,
        notes: notes.present ? notes.value : this.notes,
        date: date ?? this.date,
        createdAt: createdAt ?? this.createdAt,
      );
  RunSessionTableData copyWithCompanion(RunSessionsCompanion data) {
    return RunSessionTableData(
      id: data.id.present ? data.id.value : this.id,
      activityType: data.activityType.present
          ? data.activityType.value
          : this.activityType,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      caloriesBurned: data.caloriesBurned.present
          ? data.caloriesBurned.value
          : this.caloriesBurned,
      avgPaceSecPerKm: data.avgPaceSecPerKm.present
          ? data.avgPaceSecPerKm.value
          : this.avgPaceSecPerKm,
      usedGps: data.usedGps.present ? data.usedGps.value : this.usedGps,
      notes: data.notes.present ? data.notes.value : this.notes,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RunSessionTableData(')
          ..write('id: $id, ')
          ..write('activityType: $activityType, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('caloriesBurned: $caloriesBurned, ')
          ..write('avgPaceSecPerKm: $avgPaceSecPerKm, ')
          ..write('usedGps: $usedGps, ')
          ..write('notes: $notes, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      activityType,
      distanceMeters,
      durationSeconds,
      caloriesBurned,
      avgPaceSecPerKm,
      usedGps,
      notes,
      date,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RunSessionTableData &&
          other.id == this.id &&
          other.activityType == this.activityType &&
          other.distanceMeters == this.distanceMeters &&
          other.durationSeconds == this.durationSeconds &&
          other.caloriesBurned == this.caloriesBurned &&
          other.avgPaceSecPerKm == this.avgPaceSecPerKm &&
          other.usedGps == this.usedGps &&
          other.notes == this.notes &&
          other.date == this.date &&
          other.createdAt == this.createdAt);
}

class RunSessionsCompanion extends UpdateCompanion<RunSessionTableData> {
  final Value<String> id;
  final Value<String> activityType;
  final Value<int> distanceMeters;
  final Value<int> durationSeconds;
  final Value<int> caloriesBurned;
  final Value<int> avgPaceSecPerKm;
  final Value<bool> usedGps;
  final Value<String?> notes;
  final Value<DateTime> date;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RunSessionsCompanion({
    this.id = const Value.absent(),
    this.activityType = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.caloriesBurned = const Value.absent(),
    this.avgPaceSecPerKm = const Value.absent(),
    this.usedGps = const Value.absent(),
    this.notes = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RunSessionsCompanion.insert({
    required String id,
    required String activityType,
    required int distanceMeters,
    required int durationSeconds,
    this.caloriesBurned = const Value.absent(),
    this.avgPaceSecPerKm = const Value.absent(),
    this.usedGps = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime date,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        activityType = Value(activityType),
        distanceMeters = Value(distanceMeters),
        durationSeconds = Value(durationSeconds),
        date = Value(date),
        createdAt = Value(createdAt);
  static Insertable<RunSessionTableData> custom({
    Expression<String>? id,
    Expression<String>? activityType,
    Expression<int>? distanceMeters,
    Expression<int>? durationSeconds,
    Expression<int>? caloriesBurned,
    Expression<int>? avgPaceSecPerKm,
    Expression<bool>? usedGps,
    Expression<String>? notes,
    Expression<DateTime>? date,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activityType != null) 'activity_type': activityType,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (caloriesBurned != null) 'calories_burned': caloriesBurned,
      if (avgPaceSecPerKm != null) 'avg_pace_sec_per_km': avgPaceSecPerKm,
      if (usedGps != null) 'used_gps': usedGps,
      if (notes != null) 'notes': notes,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RunSessionsCompanion copyWith(
      {Value<String>? id,
      Value<String>? activityType,
      Value<int>? distanceMeters,
      Value<int>? durationSeconds,
      Value<int>? caloriesBurned,
      Value<int>? avgPaceSecPerKm,
      Value<bool>? usedGps,
      Value<String?>? notes,
      Value<DateTime>? date,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return RunSessionsCompanion(
      id: id ?? this.id,
      activityType: activityType ?? this.activityType,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      avgPaceSecPerKm: avgPaceSecPerKm ?? this.avgPaceSecPerKm,
      usedGps: usedGps ?? this.usedGps,
      notes: notes ?? this.notes,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (activityType.present) {
      map['activity_type'] = Variable<String>(activityType.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (caloriesBurned.present) {
      map['calories_burned'] = Variable<int>(caloriesBurned.value);
    }
    if (avgPaceSecPerKm.present) {
      map['avg_pace_sec_per_km'] = Variable<int>(avgPaceSecPerKm.value);
    }
    if (usedGps.present) {
      map['used_gps'] = Variable<bool>(usedGps.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RunSessionsCompanion(')
          ..write('id: $id, ')
          ..write('activityType: $activityType, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('caloriesBurned: $caloriesBurned, ')
          ..write('avgPaceSecPerKm: $avgPaceSecPerKm, ')
          ..write('usedGps: $usedGps, ')
          ..write('notes: $notes, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GymWorkoutsTable extends GymWorkouts
    with TableInfo<$GymWorkoutsTable, GymWorkoutTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GymWorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _splitNameMeta =
      const VerificationMeta('splitName');
  @override
  late final GeneratedColumn<String> splitName = GeneratedColumn<String>(
      'split_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exerciseNameMeta =
      const VerificationMeta('exerciseName');
  @override
  late final GeneratedColumn<String> exerciseName = GeneratedColumn<String>(
      'exercise_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _setsMeta = const VerificationMeta('sets');
  @override
  late final GeneratedColumn<int> sets = GeneratedColumn<int>(
      'sets', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(3));
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
      'reps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(10));
  static const VerificationMeta _weightKgMeta =
      const VerificationMeta('weightKg');
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
      'weight_kg', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(20.0));
  static const VerificationMeta _durationMinutesMeta =
      const VerificationMeta('durationMinutes');
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
      'duration_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(45));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        splitName,
        exerciseName,
        sets,
        reps,
        weightKg,
        durationMinutes,
        notes,
        date,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gym_workouts';
  @override
  VerificationContext validateIntegrity(
      Insertable<GymWorkoutTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('split_name')) {
      context.handle(_splitNameMeta,
          splitName.isAcceptableOrUnknown(data['split_name']!, _splitNameMeta));
    } else if (isInserting) {
      context.missing(_splitNameMeta);
    }
    if (data.containsKey('exercise_name')) {
      context.handle(
          _exerciseNameMeta,
          exerciseName.isAcceptableOrUnknown(
              data['exercise_name']!, _exerciseNameMeta));
    } else if (isInserting) {
      context.missing(_exerciseNameMeta);
    }
    if (data.containsKey('sets')) {
      context.handle(
          _setsMeta, sets.isAcceptableOrUnknown(data['sets']!, _setsMeta));
    }
    if (data.containsKey('reps')) {
      context.handle(
          _repsMeta, reps.isAcceptableOrUnknown(data['reps']!, _repsMeta));
    }
    if (data.containsKey('weight_kg')) {
      context.handle(_weightKgMeta,
          weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta));
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
          _durationMinutesMeta,
          durationMinutes.isAcceptableOrUnknown(
              data['duration_minutes']!, _durationMinutesMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GymWorkoutTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GymWorkoutTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      splitName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}split_name'])!,
      exerciseName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}exercise_name'])!,
      sets: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sets'])!,
      reps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps'])!,
      weightKg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight_kg'])!,
      durationMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_minutes'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $GymWorkoutsTable createAlias(String alias) {
    return $GymWorkoutsTable(attachedDatabase, alias);
  }
}

class GymWorkoutTableData extends DataClass
    implements Insertable<GymWorkoutTableData> {
  final String id;
  final String splitName;
  final String exerciseName;
  final int sets;
  final int reps;
  final double weightKg;
  final int durationMinutes;
  final String? notes;
  final DateTime date;
  final DateTime createdAt;
  const GymWorkoutTableData(
      {required this.id,
      required this.splitName,
      required this.exerciseName,
      required this.sets,
      required this.reps,
      required this.weightKg,
      required this.durationMinutes,
      this.notes,
      required this.date,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['split_name'] = Variable<String>(splitName);
    map['exercise_name'] = Variable<String>(exerciseName);
    map['sets'] = Variable<int>(sets);
    map['reps'] = Variable<int>(reps);
    map['weight_kg'] = Variable<double>(weightKg);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['date'] = Variable<DateTime>(date);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  GymWorkoutsCompanion toCompanion(bool nullToAbsent) {
    return GymWorkoutsCompanion(
      id: Value(id),
      splitName: Value(splitName),
      exerciseName: Value(exerciseName),
      sets: Value(sets),
      reps: Value(reps),
      weightKg: Value(weightKg),
      durationMinutes: Value(durationMinutes),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      date: Value(date),
      createdAt: Value(createdAt),
    );
  }

  factory GymWorkoutTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GymWorkoutTableData(
      id: serializer.fromJson<String>(json['id']),
      splitName: serializer.fromJson<String>(json['splitName']),
      exerciseName: serializer.fromJson<String>(json['exerciseName']),
      sets: serializer.fromJson<int>(json['sets']),
      reps: serializer.fromJson<int>(json['reps']),
      weightKg: serializer.fromJson<double>(json['weightKg']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      notes: serializer.fromJson<String?>(json['notes']),
      date: serializer.fromJson<DateTime>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'splitName': serializer.toJson<String>(splitName),
      'exerciseName': serializer.toJson<String>(exerciseName),
      'sets': serializer.toJson<int>(sets),
      'reps': serializer.toJson<int>(reps),
      'weightKg': serializer.toJson<double>(weightKg),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'notes': serializer.toJson<String?>(notes),
      'date': serializer.toJson<DateTime>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  GymWorkoutTableData copyWith(
          {String? id,
          String? splitName,
          String? exerciseName,
          int? sets,
          int? reps,
          double? weightKg,
          int? durationMinutes,
          Value<String?> notes = const Value.absent(),
          DateTime? date,
          DateTime? createdAt}) =>
      GymWorkoutTableData(
        id: id ?? this.id,
        splitName: splitName ?? this.splitName,
        exerciseName: exerciseName ?? this.exerciseName,
        sets: sets ?? this.sets,
        reps: reps ?? this.reps,
        weightKg: weightKg ?? this.weightKg,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        notes: notes.present ? notes.value : this.notes,
        date: date ?? this.date,
        createdAt: createdAt ?? this.createdAt,
      );
  GymWorkoutTableData copyWithCompanion(GymWorkoutsCompanion data) {
    return GymWorkoutTableData(
      id: data.id.present ? data.id.value : this.id,
      splitName: data.splitName.present ? data.splitName.value : this.splitName,
      exerciseName: data.exerciseName.present
          ? data.exerciseName.value
          : this.exerciseName,
      sets: data.sets.present ? data.sets.value : this.sets,
      reps: data.reps.present ? data.reps.value : this.reps,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      notes: data.notes.present ? data.notes.value : this.notes,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GymWorkoutTableData(')
          ..write('id: $id, ')
          ..write('splitName: $splitName, ')
          ..write('exerciseName: $exerciseName, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('notes: $notes, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, splitName, exerciseName, sets, reps,
      weightKg, durationMinutes, notes, date, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GymWorkoutTableData &&
          other.id == this.id &&
          other.splitName == this.splitName &&
          other.exerciseName == this.exerciseName &&
          other.sets == this.sets &&
          other.reps == this.reps &&
          other.weightKg == this.weightKg &&
          other.durationMinutes == this.durationMinutes &&
          other.notes == this.notes &&
          other.date == this.date &&
          other.createdAt == this.createdAt);
}

class GymWorkoutsCompanion extends UpdateCompanion<GymWorkoutTableData> {
  final Value<String> id;
  final Value<String> splitName;
  final Value<String> exerciseName;
  final Value<int> sets;
  final Value<int> reps;
  final Value<double> weightKg;
  final Value<int> durationMinutes;
  final Value<String?> notes;
  final Value<DateTime> date;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const GymWorkoutsCompanion({
    this.id = const Value.absent(),
    this.splitName = const Value.absent(),
    this.exerciseName = const Value.absent(),
    this.sets = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.notes = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GymWorkoutsCompanion.insert({
    required String id,
    required String splitName,
    required String exerciseName,
    this.sets = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime date,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        splitName = Value(splitName),
        exerciseName = Value(exerciseName),
        date = Value(date),
        createdAt = Value(createdAt);
  static Insertable<GymWorkoutTableData> custom({
    Expression<String>? id,
    Expression<String>? splitName,
    Expression<String>? exerciseName,
    Expression<int>? sets,
    Expression<int>? reps,
    Expression<double>? weightKg,
    Expression<int>? durationMinutes,
    Expression<String>? notes,
    Expression<DateTime>? date,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (splitName != null) 'split_name': splitName,
      if (exerciseName != null) 'exercise_name': exerciseName,
      if (sets != null) 'sets': sets,
      if (reps != null) 'reps': reps,
      if (weightKg != null) 'weight_kg': weightKg,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (notes != null) 'notes': notes,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GymWorkoutsCompanion copyWith(
      {Value<String>? id,
      Value<String>? splitName,
      Value<String>? exerciseName,
      Value<int>? sets,
      Value<int>? reps,
      Value<double>? weightKg,
      Value<int>? durationMinutes,
      Value<String?>? notes,
      Value<DateTime>? date,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return GymWorkoutsCompanion(
      id: id ?? this.id,
      splitName: splitName ?? this.splitName,
      exerciseName: exerciseName ?? this.exerciseName,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      notes: notes ?? this.notes,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (splitName.present) {
      map['split_name'] = Variable<String>(splitName.value);
    }
    if (exerciseName.present) {
      map['exercise_name'] = Variable<String>(exerciseName.value);
    }
    if (sets.present) {
      map['sets'] = Variable<int>(sets.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GymWorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('splitName: $splitName, ')
          ..write('exerciseName: $exerciseName, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('notes: $notes, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $IncomeEntriesTable incomeEntries = $IncomeEntriesTable(this);
  late final $ExpenseEntriesTable expenseEntries = $ExpenseEntriesTable(this);
  late final $PersonsTable persons = $PersonsTable(this);
  late final $BorrowedRecordsTable borrowedRecords =
      $BorrowedRecordsTable(this);
  late final $LentRecordsTable lentRecords = $LentRecordsTable(this);
  late final $RepaymentsTable repayments = $RepaymentsTable(this);
  late final $WishlistItemsTable wishlistItems = $WishlistItemsTable(this);
  late final $PurchasesTable purchases = $PurchasesTable(this);
  late final $BudgetsTable budgets = $BudgetsTable(this);
  late final $SavingsGoalsTable savingsGoals = $SavingsGoalsTable(this);
  late final $SavingsContributionsTable savingsContributions =
      $SavingsContributionsTable(this);
  late final $RecurringTransactionsTable recurringTransactions =
      $RecurringTransactionsTable(this);
  late final $StudentDocumentsTable studentDocuments =
      $StudentDocumentsTable(this);
  late final $StudentCoursesTable studentCourses = $StudentCoursesTable(this);
  late final $AcademicTasksTable academicTasks = $AcademicTasksTable(this);
  late final $MessMealLogsTable messMealLogs = $MessMealLogsTable(this);
  late final $BillSplitsTable billSplits = $BillSplitsTable(this);
  late final $BillSplitParticipantsTable billSplitParticipants =
      $BillSplitParticipantsTable(this);
  late final $KametiGroupsTable kametiGroups = $KametiGroupsTable(this);
  late final $StudentFeesTable studentFees = $StudentFeesTable(this);
  late final $TuitionStudentsTable tuitionStudents =
      $TuitionStudentsTable(this);
  late final $BorrowedItemsTable borrowedItems = $BorrowedItemsTable(this);
  late final $StudyHabitsTable studyHabits = $StudyHabitsTable(this);
  late final $RunSessionsTable runSessions = $RunSessionsTable(this);
  late final $GymWorkoutsTable gymWorkouts = $GymWorkoutsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        categories,
        incomeEntries,
        expenseEntries,
        persons,
        borrowedRecords,
        lentRecords,
        repayments,
        wishlistItems,
        purchases,
        budgets,
        savingsGoals,
        savingsContributions,
        recurringTransactions,
        studentDocuments,
        studentCourses,
        academicTasks,
        messMealLogs,
        billSplits,
        billSplitParticipants,
        kametiGroups,
        studentFees,
        tuitionStudents,
        borrowedItems,
        studyHabits,
        runSessions,
        gymWorkouts
      ];
}

typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String name,
  required String type,
  Value<bool> isDefault,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> type,
  Value<bool> isDefault,
});

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    CategoryTableData,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$CategoriesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$CategoriesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            name: name,
            type: type,
            isDefault: isDefault,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String type,
            Value<bool> isDefault = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            name: name,
            type: type,
            isDefault: isDefault,
          ),
        ));
}

class $$CategoriesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get type => $state.composableBuilder(
      column: $state.table.type,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isDefault => $state.composableBuilder(
      column: $state.table.isDefault,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter expenseEntriesRefs(
      ComposableFilter Function($$ExpenseEntriesTableFilterComposer f) f) {
    final $$ExpenseEntriesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.expenseEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder, parentComposers) =>
            $$ExpenseEntriesTableFilterComposer(ComposerState($state.db,
                $state.db.expenseEntries, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get type => $state.composableBuilder(
      column: $state.table.type,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isDefault => $state.composableBuilder(
      column: $state.table.isDefault,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$IncomeEntriesTableCreateCompanionBuilder = IncomeEntriesCompanion
    Function({
  required String id,
  required int amountCents,
  required String source,
  required DateTime date,
  Value<String?> note,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$IncomeEntriesTableUpdateCompanionBuilder = IncomeEntriesCompanion
    Function({
  Value<String> id,
  Value<int> amountCents,
  Value<String> source,
  Value<DateTime> date,
  Value<String?> note,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$IncomeEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IncomeEntriesTable,
    IncomeEntryTableData,
    $$IncomeEntriesTableFilterComposer,
    $$IncomeEntriesTableOrderingComposer,
    $$IncomeEntriesTableCreateCompanionBuilder,
    $$IncomeEntriesTableUpdateCompanionBuilder> {
  $$IncomeEntriesTableTableManager(_$AppDatabase db, $IncomeEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$IncomeEntriesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$IncomeEntriesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              IncomeEntriesCompanion(
            id: id,
            amountCents: amountCents,
            source: source,
            date: date,
            note: note,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int amountCents,
            required String source,
            required DateTime date,
            Value<String?> note = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              IncomeEntriesCompanion.insert(
            id: id,
            amountCents: amountCents,
            source: source,
            date: date,
            note: note,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
        ));
}

class $$IncomeEntriesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $IncomeEntriesTable> {
  $$IncomeEntriesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get source => $state.composableBuilder(
      column: $state.table.source,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$IncomeEntriesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $IncomeEntriesTable> {
  $$IncomeEntriesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get source => $state.composableBuilder(
      column: $state.table.source,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$ExpenseEntriesTableCreateCompanionBuilder = ExpenseEntriesCompanion
    Function({
  required String id,
  required int amountCents,
  required int categoryId,
  required DateTime date,
  Value<String?> note,
  Value<String?> paymentMethod,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$ExpenseEntriesTableUpdateCompanionBuilder = ExpenseEntriesCompanion
    Function({
  Value<String> id,
  Value<int> amountCents,
  Value<int> categoryId,
  Value<DateTime> date,
  Value<String?> note,
  Value<String?> paymentMethod,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$ExpenseEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExpenseEntriesTable,
    ExpenseEntryTableData,
    $$ExpenseEntriesTableFilterComposer,
    $$ExpenseEntriesTableOrderingComposer,
    $$ExpenseEntriesTableCreateCompanionBuilder,
    $$ExpenseEntriesTableUpdateCompanionBuilder> {
  $$ExpenseEntriesTableTableManager(
      _$AppDatabase db, $ExpenseEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ExpenseEntriesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ExpenseEntriesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<int> categoryId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> paymentMethod = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExpenseEntriesCompanion(
            id: id,
            amountCents: amountCents,
            categoryId: categoryId,
            date: date,
            note: note,
            paymentMethod: paymentMethod,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int amountCents,
            required int categoryId,
            required DateTime date,
            Value<String?> note = const Value.absent(),
            Value<String?> paymentMethod = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExpenseEntriesCompanion.insert(
            id: id,
            amountCents: amountCents,
            categoryId: categoryId,
            date: date,
            note: note,
            paymentMethod: paymentMethod,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
        ));
}

class $$ExpenseEntriesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get paymentMethod => $state.composableBuilder(
      column: $state.table.paymentMethod,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $state.db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$CategoriesTableFilterComposer(ComposerState($state.db,
                $state.db.categories, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$ExpenseEntriesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get paymentMethod => $state.composableBuilder(
      column: $state.table.paymentMethod,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $state.db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$CategoriesTableOrderingComposer(ComposerState($state.db,
                $state.db.categories, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$PersonsTableCreateCompanionBuilder = PersonsCompanion Function({
  Value<int> id,
  required String name,
  Value<String?> phoneNumber,
  Value<String?> note,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$PersonsTableUpdateCompanionBuilder = PersonsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String?> phoneNumber,
  Value<String?> note,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$PersonsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PersonsTable,
    PersonTableData,
    $$PersonsTableFilterComposer,
    $$PersonsTableOrderingComposer,
    $$PersonsTableCreateCompanionBuilder,
    $$PersonsTableUpdateCompanionBuilder> {
  $$PersonsTableTableManager(_$AppDatabase db, $PersonsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$PersonsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$PersonsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> phoneNumber = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              PersonsCompanion(
            id: id,
            name: name,
            phoneNumber: phoneNumber,
            note: note,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String?> phoneNumber = const Value.absent(),
            Value<String?> note = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              PersonsCompanion.insert(
            id: id,
            name: name,
            phoneNumber: phoneNumber,
            note: note,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        ));
}

class $$PersonsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get phoneNumber => $state.composableBuilder(
      column: $state.table.phoneNumber,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter borrowedRecordsRefs(
      ComposableFilter Function($$BorrowedRecordsTableFilterComposer f) f) {
    final $$BorrowedRecordsTableFilterComposer composer =
        $state.composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $state.db.borrowedRecords,
            getReferencedColumn: (t) => t.personId,
            builder: (joinBuilder, parentComposers) =>
                $$BorrowedRecordsTableFilterComposer(ComposerState($state.db,
                    $state.db.borrowedRecords, joinBuilder, parentComposers)));
    return f(composer);
  }

  ComposableFilter lentRecordsRefs(
      ComposableFilter Function($$LentRecordsTableFilterComposer f) f) {
    final $$LentRecordsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.lentRecords,
        getReferencedColumn: (t) => t.personId,
        builder: (joinBuilder, parentComposers) =>
            $$LentRecordsTableFilterComposer(ComposerState($state.db,
                $state.db.lentRecords, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$PersonsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get phoneNumber => $state.composableBuilder(
      column: $state.table.phoneNumber,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$BorrowedRecordsTableCreateCompanionBuilder = BorrowedRecordsCompanion
    Function({
  Value<int> id,
  required int personId,
  required int totalAmountCents,
  required DateTime date,
  Value<String?> note,
  required String status,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$BorrowedRecordsTableUpdateCompanionBuilder = BorrowedRecordsCompanion
    Function({
  Value<int> id,
  Value<int> personId,
  Value<int> totalAmountCents,
  Value<DateTime> date,
  Value<String?> note,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$BorrowedRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BorrowedRecordsTable,
    BorrowedRecordTableData,
    $$BorrowedRecordsTableFilterComposer,
    $$BorrowedRecordsTableOrderingComposer,
    $$BorrowedRecordsTableCreateCompanionBuilder,
    $$BorrowedRecordsTableUpdateCompanionBuilder> {
  $$BorrowedRecordsTableTableManager(
      _$AppDatabase db, $BorrowedRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$BorrowedRecordsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$BorrowedRecordsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> personId = const Value.absent(),
            Value<int> totalAmountCents = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              BorrowedRecordsCompanion(
            id: id,
            personId: personId,
            totalAmountCents: totalAmountCents,
            date: date,
            note: note,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int personId,
            required int totalAmountCents,
            required DateTime date,
            Value<String?> note = const Value.absent(),
            required String status,
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              BorrowedRecordsCompanion.insert(
            id: id,
            personId: personId,
            totalAmountCents: totalAmountCents,
            date: date,
            note: note,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        ));
}

class $$BorrowedRecordsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $BorrowedRecordsTable> {
  $$BorrowedRecordsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$PersonsTableFilterComposer get personId {
    final $$PersonsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.personId,
        referencedTable: $state.db.persons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$PersonsTableFilterComposer(
            ComposerState(
                $state.db, $state.db.persons, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$BorrowedRecordsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $BorrowedRecordsTable> {
  $$BorrowedRecordsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$PersonsTableOrderingComposer get personId {
    final $$PersonsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.personId,
        referencedTable: $state.db.persons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$PersonsTableOrderingComposer(ComposerState(
                $state.db, $state.db.persons, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$LentRecordsTableCreateCompanionBuilder = LentRecordsCompanion
    Function({
  Value<int> id,
  required int personId,
  required int totalAmountCents,
  required DateTime date,
  Value<String?> note,
  required String status,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$LentRecordsTableUpdateCompanionBuilder = LentRecordsCompanion
    Function({
  Value<int> id,
  Value<int> personId,
  Value<int> totalAmountCents,
  Value<DateTime> date,
  Value<String?> note,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$LentRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LentRecordsTable,
    LentRecordTableData,
    $$LentRecordsTableFilterComposer,
    $$LentRecordsTableOrderingComposer,
    $$LentRecordsTableCreateCompanionBuilder,
    $$LentRecordsTableUpdateCompanionBuilder> {
  $$LentRecordsTableTableManager(_$AppDatabase db, $LentRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$LentRecordsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$LentRecordsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> personId = const Value.absent(),
            Value<int> totalAmountCents = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              LentRecordsCompanion(
            id: id,
            personId: personId,
            totalAmountCents: totalAmountCents,
            date: date,
            note: note,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int personId,
            required int totalAmountCents,
            required DateTime date,
            Value<String?> note = const Value.absent(),
            required String status,
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              LentRecordsCompanion.insert(
            id: id,
            personId: personId,
            totalAmountCents: totalAmountCents,
            date: date,
            note: note,
            status: status,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        ));
}

class $$LentRecordsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $LentRecordsTable> {
  $$LentRecordsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$PersonsTableFilterComposer get personId {
    final $$PersonsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.personId,
        referencedTable: $state.db.persons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$PersonsTableFilterComposer(
            ComposerState(
                $state.db, $state.db.persons, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$LentRecordsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $LentRecordsTable> {
  $$LentRecordsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$PersonsTableOrderingComposer get personId {
    final $$PersonsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.personId,
        referencedTable: $state.db.persons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$PersonsTableOrderingComposer(ComposerState(
                $state.db, $state.db.persons, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$RepaymentsTableCreateCompanionBuilder = RepaymentsCompanion Function({
  Value<int> id,
  required String recordType,
  required int recordId,
  required int amountCents,
  Value<String> entryType,
  required DateTime date,
  Value<String?> note,
  required DateTime createdAt,
});
typedef $$RepaymentsTableUpdateCompanionBuilder = RepaymentsCompanion Function({
  Value<int> id,
  Value<String> recordType,
  Value<int> recordId,
  Value<int> amountCents,
  Value<String> entryType,
  Value<DateTime> date,
  Value<String?> note,
  Value<DateTime> createdAt,
});

class $$RepaymentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RepaymentsTable,
    RepaymentTableData,
    $$RepaymentsTableFilterComposer,
    $$RepaymentsTableOrderingComposer,
    $$RepaymentsTableCreateCompanionBuilder,
    $$RepaymentsTableUpdateCompanionBuilder> {
  $$RepaymentsTableTableManager(_$AppDatabase db, $RepaymentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$RepaymentsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$RepaymentsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> recordType = const Value.absent(),
            Value<int> recordId = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<String> entryType = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RepaymentsCompanion(
            id: id,
            recordType: recordType,
            recordId: recordId,
            amountCents: amountCents,
            entryType: entryType,
            date: date,
            note: note,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String recordType,
            required int recordId,
            required int amountCents,
            Value<String> entryType = const Value.absent(),
            required DateTime date,
            Value<String?> note = const Value.absent(),
            required DateTime createdAt,
          }) =>
              RepaymentsCompanion.insert(
            id: id,
            recordType: recordType,
            recordId: recordId,
            amountCents: amountCents,
            entryType: entryType,
            date: date,
            note: note,
            createdAt: createdAt,
          ),
        ));
}

class $$RepaymentsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $RepaymentsTable> {
  $$RepaymentsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get recordType => $state.composableBuilder(
      column: $state.table.recordType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get recordId => $state.composableBuilder(
      column: $state.table.recordId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get entryType => $state.composableBuilder(
      column: $state.table.entryType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$RepaymentsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $RepaymentsTable> {
  $$RepaymentsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get recordType => $state.composableBuilder(
      column: $state.table.recordType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get recordId => $state.composableBuilder(
      column: $state.table.recordId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get entryType => $state.composableBuilder(
      column: $state.table.entryType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$WishlistItemsTableCreateCompanionBuilder = WishlistItemsCompanion
    Function({
  required String id,
  required String name,
  required int priceCents,
  required String category,
  required String priority,
  Value<String?> notes,
  Value<bool> isPurchased,
  required DateTime createdAt,
  Value<DateTime?> purchasedAt,
  Value<int> rowid,
});
typedef $$WishlistItemsTableUpdateCompanionBuilder = WishlistItemsCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<int> priceCents,
  Value<String> category,
  Value<String> priority,
  Value<String?> notes,
  Value<bool> isPurchased,
  Value<DateTime> createdAt,
  Value<DateTime?> purchasedAt,
  Value<int> rowid,
});

class $$WishlistItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WishlistItemsTable,
    WishlistItemTableData,
    $$WishlistItemsTableFilterComposer,
    $$WishlistItemsTableOrderingComposer,
    $$WishlistItemsTableCreateCompanionBuilder,
    $$WishlistItemsTableUpdateCompanionBuilder> {
  $$WishlistItemsTableTableManager(_$AppDatabase db, $WishlistItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$WishlistItemsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$WishlistItemsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> priceCents = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> priority = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isPurchased = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> purchasedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WishlistItemsCompanion(
            id: id,
            name: name,
            priceCents: priceCents,
            category: category,
            priority: priority,
            notes: notes,
            isPurchased: isPurchased,
            createdAt: createdAt,
            purchasedAt: purchasedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int priceCents,
            required String category,
            required String priority,
            Value<String?> notes = const Value.absent(),
            Value<bool> isPurchased = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> purchasedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WishlistItemsCompanion.insert(
            id: id,
            name: name,
            priceCents: priceCents,
            category: category,
            priority: priority,
            notes: notes,
            isPurchased: isPurchased,
            createdAt: createdAt,
            purchasedAt: purchasedAt,
            rowid: rowid,
          ),
        ));
}

class $$WishlistItemsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get priceCents => $state.composableBuilder(
      column: $state.table.priceCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isPurchased => $state.composableBuilder(
      column: $state.table.isPurchased,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get purchasedAt => $state.composableBuilder(
      column: $state.table.purchasedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$WishlistItemsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get priceCents => $state.composableBuilder(
      column: $state.table.priceCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isPurchased => $state.composableBuilder(
      column: $state.table.isPurchased,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get purchasedAt => $state.composableBuilder(
      column: $state.table.purchasedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$PurchasesTableCreateCompanionBuilder = PurchasesCompanion Function({
  required String id,
  required String name,
  required int amountCents,
  required String category,
  required DateTime purchaseDate,
  Value<String?> linkedWishlistItemId,
  Value<String?> linkedExpenseId,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$PurchasesTableUpdateCompanionBuilder = PurchasesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> amountCents,
  Value<String> category,
  Value<DateTime> purchaseDate,
  Value<String?> linkedWishlistItemId,
  Value<String?> linkedExpenseId,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$PurchasesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PurchasesTable,
    PurchaseTableData,
    $$PurchasesTableFilterComposer,
    $$PurchasesTableOrderingComposer,
    $$PurchasesTableCreateCompanionBuilder,
    $$PurchasesTableUpdateCompanionBuilder> {
  $$PurchasesTableTableManager(_$AppDatabase db, $PurchasesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$PurchasesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$PurchasesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<DateTime> purchaseDate = const Value.absent(),
            Value<String?> linkedWishlistItemId = const Value.absent(),
            Value<String?> linkedExpenseId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PurchasesCompanion(
            id: id,
            name: name,
            amountCents: amountCents,
            category: category,
            purchaseDate: purchaseDate,
            linkedWishlistItemId: linkedWishlistItemId,
            linkedExpenseId: linkedExpenseId,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int amountCents,
            required String category,
            required DateTime purchaseDate,
            Value<String?> linkedWishlistItemId = const Value.absent(),
            Value<String?> linkedExpenseId = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PurchasesCompanion.insert(
            id: id,
            name: name,
            amountCents: amountCents,
            category: category,
            purchaseDate: purchaseDate,
            linkedWishlistItemId: linkedWishlistItemId,
            linkedExpenseId: linkedExpenseId,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$PurchasesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get purchaseDate => $state.composableBuilder(
      column: $state.table.purchaseDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get linkedWishlistItemId => $state.composableBuilder(
      column: $state.table.linkedWishlistItemId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get linkedExpenseId => $state.composableBuilder(
      column: $state.table.linkedExpenseId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$PurchasesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get purchaseDate => $state.composableBuilder(
      column: $state.table.purchaseDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get linkedWishlistItemId => $state.composableBuilder(
      column: $state.table.linkedWishlistItemId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get linkedExpenseId => $state.composableBuilder(
      column: $state.table.linkedExpenseId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$BudgetsTableCreateCompanionBuilder = BudgetsCompanion Function({
  required String id,
  required String category,
  required int monthlyLimitCents,
  required int month,
  required int year,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$BudgetsTableUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<String> id,
  Value<String> category,
  Value<int> monthlyLimitCents,
  Value<int> month,
  Value<int> year,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$BudgetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BudgetsTable,
    BudgetTableData,
    $$BudgetsTableFilterComposer,
    $$BudgetsTableOrderingComposer,
    $$BudgetsTableCreateCompanionBuilder,
    $$BudgetsTableUpdateCompanionBuilder> {
  $$BudgetsTableTableManager(_$AppDatabase db, $BudgetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$BudgetsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$BudgetsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<int> monthlyLimitCents = const Value.absent(),
            Value<int> month = const Value.absent(),
            Value<int> year = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BudgetsCompanion(
            id: id,
            category: category,
            monthlyLimitCents: monthlyLimitCents,
            month: month,
            year: year,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String category,
            required int monthlyLimitCents,
            required int month,
            required int year,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              BudgetsCompanion.insert(
            id: id,
            category: category,
            monthlyLimitCents: monthlyLimitCents,
            month: month,
            year: year,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$BudgetsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get monthlyLimitCents => $state.composableBuilder(
      column: $state.table.monthlyLimitCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get month => $state.composableBuilder(
      column: $state.table.month,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get year => $state.composableBuilder(
      column: $state.table.year,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$BudgetsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get monthlyLimitCents => $state.composableBuilder(
      column: $state.table.monthlyLimitCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get month => $state.composableBuilder(
      column: $state.table.month,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get year => $state.composableBuilder(
      column: $state.table.year,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$SavingsGoalsTableCreateCompanionBuilder = SavingsGoalsCompanion
    Function({
  required String id,
  required String name,
  required int targetAmountCents,
  Value<DateTime?> targetDate,
  required DateTime createdAt,
  Value<bool> isCompleted,
  Value<int> rowid,
});
typedef $$SavingsGoalsTableUpdateCompanionBuilder = SavingsGoalsCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<int> targetAmountCents,
  Value<DateTime?> targetDate,
  Value<DateTime> createdAt,
  Value<bool> isCompleted,
  Value<int> rowid,
});

class $$SavingsGoalsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SavingsGoalsTable,
    SavingsGoalTableData,
    $$SavingsGoalsTableFilterComposer,
    $$SavingsGoalsTableOrderingComposer,
    $$SavingsGoalsTableCreateCompanionBuilder,
    $$SavingsGoalsTableUpdateCompanionBuilder> {
  $$SavingsGoalsTableTableManager(_$AppDatabase db, $SavingsGoalsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SavingsGoalsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SavingsGoalsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> targetAmountCents = const Value.absent(),
            Value<DateTime?> targetDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavingsGoalsCompanion(
            id: id,
            name: name,
            targetAmountCents: targetAmountCents,
            targetDate: targetDate,
            createdAt: createdAt,
            isCompleted: isCompleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int targetAmountCents,
            Value<DateTime?> targetDate = const Value.absent(),
            required DateTime createdAt,
            Value<bool> isCompleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavingsGoalsCompanion.insert(
            id: id,
            name: name,
            targetAmountCents: targetAmountCents,
            targetDate: targetDate,
            createdAt: createdAt,
            isCompleted: isCompleted,
            rowid: rowid,
          ),
        ));
}

class $$SavingsGoalsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get targetAmountCents => $state.composableBuilder(
      column: $state.table.targetAmountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get targetDate => $state.composableBuilder(
      column: $state.table.targetDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isCompleted => $state.composableBuilder(
      column: $state.table.isCompleted,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$SavingsGoalsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get targetAmountCents => $state.composableBuilder(
      column: $state.table.targetAmountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get targetDate => $state.composableBuilder(
      column: $state.table.targetDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isCompleted => $state.composableBuilder(
      column: $state.table.isCompleted,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$SavingsContributionsTableCreateCompanionBuilder
    = SavingsContributionsCompanion Function({
  required String id,
  required String savingsGoalId,
  required int amountCents,
  required DateTime contributionDate,
  Value<String?> notes,
  Value<int> rowid,
});
typedef $$SavingsContributionsTableUpdateCompanionBuilder
    = SavingsContributionsCompanion Function({
  Value<String> id,
  Value<String> savingsGoalId,
  Value<int> amountCents,
  Value<DateTime> contributionDate,
  Value<String?> notes,
  Value<int> rowid,
});

class $$SavingsContributionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SavingsContributionsTable,
    SavingsContributionTableData,
    $$SavingsContributionsTableFilterComposer,
    $$SavingsContributionsTableOrderingComposer,
    $$SavingsContributionsTableCreateCompanionBuilder,
    $$SavingsContributionsTableUpdateCompanionBuilder> {
  $$SavingsContributionsTableTableManager(
      _$AppDatabase db, $SavingsContributionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$SavingsContributionsTableFilterComposer(
              ComposerState(db, table)),
          orderingComposer: $$SavingsContributionsTableOrderingComposer(
              ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> savingsGoalId = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<DateTime> contributionDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavingsContributionsCompanion(
            id: id,
            savingsGoalId: savingsGoalId,
            amountCents: amountCents,
            contributionDate: contributionDate,
            notes: notes,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String savingsGoalId,
            required int amountCents,
            required DateTime contributionDate,
            Value<String?> notes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavingsContributionsCompanion.insert(
            id: id,
            savingsGoalId: savingsGoalId,
            amountCents: amountCents,
            contributionDate: contributionDate,
            notes: notes,
            rowid: rowid,
          ),
        ));
}

class $$SavingsContributionsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SavingsContributionsTable> {
  $$SavingsContributionsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get savingsGoalId => $state.composableBuilder(
      column: $state.table.savingsGoalId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get contributionDate => $state.composableBuilder(
      column: $state.table.contributionDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$SavingsContributionsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SavingsContributionsTable> {
  $$SavingsContributionsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get savingsGoalId => $state.composableBuilder(
      column: $state.table.savingsGoalId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get contributionDate => $state.composableBuilder(
      column: $state.table.contributionDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$RecurringTransactionsTableCreateCompanionBuilder
    = RecurringTransactionsCompanion Function({
  required String id,
  required String type,
  required String name,
  required int amountCents,
  required String category,
  required String frequency,
  required DateTime startDate,
  required DateTime nextDueDate,
  Value<bool> isActive,
  Value<DateTime?> lastGeneratedDate,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$RecurringTransactionsTableUpdateCompanionBuilder
    = RecurringTransactionsCompanion Function({
  Value<String> id,
  Value<String> type,
  Value<String> name,
  Value<int> amountCents,
  Value<String> category,
  Value<String> frequency,
  Value<DateTime> startDate,
  Value<DateTime> nextDueDate,
  Value<bool> isActive,
  Value<DateTime?> lastGeneratedDate,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$RecurringTransactionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecurringTransactionsTable,
    RecurringTransactionTableData,
    $$RecurringTransactionsTableFilterComposer,
    $$RecurringTransactionsTableOrderingComposer,
    $$RecurringTransactionsTableCreateCompanionBuilder,
    $$RecurringTransactionsTableUpdateCompanionBuilder> {
  $$RecurringTransactionsTableTableManager(
      _$AppDatabase db, $RecurringTransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$RecurringTransactionsTableFilterComposer(
              ComposerState(db, table)),
          orderingComposer: $$RecurringTransactionsTableOrderingComposer(
              ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> amountCents = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> frequency = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime> nextDueDate = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime?> lastGeneratedDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecurringTransactionsCompanion(
            id: id,
            type: type,
            name: name,
            amountCents: amountCents,
            category: category,
            frequency: frequency,
            startDate: startDate,
            nextDueDate: nextDueDate,
            isActive: isActive,
            lastGeneratedDate: lastGeneratedDate,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String type,
            required String name,
            required int amountCents,
            required String category,
            required String frequency,
            required DateTime startDate,
            required DateTime nextDueDate,
            Value<bool> isActive = const Value.absent(),
            Value<DateTime?> lastGeneratedDate = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              RecurringTransactionsCompanion.insert(
            id: id,
            type: type,
            name: name,
            amountCents: amountCents,
            category: category,
            frequency: frequency,
            startDate: startDate,
            nextDueDate: nextDueDate,
            isActive: isActive,
            lastGeneratedDate: lastGeneratedDate,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$RecurringTransactionsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $RecurringTransactionsTable> {
  $$RecurringTransactionsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get type => $state.composableBuilder(
      column: $state.table.type,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get frequency => $state.composableBuilder(
      column: $state.table.frequency,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get startDate => $state.composableBuilder(
      column: $state.table.startDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get nextDueDate => $state.composableBuilder(
      column: $state.table.nextDueDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isActive => $state.composableBuilder(
      column: $state.table.isActive,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get lastGeneratedDate => $state.composableBuilder(
      column: $state.table.lastGeneratedDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$RecurringTransactionsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $RecurringTransactionsTable> {
  $$RecurringTransactionsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get type => $state.composableBuilder(
      column: $state.table.type,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get amountCents => $state.composableBuilder(
      column: $state.table.amountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get frequency => $state.composableBuilder(
      column: $state.table.frequency,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get startDate => $state.composableBuilder(
      column: $state.table.startDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get nextDueDate => $state.composableBuilder(
      column: $state.table.nextDueDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isActive => $state.composableBuilder(
      column: $state.table.isActive,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get lastGeneratedDate => $state.composableBuilder(
      column: $state.table.lastGeneratedDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$StudentDocumentsTableCreateCompanionBuilder
    = StudentDocumentsCompanion Function({
  required String id,
  required String title,
  required String docType,
  Value<String?> note,
  Value<String?> fileName,
  Value<String?> mimeType,
  Value<String?> fileBytesBase64,
  Value<String?> linkedTransactionId,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$StudentDocumentsTableUpdateCompanionBuilder
    = StudentDocumentsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> docType,
  Value<String?> note,
  Value<String?> fileName,
  Value<String?> mimeType,
  Value<String?> fileBytesBase64,
  Value<String?> linkedTransactionId,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$StudentDocumentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudentDocumentsTable,
    StudentDocumentTableData,
    $$StudentDocumentsTableFilterComposer,
    $$StudentDocumentsTableOrderingComposer,
    $$StudentDocumentsTableCreateCompanionBuilder,
    $$StudentDocumentsTableUpdateCompanionBuilder> {
  $$StudentDocumentsTableTableManager(
      _$AppDatabase db, $StudentDocumentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$StudentDocumentsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$StudentDocumentsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> docType = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> fileName = const Value.absent(),
            Value<String?> mimeType = const Value.absent(),
            Value<String?> fileBytesBase64 = const Value.absent(),
            Value<String?> linkedTransactionId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudentDocumentsCompanion(
            id: id,
            title: title,
            docType: docType,
            note: note,
            fileName: fileName,
            mimeType: mimeType,
            fileBytesBase64: fileBytesBase64,
            linkedTransactionId: linkedTransactionId,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String docType,
            Value<String?> note = const Value.absent(),
            Value<String?> fileName = const Value.absent(),
            Value<String?> mimeType = const Value.absent(),
            Value<String?> fileBytesBase64 = const Value.absent(),
            Value<String?> linkedTransactionId = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StudentDocumentsCompanion.insert(
            id: id,
            title: title,
            docType: docType,
            note: note,
            fileName: fileName,
            mimeType: mimeType,
            fileBytesBase64: fileBytesBase64,
            linkedTransactionId: linkedTransactionId,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$StudentDocumentsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $StudentDocumentsTable> {
  $$StudentDocumentsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get docType => $state.composableBuilder(
      column: $state.table.docType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get fileName => $state.composableBuilder(
      column: $state.table.fileName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get mimeType => $state.composableBuilder(
      column: $state.table.mimeType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get fileBytesBase64 => $state.composableBuilder(
      column: $state.table.fileBytesBase64,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get linkedTransactionId => $state.composableBuilder(
      column: $state.table.linkedTransactionId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$StudentDocumentsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $StudentDocumentsTable> {
  $$StudentDocumentsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get docType => $state.composableBuilder(
      column: $state.table.docType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get note => $state.composableBuilder(
      column: $state.table.note,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get fileName => $state.composableBuilder(
      column: $state.table.fileName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get mimeType => $state.composableBuilder(
      column: $state.table.mimeType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get fileBytesBase64 => $state.composableBuilder(
      column: $state.table.fileBytesBase64,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get linkedTransactionId => $state.composableBuilder(
      column: $state.table.linkedTransactionId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$StudentCoursesTableCreateCompanionBuilder = StudentCoursesCompanion
    Function({
  required String id,
  required String code,
  required String name,
  Value<String?> instructor,
  Value<String?> room,
  Value<double> creditHours,
  Value<double> targetAttendancePct,
  Value<int> attendedClasses,
  Value<int> totalClasses,
  Value<double?> gradePoints,
  Value<String> semester,
  Value<String> scheduleDays,
  Value<String> scheduleTime,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$StudentCoursesTableUpdateCompanionBuilder = StudentCoursesCompanion
    Function({
  Value<String> id,
  Value<String> code,
  Value<String> name,
  Value<String?> instructor,
  Value<String?> room,
  Value<double> creditHours,
  Value<double> targetAttendancePct,
  Value<int> attendedClasses,
  Value<int> totalClasses,
  Value<double?> gradePoints,
  Value<String> semester,
  Value<String> scheduleDays,
  Value<String> scheduleTime,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$StudentCoursesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudentCoursesTable,
    StudentCourseTableData,
    $$StudentCoursesTableFilterComposer,
    $$StudentCoursesTableOrderingComposer,
    $$StudentCoursesTableCreateCompanionBuilder,
    $$StudentCoursesTableUpdateCompanionBuilder> {
  $$StudentCoursesTableTableManager(
      _$AppDatabase db, $StudentCoursesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$StudentCoursesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$StudentCoursesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> code = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> instructor = const Value.absent(),
            Value<String?> room = const Value.absent(),
            Value<double> creditHours = const Value.absent(),
            Value<double> targetAttendancePct = const Value.absent(),
            Value<int> attendedClasses = const Value.absent(),
            Value<int> totalClasses = const Value.absent(),
            Value<double?> gradePoints = const Value.absent(),
            Value<String> semester = const Value.absent(),
            Value<String> scheduleDays = const Value.absent(),
            Value<String> scheduleTime = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudentCoursesCompanion(
            id: id,
            code: code,
            name: name,
            instructor: instructor,
            room: room,
            creditHours: creditHours,
            targetAttendancePct: targetAttendancePct,
            attendedClasses: attendedClasses,
            totalClasses: totalClasses,
            gradePoints: gradePoints,
            semester: semester,
            scheduleDays: scheduleDays,
            scheduleTime: scheduleTime,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String code,
            required String name,
            Value<String?> instructor = const Value.absent(),
            Value<String?> room = const Value.absent(),
            Value<double> creditHours = const Value.absent(),
            Value<double> targetAttendancePct = const Value.absent(),
            Value<int> attendedClasses = const Value.absent(),
            Value<int> totalClasses = const Value.absent(),
            Value<double?> gradePoints = const Value.absent(),
            Value<String> semester = const Value.absent(),
            Value<String> scheduleDays = const Value.absent(),
            Value<String> scheduleTime = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StudentCoursesCompanion.insert(
            id: id,
            code: code,
            name: name,
            instructor: instructor,
            room: room,
            creditHours: creditHours,
            targetAttendancePct: targetAttendancePct,
            attendedClasses: attendedClasses,
            totalClasses: totalClasses,
            gradePoints: gradePoints,
            semester: semester,
            scheduleDays: scheduleDays,
            scheduleTime: scheduleTime,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$StudentCoursesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $StudentCoursesTable> {
  $$StudentCoursesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get code => $state.composableBuilder(
      column: $state.table.code,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get instructor => $state.composableBuilder(
      column: $state.table.instructor,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get room => $state.composableBuilder(
      column: $state.table.room,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get creditHours => $state.composableBuilder(
      column: $state.table.creditHours,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get targetAttendancePct => $state.composableBuilder(
      column: $state.table.targetAttendancePct,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get attendedClasses => $state.composableBuilder(
      column: $state.table.attendedClasses,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalClasses => $state.composableBuilder(
      column: $state.table.totalClasses,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get gradePoints => $state.composableBuilder(
      column: $state.table.gradePoints,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get semester => $state.composableBuilder(
      column: $state.table.semester,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get scheduleDays => $state.composableBuilder(
      column: $state.table.scheduleDays,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get scheduleTime => $state.composableBuilder(
      column: $state.table.scheduleTime,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$StudentCoursesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $StudentCoursesTable> {
  $$StudentCoursesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get code => $state.composableBuilder(
      column: $state.table.code,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get instructor => $state.composableBuilder(
      column: $state.table.instructor,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get room => $state.composableBuilder(
      column: $state.table.room,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get creditHours => $state.composableBuilder(
      column: $state.table.creditHours,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get targetAttendancePct => $state.composableBuilder(
      column: $state.table.targetAttendancePct,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get attendedClasses => $state.composableBuilder(
      column: $state.table.attendedClasses,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalClasses => $state.composableBuilder(
      column: $state.table.totalClasses,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get gradePoints => $state.composableBuilder(
      column: $state.table.gradePoints,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get semester => $state.composableBuilder(
      column: $state.table.semester,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get scheduleDays => $state.composableBuilder(
      column: $state.table.scheduleDays,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get scheduleTime => $state.composableBuilder(
      column: $state.table.scheduleTime,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$AcademicTasksTableCreateCompanionBuilder = AcademicTasksCompanion
    Function({
  required String id,
  required String title,
  Value<String?> courseName,
  required String taskType,
  required DateTime dueDate,
  Value<String> priority,
  Value<bool> isCompleted,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$AcademicTasksTableUpdateCompanionBuilder = AcademicTasksCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String?> courseName,
  Value<String> taskType,
  Value<DateTime> dueDate,
  Value<String> priority,
  Value<bool> isCompleted,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$AcademicTasksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AcademicTasksTable,
    AcademicTaskTableData,
    $$AcademicTasksTableFilterComposer,
    $$AcademicTasksTableOrderingComposer,
    $$AcademicTasksTableCreateCompanionBuilder,
    $$AcademicTasksTableUpdateCompanionBuilder> {
  $$AcademicTasksTableTableManager(_$AppDatabase db, $AcademicTasksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$AcademicTasksTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$AcademicTasksTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> courseName = const Value.absent(),
            Value<String> taskType = const Value.absent(),
            Value<DateTime> dueDate = const Value.absent(),
            Value<String> priority = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AcademicTasksCompanion(
            id: id,
            title: title,
            courseName: courseName,
            taskType: taskType,
            dueDate: dueDate,
            priority: priority,
            isCompleted: isCompleted,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            Value<String?> courseName = const Value.absent(),
            required String taskType,
            required DateTime dueDate,
            Value<String> priority = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AcademicTasksCompanion.insert(
            id: id,
            title: title,
            courseName: courseName,
            taskType: taskType,
            dueDate: dueDate,
            priority: priority,
            isCompleted: isCompleted,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$AcademicTasksTableFilterComposer
    extends FilterComposer<_$AppDatabase, $AcademicTasksTable> {
  $$AcademicTasksTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get courseName => $state.composableBuilder(
      column: $state.table.courseName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get taskType => $state.composableBuilder(
      column: $state.table.taskType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isCompleted => $state.composableBuilder(
      column: $state.table.isCompleted,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$AcademicTasksTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $AcademicTasksTable> {
  $$AcademicTasksTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get courseName => $state.composableBuilder(
      column: $state.table.courseName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get taskType => $state.composableBuilder(
      column: $state.table.taskType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isCompleted => $state.composableBuilder(
      column: $state.table.isCompleted,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$MessMealLogsTableCreateCompanionBuilder = MessMealLogsCompanion
    Function({
  required String id,
  required DateTime mealDate,
  Value<bool> breakfast,
  Value<bool> lunch,
  Value<bool> dinner,
  Value<int> dailyRateCents,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$MessMealLogsTableUpdateCompanionBuilder = MessMealLogsCompanion
    Function({
  Value<String> id,
  Value<DateTime> mealDate,
  Value<bool> breakfast,
  Value<bool> lunch,
  Value<bool> dinner,
  Value<int> dailyRateCents,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$MessMealLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MessMealLogsTable,
    MessMealLogTableData,
    $$MessMealLogsTableFilterComposer,
    $$MessMealLogsTableOrderingComposer,
    $$MessMealLogsTableCreateCompanionBuilder,
    $$MessMealLogsTableUpdateCompanionBuilder> {
  $$MessMealLogsTableTableManager(_$AppDatabase db, $MessMealLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$MessMealLogsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$MessMealLogsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> mealDate = const Value.absent(),
            Value<bool> breakfast = const Value.absent(),
            Value<bool> lunch = const Value.absent(),
            Value<bool> dinner = const Value.absent(),
            Value<int> dailyRateCents = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MessMealLogsCompanion(
            id: id,
            mealDate: mealDate,
            breakfast: breakfast,
            lunch: lunch,
            dinner: dinner,
            dailyRateCents: dailyRateCents,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime mealDate,
            Value<bool> breakfast = const Value.absent(),
            Value<bool> lunch = const Value.absent(),
            Value<bool> dinner = const Value.absent(),
            Value<int> dailyRateCents = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              MessMealLogsCompanion.insert(
            id: id,
            mealDate: mealDate,
            breakfast: breakfast,
            lunch: lunch,
            dinner: dinner,
            dailyRateCents: dailyRateCents,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$MessMealLogsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $MessMealLogsTable> {
  $$MessMealLogsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get mealDate => $state.composableBuilder(
      column: $state.table.mealDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get breakfast => $state.composableBuilder(
      column: $state.table.breakfast,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get lunch => $state.composableBuilder(
      column: $state.table.lunch,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get dinner => $state.composableBuilder(
      column: $state.table.dinner,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get dailyRateCents => $state.composableBuilder(
      column: $state.table.dailyRateCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$MessMealLogsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $MessMealLogsTable> {
  $$MessMealLogsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get mealDate => $state.composableBuilder(
      column: $state.table.mealDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get breakfast => $state.composableBuilder(
      column: $state.table.breakfast,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get lunch => $state.composableBuilder(
      column: $state.table.lunch,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get dinner => $state.composableBuilder(
      column: $state.table.dinner,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get dailyRateCents => $state.composableBuilder(
      column: $state.table.dailyRateCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$BillSplitsTableCreateCompanionBuilder = BillSplitsCompanion Function({
  required String id,
  required String title,
  required String category,
  required int totalAmountCents,
  Value<String> splitMode,
  Value<bool> paidByMe,
  Value<String?> notes,
  required DateTime date,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$BillSplitsTableUpdateCompanionBuilder = BillSplitsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> category,
  Value<int> totalAmountCents,
  Value<String> splitMode,
  Value<bool> paidByMe,
  Value<String?> notes,
  Value<DateTime> date,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$BillSplitsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BillSplitsTable,
    BillSplitTableData,
    $$BillSplitsTableFilterComposer,
    $$BillSplitsTableOrderingComposer,
    $$BillSplitsTableCreateCompanionBuilder,
    $$BillSplitsTableUpdateCompanionBuilder> {
  $$BillSplitsTableTableManager(_$AppDatabase db, $BillSplitsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$BillSplitsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$BillSplitsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<int> totalAmountCents = const Value.absent(),
            Value<String> splitMode = const Value.absent(),
            Value<bool> paidByMe = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BillSplitsCompanion(
            id: id,
            title: title,
            category: category,
            totalAmountCents: totalAmountCents,
            splitMode: splitMode,
            paidByMe: paidByMe,
            notes: notes,
            date: date,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String category,
            required int totalAmountCents,
            Value<String> splitMode = const Value.absent(),
            Value<bool> paidByMe = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime date,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              BillSplitsCompanion.insert(
            id: id,
            title: title,
            category: category,
            totalAmountCents: totalAmountCents,
            splitMode: splitMode,
            paidByMe: paidByMe,
            notes: notes,
            date: date,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$BillSplitsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $BillSplitsTable> {
  $$BillSplitsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get splitMode => $state.composableBuilder(
      column: $state.table.splitMode,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get paidByMe => $state.composableBuilder(
      column: $state.table.paidByMe,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$BillSplitsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $BillSplitsTable> {
  $$BillSplitsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get splitMode => $state.composableBuilder(
      column: $state.table.splitMode,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get paidByMe => $state.composableBuilder(
      column: $state.table.paidByMe,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$BillSplitParticipantsTableCreateCompanionBuilder
    = BillSplitParticipantsCompanion Function({
  required String id,
  required String splitId,
  required String name,
  required int shareCents,
  Value<int> paidCents,
  Value<bool> isSettled,
  Value<int?> khataRecordId,
  Value<int> rowid,
});
typedef $$BillSplitParticipantsTableUpdateCompanionBuilder
    = BillSplitParticipantsCompanion Function({
  Value<String> id,
  Value<String> splitId,
  Value<String> name,
  Value<int> shareCents,
  Value<int> paidCents,
  Value<bool> isSettled,
  Value<int?> khataRecordId,
  Value<int> rowid,
});

class $$BillSplitParticipantsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BillSplitParticipantsTable,
    BillSplitParticipantTableData,
    $$BillSplitParticipantsTableFilterComposer,
    $$BillSplitParticipantsTableOrderingComposer,
    $$BillSplitParticipantsTableCreateCompanionBuilder,
    $$BillSplitParticipantsTableUpdateCompanionBuilder> {
  $$BillSplitParticipantsTableTableManager(
      _$AppDatabase db, $BillSplitParticipantsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer: $$BillSplitParticipantsTableFilterComposer(
              ComposerState(db, table)),
          orderingComposer: $$BillSplitParticipantsTableOrderingComposer(
              ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> splitId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> shareCents = const Value.absent(),
            Value<int> paidCents = const Value.absent(),
            Value<bool> isSettled = const Value.absent(),
            Value<int?> khataRecordId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BillSplitParticipantsCompanion(
            id: id,
            splitId: splitId,
            name: name,
            shareCents: shareCents,
            paidCents: paidCents,
            isSettled: isSettled,
            khataRecordId: khataRecordId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String splitId,
            required String name,
            required int shareCents,
            Value<int> paidCents = const Value.absent(),
            Value<bool> isSettled = const Value.absent(),
            Value<int?> khataRecordId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BillSplitParticipantsCompanion.insert(
            id: id,
            splitId: splitId,
            name: name,
            shareCents: shareCents,
            paidCents: paidCents,
            isSettled: isSettled,
            khataRecordId: khataRecordId,
            rowid: rowid,
          ),
        ));
}

class $$BillSplitParticipantsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $BillSplitParticipantsTable> {
  $$BillSplitParticipantsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get splitId => $state.composableBuilder(
      column: $state.table.splitId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get shareCents => $state.composableBuilder(
      column: $state.table.shareCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get paidCents => $state.composableBuilder(
      column: $state.table.paidCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isSettled => $state.composableBuilder(
      column: $state.table.isSettled,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get khataRecordId => $state.composableBuilder(
      column: $state.table.khataRecordId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$BillSplitParticipantsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $BillSplitParticipantsTable> {
  $$BillSplitParticipantsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get splitId => $state.composableBuilder(
      column: $state.table.splitId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get shareCents => $state.composableBuilder(
      column: $state.table.shareCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get paidCents => $state.composableBuilder(
      column: $state.table.paidCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isSettled => $state.composableBuilder(
      column: $state.table.isSettled,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get khataRecordId => $state.composableBuilder(
      column: $state.table.khataRecordId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$KametiGroupsTableCreateCompanionBuilder = KametiGroupsCompanion
    Function({
  required String id,
  required String name,
  required int monthlyContributionCents,
  required int totalMembers,
  Value<int> paidMonths,
  Value<int> myTurnMonth,
  Value<bool> hasReceivedPayout,
  required DateTime startDate,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$KametiGroupsTableUpdateCompanionBuilder = KametiGroupsCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<int> monthlyContributionCents,
  Value<int> totalMembers,
  Value<int> paidMonths,
  Value<int> myTurnMonth,
  Value<bool> hasReceivedPayout,
  Value<DateTime> startDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$KametiGroupsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KametiGroupsTable,
    KametiGroupTableData,
    $$KametiGroupsTableFilterComposer,
    $$KametiGroupsTableOrderingComposer,
    $$KametiGroupsTableCreateCompanionBuilder,
    $$KametiGroupsTableUpdateCompanionBuilder> {
  $$KametiGroupsTableTableManager(_$AppDatabase db, $KametiGroupsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$KametiGroupsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$KametiGroupsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> monthlyContributionCents = const Value.absent(),
            Value<int> totalMembers = const Value.absent(),
            Value<int> paidMonths = const Value.absent(),
            Value<int> myTurnMonth = const Value.absent(),
            Value<bool> hasReceivedPayout = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KametiGroupsCompanion(
            id: id,
            name: name,
            monthlyContributionCents: monthlyContributionCents,
            totalMembers: totalMembers,
            paidMonths: paidMonths,
            myTurnMonth: myTurnMonth,
            hasReceivedPayout: hasReceivedPayout,
            startDate: startDate,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int monthlyContributionCents,
            required int totalMembers,
            Value<int> paidMonths = const Value.absent(),
            Value<int> myTurnMonth = const Value.absent(),
            Value<bool> hasReceivedPayout = const Value.absent(),
            required DateTime startDate,
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              KametiGroupsCompanion.insert(
            id: id,
            name: name,
            monthlyContributionCents: monthlyContributionCents,
            totalMembers: totalMembers,
            paidMonths: paidMonths,
            myTurnMonth: myTurnMonth,
            hasReceivedPayout: hasReceivedPayout,
            startDate: startDate,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$KametiGroupsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $KametiGroupsTable> {
  $$KametiGroupsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get monthlyContributionCents => $state.composableBuilder(
      column: $state.table.monthlyContributionCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalMembers => $state.composableBuilder(
      column: $state.table.totalMembers,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get paidMonths => $state.composableBuilder(
      column: $state.table.paidMonths,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get myTurnMonth => $state.composableBuilder(
      column: $state.table.myTurnMonth,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get hasReceivedPayout => $state.composableBuilder(
      column: $state.table.hasReceivedPayout,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get startDate => $state.composableBuilder(
      column: $state.table.startDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$KametiGroupsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $KametiGroupsTable> {
  $$KametiGroupsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get monthlyContributionCents => $state.composableBuilder(
      column: $state.table.monthlyContributionCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalMembers => $state.composableBuilder(
      column: $state.table.totalMembers,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get paidMonths => $state.composableBuilder(
      column: $state.table.paidMonths,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get myTurnMonth => $state.composableBuilder(
      column: $state.table.myTurnMonth,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get hasReceivedPayout => $state.composableBuilder(
      column: $state.table.hasReceivedPayout,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get startDate => $state.composableBuilder(
      column: $state.table.startDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$StudentFeesTableCreateCompanionBuilder = StudentFeesCompanion
    Function({
  required String id,
  required String title,
  required String feeType,
  required int totalAmountCents,
  Value<int> scholarshipDiscountCents,
  required DateTime dueDate,
  Value<bool> isPaid,
  Value<DateTime?> paidDate,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$StudentFeesTableUpdateCompanionBuilder = StudentFeesCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> feeType,
  Value<int> totalAmountCents,
  Value<int> scholarshipDiscountCents,
  Value<DateTime> dueDate,
  Value<bool> isPaid,
  Value<DateTime?> paidDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$StudentFeesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudentFeesTable,
    StudentFeeTableData,
    $$StudentFeesTableFilterComposer,
    $$StudentFeesTableOrderingComposer,
    $$StudentFeesTableCreateCompanionBuilder,
    $$StudentFeesTableUpdateCompanionBuilder> {
  $$StudentFeesTableTableManager(_$AppDatabase db, $StudentFeesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$StudentFeesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$StudentFeesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> feeType = const Value.absent(),
            Value<int> totalAmountCents = const Value.absent(),
            Value<int> scholarshipDiscountCents = const Value.absent(),
            Value<DateTime> dueDate = const Value.absent(),
            Value<bool> isPaid = const Value.absent(),
            Value<DateTime?> paidDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudentFeesCompanion(
            id: id,
            title: title,
            feeType: feeType,
            totalAmountCents: totalAmountCents,
            scholarshipDiscountCents: scholarshipDiscountCents,
            dueDate: dueDate,
            isPaid: isPaid,
            paidDate: paidDate,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String feeType,
            required int totalAmountCents,
            Value<int> scholarshipDiscountCents = const Value.absent(),
            required DateTime dueDate,
            Value<bool> isPaid = const Value.absent(),
            Value<DateTime?> paidDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StudentFeesCompanion.insert(
            id: id,
            title: title,
            feeType: feeType,
            totalAmountCents: totalAmountCents,
            scholarshipDiscountCents: scholarshipDiscountCents,
            dueDate: dueDate,
            isPaid: isPaid,
            paidDate: paidDate,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$StudentFeesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $StudentFeesTable> {
  $$StudentFeesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get feeType => $state.composableBuilder(
      column: $state.table.feeType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get scholarshipDiscountCents => $state.composableBuilder(
      column: $state.table.scholarshipDiscountCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isPaid => $state.composableBuilder(
      column: $state.table.isPaid,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get paidDate => $state.composableBuilder(
      column: $state.table.paidDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$StudentFeesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $StudentFeesTable> {
  $$StudentFeesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get feeType => $state.composableBuilder(
      column: $state.table.feeType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalAmountCents => $state.composableBuilder(
      column: $state.table.totalAmountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get scholarshipDiscountCents => $state.composableBuilder(
      column: $state.table.scholarshipDiscountCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isPaid => $state.composableBuilder(
      column: $state.table.isPaid,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get paidDate => $state.composableBuilder(
      column: $state.table.paidDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$TuitionStudentsTableCreateCompanionBuilder = TuitionStudentsCompanion
    Function({
  required String id,
  required String studentName,
  required String subject,
  required int monthlyFeeCents,
  Value<int> classesTarget,
  Value<int> classesCompleted,
  Value<bool> isCurrentMonthPaid,
  Value<DateTime?> lastPaidDate,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$TuitionStudentsTableUpdateCompanionBuilder = TuitionStudentsCompanion
    Function({
  Value<String> id,
  Value<String> studentName,
  Value<String> subject,
  Value<int> monthlyFeeCents,
  Value<int> classesTarget,
  Value<int> classesCompleted,
  Value<bool> isCurrentMonthPaid,
  Value<DateTime?> lastPaidDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$TuitionStudentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TuitionStudentsTable,
    TuitionStudentTableData,
    $$TuitionStudentsTableFilterComposer,
    $$TuitionStudentsTableOrderingComposer,
    $$TuitionStudentsTableCreateCompanionBuilder,
    $$TuitionStudentsTableUpdateCompanionBuilder> {
  $$TuitionStudentsTableTableManager(
      _$AppDatabase db, $TuitionStudentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$TuitionStudentsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$TuitionStudentsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> studentName = const Value.absent(),
            Value<String> subject = const Value.absent(),
            Value<int> monthlyFeeCents = const Value.absent(),
            Value<int> classesTarget = const Value.absent(),
            Value<int> classesCompleted = const Value.absent(),
            Value<bool> isCurrentMonthPaid = const Value.absent(),
            Value<DateTime?> lastPaidDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TuitionStudentsCompanion(
            id: id,
            studentName: studentName,
            subject: subject,
            monthlyFeeCents: monthlyFeeCents,
            classesTarget: classesTarget,
            classesCompleted: classesCompleted,
            isCurrentMonthPaid: isCurrentMonthPaid,
            lastPaidDate: lastPaidDate,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String studentName,
            required String subject,
            required int monthlyFeeCents,
            Value<int> classesTarget = const Value.absent(),
            Value<int> classesCompleted = const Value.absent(),
            Value<bool> isCurrentMonthPaid = const Value.absent(),
            Value<DateTime?> lastPaidDate = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              TuitionStudentsCompanion.insert(
            id: id,
            studentName: studentName,
            subject: subject,
            monthlyFeeCents: monthlyFeeCents,
            classesTarget: classesTarget,
            classesCompleted: classesCompleted,
            isCurrentMonthPaid: isCurrentMonthPaid,
            lastPaidDate: lastPaidDate,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$TuitionStudentsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $TuitionStudentsTable> {
  $$TuitionStudentsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get studentName => $state.composableBuilder(
      column: $state.table.studentName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get subject => $state.composableBuilder(
      column: $state.table.subject,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get monthlyFeeCents => $state.composableBuilder(
      column: $state.table.monthlyFeeCents,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get classesTarget => $state.composableBuilder(
      column: $state.table.classesTarget,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get classesCompleted => $state.composableBuilder(
      column: $state.table.classesCompleted,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isCurrentMonthPaid => $state.composableBuilder(
      column: $state.table.isCurrentMonthPaid,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get lastPaidDate => $state.composableBuilder(
      column: $state.table.lastPaidDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$TuitionStudentsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $TuitionStudentsTable> {
  $$TuitionStudentsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get studentName => $state.composableBuilder(
      column: $state.table.studentName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get subject => $state.composableBuilder(
      column: $state.table.subject,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get monthlyFeeCents => $state.composableBuilder(
      column: $state.table.monthlyFeeCents,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get classesTarget => $state.composableBuilder(
      column: $state.table.classesTarget,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get classesCompleted => $state.composableBuilder(
      column: $state.table.classesCompleted,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isCurrentMonthPaid => $state.composableBuilder(
      column: $state.table.isCurrentMonthPaid,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get lastPaidDate => $state.composableBuilder(
      column: $state.table.lastPaidDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$BorrowedItemsTableCreateCompanionBuilder = BorrowedItemsCompanion
    Function({
  required String id,
  required String itemName,
  required String personName,
  required String direction,
  Value<DateTime?> dueDate,
  Value<bool> isReturned,
  Value<String?> notes,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$BorrowedItemsTableUpdateCompanionBuilder = BorrowedItemsCompanion
    Function({
  Value<String> id,
  Value<String> itemName,
  Value<String> personName,
  Value<String> direction,
  Value<DateTime?> dueDate,
  Value<bool> isReturned,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$BorrowedItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BorrowedItemsTable,
    BorrowedItemTableData,
    $$BorrowedItemsTableFilterComposer,
    $$BorrowedItemsTableOrderingComposer,
    $$BorrowedItemsTableCreateCompanionBuilder,
    $$BorrowedItemsTableUpdateCompanionBuilder> {
  $$BorrowedItemsTableTableManager(_$AppDatabase db, $BorrowedItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$BorrowedItemsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$BorrowedItemsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> itemName = const Value.absent(),
            Value<String> personName = const Value.absent(),
            Value<String> direction = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
            Value<bool> isReturned = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BorrowedItemsCompanion(
            id: id,
            itemName: itemName,
            personName: personName,
            direction: direction,
            dueDate: dueDate,
            isReturned: isReturned,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String itemName,
            required String personName,
            required String direction,
            Value<DateTime?> dueDate = const Value.absent(),
            Value<bool> isReturned = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              BorrowedItemsCompanion.insert(
            id: id,
            itemName: itemName,
            personName: personName,
            direction: direction,
            dueDate: dueDate,
            isReturned: isReturned,
            notes: notes,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$BorrowedItemsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $BorrowedItemsTable> {
  $$BorrowedItemsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get itemName => $state.composableBuilder(
      column: $state.table.itemName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get personName => $state.composableBuilder(
      column: $state.table.personName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get direction => $state.composableBuilder(
      column: $state.table.direction,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isReturned => $state.composableBuilder(
      column: $state.table.isReturned,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$BorrowedItemsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $BorrowedItemsTable> {
  $$BorrowedItemsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get itemName => $state.composableBuilder(
      column: $state.table.itemName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get personName => $state.composableBuilder(
      column: $state.table.personName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get direction => $state.composableBuilder(
      column: $state.table.direction,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isReturned => $state.composableBuilder(
      column: $state.table.isReturned,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$StudyHabitsTableCreateCompanionBuilder = StudyHabitsCompanion
    Function({
  required String id,
  required String title,
  required String category,
  Value<int> streak,
  Value<String?> lastCompletedDate,
  Value<int> totalCompletions,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$StudyHabitsTableUpdateCompanionBuilder = StudyHabitsCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> category,
  Value<int> streak,
  Value<String?> lastCompletedDate,
  Value<int> totalCompletions,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$StudyHabitsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudyHabitsTable,
    StudyHabitTableData,
    $$StudyHabitsTableFilterComposer,
    $$StudyHabitsTableOrderingComposer,
    $$StudyHabitsTableCreateCompanionBuilder,
    $$StudyHabitsTableUpdateCompanionBuilder> {
  $$StudyHabitsTableTableManager(_$AppDatabase db, $StudyHabitsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$StudyHabitsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$StudyHabitsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<int> streak = const Value.absent(),
            Value<String?> lastCompletedDate = const Value.absent(),
            Value<int> totalCompletions = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyHabitsCompanion(
            id: id,
            title: title,
            category: category,
            streak: streak,
            lastCompletedDate: lastCompletedDate,
            totalCompletions: totalCompletions,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String category,
            Value<int> streak = const Value.absent(),
            Value<String?> lastCompletedDate = const Value.absent(),
            Value<int> totalCompletions = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyHabitsCompanion.insert(
            id: id,
            title: title,
            category: category,
            streak: streak,
            lastCompletedDate: lastCompletedDate,
            totalCompletions: totalCompletions,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$StudyHabitsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $StudyHabitsTable> {
  $$StudyHabitsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get streak => $state.composableBuilder(
      column: $state.table.streak,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get lastCompletedDate => $state.composableBuilder(
      column: $state.table.lastCompletedDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalCompletions => $state.composableBuilder(
      column: $state.table.totalCompletions,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$StudyHabitsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $StudyHabitsTable> {
  $$StudyHabitsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get category => $state.composableBuilder(
      column: $state.table.category,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get streak => $state.composableBuilder(
      column: $state.table.streak,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get lastCompletedDate => $state.composableBuilder(
      column: $state.table.lastCompletedDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalCompletions => $state.composableBuilder(
      column: $state.table.totalCompletions,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$RunSessionsTableCreateCompanionBuilder = RunSessionsCompanion
    Function({
  required String id,
  required String activityType,
  required int distanceMeters,
  required int durationSeconds,
  Value<int> caloriesBurned,
  Value<int> avgPaceSecPerKm,
  Value<bool> usedGps,
  Value<String?> notes,
  required DateTime date,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$RunSessionsTableUpdateCompanionBuilder = RunSessionsCompanion
    Function({
  Value<String> id,
  Value<String> activityType,
  Value<int> distanceMeters,
  Value<int> durationSeconds,
  Value<int> caloriesBurned,
  Value<int> avgPaceSecPerKm,
  Value<bool> usedGps,
  Value<String?> notes,
  Value<DateTime> date,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$RunSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RunSessionsTable,
    RunSessionTableData,
    $$RunSessionsTableFilterComposer,
    $$RunSessionsTableOrderingComposer,
    $$RunSessionsTableCreateCompanionBuilder,
    $$RunSessionsTableUpdateCompanionBuilder> {
  $$RunSessionsTableTableManager(_$AppDatabase db, $RunSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$RunSessionsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$RunSessionsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> activityType = const Value.absent(),
            Value<int> distanceMeters = const Value.absent(),
            Value<int> durationSeconds = const Value.absent(),
            Value<int> caloriesBurned = const Value.absent(),
            Value<int> avgPaceSecPerKm = const Value.absent(),
            Value<bool> usedGps = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RunSessionsCompanion(
            id: id,
            activityType: activityType,
            distanceMeters: distanceMeters,
            durationSeconds: durationSeconds,
            caloriesBurned: caloriesBurned,
            avgPaceSecPerKm: avgPaceSecPerKm,
            usedGps: usedGps,
            notes: notes,
            date: date,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String activityType,
            required int distanceMeters,
            required int durationSeconds,
            Value<int> caloriesBurned = const Value.absent(),
            Value<int> avgPaceSecPerKm = const Value.absent(),
            Value<bool> usedGps = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime date,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              RunSessionsCompanion.insert(
            id: id,
            activityType: activityType,
            distanceMeters: distanceMeters,
            durationSeconds: durationSeconds,
            caloriesBurned: caloriesBurned,
            avgPaceSecPerKm: avgPaceSecPerKm,
            usedGps: usedGps,
            notes: notes,
            date: date,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$RunSessionsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $RunSessionsTable> {
  $$RunSessionsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get activityType => $state.composableBuilder(
      column: $state.table.activityType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get distanceMeters => $state.composableBuilder(
      column: $state.table.distanceMeters,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get caloriesBurned => $state.composableBuilder(
      column: $state.table.caloriesBurned,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get avgPaceSecPerKm => $state.composableBuilder(
      column: $state.table.avgPaceSecPerKm,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get usedGps => $state.composableBuilder(
      column: $state.table.usedGps,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$RunSessionsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $RunSessionsTable> {
  $$RunSessionsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get activityType => $state.composableBuilder(
      column: $state.table.activityType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get distanceMeters => $state.composableBuilder(
      column: $state.table.distanceMeters,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get caloriesBurned => $state.composableBuilder(
      column: $state.table.caloriesBurned,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get avgPaceSecPerKm => $state.composableBuilder(
      column: $state.table.avgPaceSecPerKm,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get usedGps => $state.composableBuilder(
      column: $state.table.usedGps,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$GymWorkoutsTableCreateCompanionBuilder = GymWorkoutsCompanion
    Function({
  required String id,
  required String splitName,
  required String exerciseName,
  Value<int> sets,
  Value<int> reps,
  Value<double> weightKg,
  Value<int> durationMinutes,
  Value<String?> notes,
  required DateTime date,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$GymWorkoutsTableUpdateCompanionBuilder = GymWorkoutsCompanion
    Function({
  Value<String> id,
  Value<String> splitName,
  Value<String> exerciseName,
  Value<int> sets,
  Value<int> reps,
  Value<double> weightKg,
  Value<int> durationMinutes,
  Value<String?> notes,
  Value<DateTime> date,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$GymWorkoutsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GymWorkoutsTable,
    GymWorkoutTableData,
    $$GymWorkoutsTableFilterComposer,
    $$GymWorkoutsTableOrderingComposer,
    $$GymWorkoutsTableCreateCompanionBuilder,
    $$GymWorkoutsTableUpdateCompanionBuilder> {
  $$GymWorkoutsTableTableManager(_$AppDatabase db, $GymWorkoutsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$GymWorkoutsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$GymWorkoutsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> splitName = const Value.absent(),
            Value<String> exerciseName = const Value.absent(),
            Value<int> sets = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<double> weightKg = const Value.absent(),
            Value<int> durationMinutes = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GymWorkoutsCompanion(
            id: id,
            splitName: splitName,
            exerciseName: exerciseName,
            sets: sets,
            reps: reps,
            weightKg: weightKg,
            durationMinutes: durationMinutes,
            notes: notes,
            date: date,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String splitName,
            required String exerciseName,
            Value<int> sets = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<double> weightKg = const Value.absent(),
            Value<int> durationMinutes = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required DateTime date,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              GymWorkoutsCompanion.insert(
            id: id,
            splitName: splitName,
            exerciseName: exerciseName,
            sets: sets,
            reps: reps,
            weightKg: weightKg,
            durationMinutes: durationMinutes,
            notes: notes,
            date: date,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$GymWorkoutsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $GymWorkoutsTable> {
  $$GymWorkoutsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get splitName => $state.composableBuilder(
      column: $state.table.splitName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get exerciseName => $state.composableBuilder(
      column: $state.table.exerciseName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get sets => $state.composableBuilder(
      column: $state.table.sets,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get reps => $state.composableBuilder(
      column: $state.table.reps,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get weightKg => $state.composableBuilder(
      column: $state.table.weightKg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get durationMinutes => $state.composableBuilder(
      column: $state.table.durationMinutes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$GymWorkoutsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $GymWorkoutsTable> {
  $$GymWorkoutsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get splitName => $state.composableBuilder(
      column: $state.table.splitName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get exerciseName => $state.composableBuilder(
      column: $state.table.exerciseName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get sets => $state.composableBuilder(
      column: $state.table.sets,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get reps => $state.composableBuilder(
      column: $state.table.reps,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get weightKg => $state.composableBuilder(
      column: $state.table.weightKg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get durationMinutes => $state.composableBuilder(
      column: $state.table.durationMinutes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get date => $state.composableBuilder(
      column: $state.table.date,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$IncomeEntriesTableTableManager get incomeEntries =>
      $$IncomeEntriesTableTableManager(_db, _db.incomeEntries);
  $$ExpenseEntriesTableTableManager get expenseEntries =>
      $$ExpenseEntriesTableTableManager(_db, _db.expenseEntries);
  $$PersonsTableTableManager get persons =>
      $$PersonsTableTableManager(_db, _db.persons);
  $$BorrowedRecordsTableTableManager get borrowedRecords =>
      $$BorrowedRecordsTableTableManager(_db, _db.borrowedRecords);
  $$LentRecordsTableTableManager get lentRecords =>
      $$LentRecordsTableTableManager(_db, _db.lentRecords);
  $$RepaymentsTableTableManager get repayments =>
      $$RepaymentsTableTableManager(_db, _db.repayments);
  $$WishlistItemsTableTableManager get wishlistItems =>
      $$WishlistItemsTableTableManager(_db, _db.wishlistItems);
  $$PurchasesTableTableManager get purchases =>
      $$PurchasesTableTableManager(_db, _db.purchases);
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db, _db.budgets);
  $$SavingsGoalsTableTableManager get savingsGoals =>
      $$SavingsGoalsTableTableManager(_db, _db.savingsGoals);
  $$SavingsContributionsTableTableManager get savingsContributions =>
      $$SavingsContributionsTableTableManager(_db, _db.savingsContributions);
  $$RecurringTransactionsTableTableManager get recurringTransactions =>
      $$RecurringTransactionsTableTableManager(_db, _db.recurringTransactions);
  $$StudentDocumentsTableTableManager get studentDocuments =>
      $$StudentDocumentsTableTableManager(_db, _db.studentDocuments);
  $$StudentCoursesTableTableManager get studentCourses =>
      $$StudentCoursesTableTableManager(_db, _db.studentCourses);
  $$AcademicTasksTableTableManager get academicTasks =>
      $$AcademicTasksTableTableManager(_db, _db.academicTasks);
  $$MessMealLogsTableTableManager get messMealLogs =>
      $$MessMealLogsTableTableManager(_db, _db.messMealLogs);
  $$BillSplitsTableTableManager get billSplits =>
      $$BillSplitsTableTableManager(_db, _db.billSplits);
  $$BillSplitParticipantsTableTableManager get billSplitParticipants =>
      $$BillSplitParticipantsTableTableManager(_db, _db.billSplitParticipants);
  $$KametiGroupsTableTableManager get kametiGroups =>
      $$KametiGroupsTableTableManager(_db, _db.kametiGroups);
  $$StudentFeesTableTableManager get studentFees =>
      $$StudentFeesTableTableManager(_db, _db.studentFees);
  $$TuitionStudentsTableTableManager get tuitionStudents =>
      $$TuitionStudentsTableTableManager(_db, _db.tuitionStudents);
  $$BorrowedItemsTableTableManager get borrowedItems =>
      $$BorrowedItemsTableTableManager(_db, _db.borrowedItems);
  $$StudyHabitsTableTableManager get studyHabits =>
      $$StudyHabitsTableTableManager(_db, _db.studyHabits);
  $$RunSessionsTableTableManager get runSessions =>
      $$RunSessionsTableTableManager(_db, _db.runSessions);
  $$GymWorkoutsTableTableManager get gymWorkouts =>
      $$GymWorkoutsTableTableManager(_db, _db.gymWorkouts);
}
