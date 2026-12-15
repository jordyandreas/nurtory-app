// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FeedLogsTable extends FeedLogs with TableInfo<$FeedLogsTable, FeedRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedDateMeta = const VerificationMeta(
    'loggedDate',
  );
  @override
  late final GeneratedColumn<String> loggedDate = GeneratedColumn<String>(
    'logged_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedTimeMeta = const VerificationMeta(
    'loggedTime',
  );
  @override
  late final GeneratedColumn<String> loggedTime = GeneratedColumn<String>(
    'logged_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinMeta = const VerificationMeta(
    'durationMin',
  );
  @override
  late final GeneratedColumn<int> durationMin = GeneratedColumn<int>(
    'duration_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMlMeta = const VerificationMeta(
    'amountMl',
  );
  @override
  late final GeneratedColumn<int> amountMl = GeneratedColumn<int>(
    'amount_ml',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($FeedLogsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    loggedDate,
    loggedTime,
    kind,
    side,
    durationMin,
    amountMl,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feed_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('logged_date')) {
      context.handle(
        _loggedDateMeta,
        loggedDate.isAcceptableOrUnknown(data['logged_date']!, _loggedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedDateMeta);
    }
    if (data.containsKey('logged_time')) {
      context.handle(
        _loggedTimeMeta,
        loggedTime.isAcceptableOrUnknown(data['logged_time']!, _loggedTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedTimeMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    }
    if (data.containsKey('duration_min')) {
      context.handle(
        _durationMinMeta,
        durationMin.isAcceptableOrUnknown(
          data['duration_min']!,
          _durationMinMeta,
        ),
      );
    }
    if (data.containsKey('amount_ml')) {
      context.handle(
        _amountMlMeta,
        amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, id};
  @override
  FeedRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      loggedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_date'],
      )!,
      loggedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_time'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      ),
      durationMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_min'],
      ),
      amountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_ml'],
      ),
      createdAt: $FeedLogsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $FeedLogsTable createAlias(String alias) {
    return $FeedLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const MicrosecondsConverter();
}

class FeedRow extends DataClass implements Insertable<FeedRow> {
  final String id;
  final String userId;

  /// `yyyy-MM-dd` and `HH:mm` on the phone's clock, never converted to UTC.
  final String loggedDate;
  final String loggedTime;
  final String kind;
  final String? side;
  final int? durationMin;
  final int? amountMl;

  /// Set by this phone until the server's own value arrives. Only used to
  /// order logs that share a minute.
  final DateTime createdAt;
  const FeedRow({
    required this.id,
    required this.userId,
    required this.loggedDate,
    required this.loggedTime,
    required this.kind,
    this.side,
    this.durationMin,
    this.amountMl,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['logged_date'] = Variable<String>(loggedDate);
    map['logged_time'] = Variable<String>(loggedTime);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || side != null) {
      map['side'] = Variable<String>(side);
    }
    if (!nullToAbsent || durationMin != null) {
      map['duration_min'] = Variable<int>(durationMin);
    }
    if (!nullToAbsent || amountMl != null) {
      map['amount_ml'] = Variable<int>(amountMl);
    }
    {
      map['created_at'] = Variable<int>(
        $FeedLogsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  FeedLogsCompanion toCompanion(bool nullToAbsent) {
    return FeedLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      loggedDate: Value(loggedDate),
      loggedTime: Value(loggedTime),
      kind: Value(kind),
      side: side == null && nullToAbsent ? const Value.absent() : Value(side),
      durationMin: durationMin == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMin),
      amountMl: amountMl == null && nullToAbsent
          ? const Value.absent()
          : Value(amountMl),
      createdAt: Value(createdAt),
    );
  }

  factory FeedRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedRow(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      loggedDate: serializer.fromJson<String>(json['loggedDate']),
      loggedTime: serializer.fromJson<String>(json['loggedTime']),
      kind: serializer.fromJson<String>(json['kind']),
      side: serializer.fromJson<String?>(json['side']),
      durationMin: serializer.fromJson<int?>(json['durationMin']),
      amountMl: serializer.fromJson<int?>(json['amountMl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'loggedDate': serializer.toJson<String>(loggedDate),
      'loggedTime': serializer.toJson<String>(loggedTime),
      'kind': serializer.toJson<String>(kind),
      'side': serializer.toJson<String?>(side),
      'durationMin': serializer.toJson<int?>(durationMin),
      'amountMl': serializer.toJson<int?>(amountMl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FeedRow copyWith({
    String? id,
    String? userId,
    String? loggedDate,
    String? loggedTime,
    String? kind,
    Value<String?> side = const Value.absent(),
    Value<int?> durationMin = const Value.absent(),
    Value<int?> amountMl = const Value.absent(),
    DateTime? createdAt,
  }) => FeedRow(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    loggedDate: loggedDate ?? this.loggedDate,
    loggedTime: loggedTime ?? this.loggedTime,
    kind: kind ?? this.kind,
    side: side.present ? side.value : this.side,
    durationMin: durationMin.present ? durationMin.value : this.durationMin,
    amountMl: amountMl.present ? amountMl.value : this.amountMl,
    createdAt: createdAt ?? this.createdAt,
  );
  FeedRow copyWithCompanion(FeedLogsCompanion data) {
    return FeedRow(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      loggedDate: data.loggedDate.present
          ? data.loggedDate.value
          : this.loggedDate,
      loggedTime: data.loggedTime.present
          ? data.loggedTime.value
          : this.loggedTime,
      kind: data.kind.present ? data.kind.value : this.kind,
      side: data.side.present ? data.side.value : this.side,
      durationMin: data.durationMin.present
          ? data.durationMin.value
          : this.durationMin,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedRow(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedDate: $loggedDate, ')
          ..write('loggedTime: $loggedTime, ')
          ..write('kind: $kind, ')
          ..write('side: $side, ')
          ..write('durationMin: $durationMin, ')
          ..write('amountMl: $amountMl, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    loggedDate,
    loggedTime,
    kind,
    side,
    durationMin,
    amountMl,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedRow &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.loggedDate == this.loggedDate &&
          other.loggedTime == this.loggedTime &&
          other.kind == this.kind &&
          other.side == this.side &&
          other.durationMin == this.durationMin &&
          other.amountMl == this.amountMl &&
          other.createdAt == this.createdAt);
}

class FeedLogsCompanion extends UpdateCompanion<FeedRow> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> loggedDate;
  final Value<String> loggedTime;
  final Value<String> kind;
  final Value<String?> side;
  final Value<int?> durationMin;
  final Value<int?> amountMl;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FeedLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.loggedDate = const Value.absent(),
    this.loggedTime = const Value.absent(),
    this.kind = const Value.absent(),
    this.side = const Value.absent(),
    this.durationMin = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FeedLogsCompanion.insert({
    required String id,
    required String userId,
    required String loggedDate,
    required String loggedTime,
    required String kind,
    this.side = const Value.absent(),
    this.durationMin = const Value.absent(),
    this.amountMl = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       loggedDate = Value(loggedDate),
       loggedTime = Value(loggedTime),
       kind = Value(kind),
       createdAt = Value(createdAt);
  static Insertable<FeedRow> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? loggedDate,
    Expression<String>? loggedTime,
    Expression<String>? kind,
    Expression<String>? side,
    Expression<int>? durationMin,
    Expression<int>? amountMl,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (loggedDate != null) 'logged_date': loggedDate,
      if (loggedTime != null) 'logged_time': loggedTime,
      if (kind != null) 'kind': kind,
      if (side != null) 'side': side,
      if (durationMin != null) 'duration_min': durationMin,
      if (amountMl != null) 'amount_ml': amountMl,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FeedLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? loggedDate,
    Value<String>? loggedTime,
    Value<String>? kind,
    Value<String?>? side,
    Value<int?>? durationMin,
    Value<int?>? amountMl,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FeedLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      loggedDate: loggedDate ?? this.loggedDate,
      loggedTime: loggedTime ?? this.loggedTime,
      kind: kind ?? this.kind,
      side: side ?? this.side,
      durationMin: durationMin ?? this.durationMin,
      amountMl: amountMl ?? this.amountMl,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (loggedDate.present) {
      map['logged_date'] = Variable<String>(loggedDate.value);
    }
    if (loggedTime.present) {
      map['logged_time'] = Variable<String>(loggedTime.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (durationMin.present) {
      map['duration_min'] = Variable<int>(durationMin.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<int>(amountMl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $FeedLogsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedDate: $loggedDate, ')
          ..write('loggedTime: $loggedTime, ')
          ..write('kind: $kind, ')
          ..write('side: $side, ')
          ..write('durationMin: $durationMin, ')
          ..write('amountMl: $amountMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PumpLogsTable extends PumpLogs with TableInfo<$PumpLogsTable, PumpRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PumpLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedDateMeta = const VerificationMeta(
    'loggedDate',
  );
  @override
  late final GeneratedColumn<String> loggedDate = GeneratedColumn<String>(
    'logged_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedTimeMeta = const VerificationMeta(
    'loggedTime',
  );
  @override
  late final GeneratedColumn<String> loggedTime = GeneratedColumn<String>(
    'logged_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMlMeta = const VerificationMeta(
    'amountMl',
  );
  @override
  late final GeneratedColumn<int> amountMl = GeneratedColumn<int>(
    'amount_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PumpLogsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    loggedDate,
    loggedTime,
    amountMl,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pump_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<PumpRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('logged_date')) {
      context.handle(
        _loggedDateMeta,
        loggedDate.isAcceptableOrUnknown(data['logged_date']!, _loggedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedDateMeta);
    }
    if (data.containsKey('logged_time')) {
      context.handle(
        _loggedTimeMeta,
        loggedTime.isAcceptableOrUnknown(data['logged_time']!, _loggedTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedTimeMeta);
    }
    if (data.containsKey('amount_ml')) {
      context.handle(
        _amountMlMeta,
        amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, id};
  @override
  PumpRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PumpRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      loggedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_date'],
      )!,
      loggedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_time'],
      )!,
      amountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_ml'],
      )!,
      createdAt: $PumpLogsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $PumpLogsTable createAlias(String alias) {
    return $PumpLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const MicrosecondsConverter();
}

class PumpRow extends DataClass implements Insertable<PumpRow> {
  final String id;
  final String userId;
  final String loggedDate;
  final String loggedTime;
  final int amountMl;
  final DateTime createdAt;
  const PumpRow({
    required this.id,
    required this.userId,
    required this.loggedDate,
    required this.loggedTime,
    required this.amountMl,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['logged_date'] = Variable<String>(loggedDate);
    map['logged_time'] = Variable<String>(loggedTime);
    map['amount_ml'] = Variable<int>(amountMl);
    {
      map['created_at'] = Variable<int>(
        $PumpLogsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  PumpLogsCompanion toCompanion(bool nullToAbsent) {
    return PumpLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      loggedDate: Value(loggedDate),
      loggedTime: Value(loggedTime),
      amountMl: Value(amountMl),
      createdAt: Value(createdAt),
    );
  }

  factory PumpRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PumpRow(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      loggedDate: serializer.fromJson<String>(json['loggedDate']),
      loggedTime: serializer.fromJson<String>(json['loggedTime']),
      amountMl: serializer.fromJson<int>(json['amountMl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'loggedDate': serializer.toJson<String>(loggedDate),
      'loggedTime': serializer.toJson<String>(loggedTime),
      'amountMl': serializer.toJson<int>(amountMl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PumpRow copyWith({
    String? id,
    String? userId,
    String? loggedDate,
    String? loggedTime,
    int? amountMl,
    DateTime? createdAt,
  }) => PumpRow(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    loggedDate: loggedDate ?? this.loggedDate,
    loggedTime: loggedTime ?? this.loggedTime,
    amountMl: amountMl ?? this.amountMl,
    createdAt: createdAt ?? this.createdAt,
  );
  PumpRow copyWithCompanion(PumpLogsCompanion data) {
    return PumpRow(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      loggedDate: data.loggedDate.present
          ? data.loggedDate.value
          : this.loggedDate,
      loggedTime: data.loggedTime.present
          ? data.loggedTime.value
          : this.loggedTime,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PumpRow(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedDate: $loggedDate, ')
          ..write('loggedTime: $loggedTime, ')
          ..write('amountMl: $amountMl, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, loggedDate, loggedTime, amountMl, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PumpRow &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.loggedDate == this.loggedDate &&
          other.loggedTime == this.loggedTime &&
          other.amountMl == this.amountMl &&
          other.createdAt == this.createdAt);
}

class PumpLogsCompanion extends UpdateCompanion<PumpRow> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> loggedDate;
  final Value<String> loggedTime;
  final Value<int> amountMl;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PumpLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.loggedDate = const Value.absent(),
    this.loggedTime = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PumpLogsCompanion.insert({
    required String id,
    required String userId,
    required String loggedDate,
    required String loggedTime,
    required int amountMl,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       loggedDate = Value(loggedDate),
       loggedTime = Value(loggedTime),
       amountMl = Value(amountMl),
       createdAt = Value(createdAt);
  static Insertable<PumpRow> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? loggedDate,
    Expression<String>? loggedTime,
    Expression<int>? amountMl,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (loggedDate != null) 'logged_date': loggedDate,
      if (loggedTime != null) 'logged_time': loggedTime,
      if (amountMl != null) 'amount_ml': amountMl,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PumpLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? loggedDate,
    Value<String>? loggedTime,
    Value<int>? amountMl,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PumpLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      loggedDate: loggedDate ?? this.loggedDate,
      loggedTime: loggedTime ?? this.loggedTime,
      amountMl: amountMl ?? this.amountMl,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (loggedDate.present) {
      map['logged_date'] = Variable<String>(loggedDate.value);
    }
    if (loggedTime.present) {
      map['logged_time'] = Variable<String>(loggedTime.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<int>(amountMl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $PumpLogsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PumpLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedDate: $loggedDate, ')
          ..write('loggedTime: $loggedTime, ')
          ..write('amountMl: $amountMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepLogsTable extends SleepLogs
    with TableInfo<$SleepLogsTable, SleepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedDateMeta = const VerificationMeta(
    'loggedDate',
  );
  @override
  late final GeneratedColumn<String> loggedDate = GeneratedColumn<String>(
    'logged_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedTimeMeta = const VerificationMeta(
    'loggedTime',
  );
  @override
  late final GeneratedColumn<String> loggedTime = GeneratedColumn<String>(
    'logged_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($SleepLogsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    loggedDate,
    loggedTime,
    kind,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('logged_date')) {
      context.handle(
        _loggedDateMeta,
        loggedDate.isAcceptableOrUnknown(data['logged_date']!, _loggedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedDateMeta);
    }
    if (data.containsKey('logged_time')) {
      context.handle(
        _loggedTimeMeta,
        loggedTime.isAcceptableOrUnknown(data['logged_time']!, _loggedTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedTimeMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, id};
  @override
  SleepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      loggedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_date'],
      )!,
      loggedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logged_time'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      createdAt: $SleepLogsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $SleepLogsTable createAlias(String alias) {
    return $SleepLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $convertercreatedAt =
      const MicrosecondsConverter();
}

class SleepRow extends DataClass implements Insertable<SleepRow> {
  final String id;
  final String userId;
  final String loggedDate;
  final String loggedTime;
  final String kind;
  final DateTime createdAt;
  const SleepRow({
    required this.id,
    required this.userId,
    required this.loggedDate,
    required this.loggedTime,
    required this.kind,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['logged_date'] = Variable<String>(loggedDate);
    map['logged_time'] = Variable<String>(loggedTime);
    map['kind'] = Variable<String>(kind);
    {
      map['created_at'] = Variable<int>(
        $SleepLogsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  SleepLogsCompanion toCompanion(bool nullToAbsent) {
    return SleepLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      loggedDate: Value(loggedDate),
      loggedTime: Value(loggedTime),
      kind: Value(kind),
      createdAt: Value(createdAt),
    );
  }

  factory SleepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepRow(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      loggedDate: serializer.fromJson<String>(json['loggedDate']),
      loggedTime: serializer.fromJson<String>(json['loggedTime']),
      kind: serializer.fromJson<String>(json['kind']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'loggedDate': serializer.toJson<String>(loggedDate),
      'loggedTime': serializer.toJson<String>(loggedTime),
      'kind': serializer.toJson<String>(kind),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SleepRow copyWith({
    String? id,
    String? userId,
    String? loggedDate,
    String? loggedTime,
    String? kind,
    DateTime? createdAt,
  }) => SleepRow(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    loggedDate: loggedDate ?? this.loggedDate,
    loggedTime: loggedTime ?? this.loggedTime,
    kind: kind ?? this.kind,
    createdAt: createdAt ?? this.createdAt,
  );
  SleepRow copyWithCompanion(SleepLogsCompanion data) {
    return SleepRow(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      loggedDate: data.loggedDate.present
          ? data.loggedDate.value
          : this.loggedDate,
      loggedTime: data.loggedTime.present
          ? data.loggedTime.value
          : this.loggedTime,
      kind: data.kind.present ? data.kind.value : this.kind,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepRow(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedDate: $loggedDate, ')
          ..write('loggedTime: $loggedTime, ')
          ..write('kind: $kind, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, loggedDate, loggedTime, kind, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepRow &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.loggedDate == this.loggedDate &&
          other.loggedTime == this.loggedTime &&
          other.kind == this.kind &&
          other.createdAt == this.createdAt);
}

class SleepLogsCompanion extends UpdateCompanion<SleepRow> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> loggedDate;
  final Value<String> loggedTime;
  final Value<String> kind;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SleepLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.loggedDate = const Value.absent(),
    this.loggedTime = const Value.absent(),
    this.kind = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepLogsCompanion.insert({
    required String id,
    required String userId,
    required String loggedDate,
    required String loggedTime,
    required String kind,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       loggedDate = Value(loggedDate),
       loggedTime = Value(loggedTime),
       kind = Value(kind),
       createdAt = Value(createdAt);
  static Insertable<SleepRow> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? loggedDate,
    Expression<String>? loggedTime,
    Expression<String>? kind,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (loggedDate != null) 'logged_date': loggedDate,
      if (loggedTime != null) 'logged_time': loggedTime,
      if (kind != null) 'kind': kind,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? loggedDate,
    Value<String>? loggedTime,
    Value<String>? kind,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return SleepLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      loggedDate: loggedDate ?? this.loggedDate,
      loggedTime: loggedTime ?? this.loggedTime,
      kind: kind ?? this.kind,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (loggedDate.present) {
      map['logged_date'] = Variable<String>(loggedDate.value);
    }
    if (loggedTime.present) {
      map['logged_time'] = Variable<String>(loggedTime.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $SleepLogsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('loggedDate: $loggedDate, ')
          ..write('loggedTime: $loggedTime, ')
          ..write('kind: $kind, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxTable extends Outbox with TableInfo<$OutboxTable, OutboxEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logTableMeta = const VerificationMeta(
    'logTable',
  );
  @override
  late final GeneratedColumn<String> logTable = GeneratedColumn<String>(
    'log_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<String> logId = GeneratedColumn<String>(
    'log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OutboxAction, String> action =
      GeneratedColumn<String>(
        'action',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<OutboxAction>($OutboxTable.$converteraction);
  static const VerificationMeta _rejectionMeta = const VerificationMeta(
    'rejection',
  );
  @override
  late final GeneratedColumn<String> rejection = GeneratedColumn<String>(
    'rejection',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sequence,
    userId,
    logTable,
    logId,
    action,
    rejection,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('log_table')) {
      context.handle(
        _logTableMeta,
        logTable.isAcceptableOrUnknown(data['log_table']!, _logTableMeta),
      );
    } else if (isInserting) {
      context.missing(_logTableMeta);
    }
    if (data.containsKey('log_id')) {
      context.handle(
        _logIdMeta,
        logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta),
      );
    } else if (isInserting) {
      context.missing(_logIdMeta);
    }
    if (data.containsKey('rejection')) {
      context.handle(
        _rejectionMeta,
        rejection.isAcceptableOrUnknown(data['rejection']!, _rejectionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sequence};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, logTable, logId},
  ];
  @override
  OutboxEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxEntry(
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      logTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_table'],
      )!,
      logId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_id'],
      )!,
      action: $OutboxTable.$converteraction.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}action'],
        )!,
      ),
      rejection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rejection'],
      ),
    );
  }

  @override
  $OutboxTable createAlias(String alias) {
    return $OutboxTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<OutboxAction, String, String> $converteraction =
      const EnumNameConverter<OutboxAction>(OutboxAction.values);
}

class OutboxEntry extends DataClass implements Insertable<OutboxEntry> {
  /// Never reused. A newer change to the same log gets a new number, so
  /// finishing an older upload can't remove it from the queue.
  final int sequence;
  final String userId;
  final String logTable;
  final String logId;
  final OutboxAction action;

  /// Why the server refused this change, or null while it waits to be sent.
  /// Changing the log again puts it back in the queue.
  final String? rejection;
  const OutboxEntry({
    required this.sequence,
    required this.userId,
    required this.logTable,
    required this.logId,
    required this.action,
    this.rejection,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sequence'] = Variable<int>(sequence);
    map['user_id'] = Variable<String>(userId);
    map['log_table'] = Variable<String>(logTable);
    map['log_id'] = Variable<String>(logId);
    {
      map['action'] = Variable<String>(
        $OutboxTable.$converteraction.toSql(action),
      );
    }
    if (!nullToAbsent || rejection != null) {
      map['rejection'] = Variable<String>(rejection);
    }
    return map;
  }

  OutboxCompanion toCompanion(bool nullToAbsent) {
    return OutboxCompanion(
      sequence: Value(sequence),
      userId: Value(userId),
      logTable: Value(logTable),
      logId: Value(logId),
      action: Value(action),
      rejection: rejection == null && nullToAbsent
          ? const Value.absent()
          : Value(rejection),
    );
  }

  factory OutboxEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxEntry(
      sequence: serializer.fromJson<int>(json['sequence']),
      userId: serializer.fromJson<String>(json['userId']),
      logTable: serializer.fromJson<String>(json['logTable']),
      logId: serializer.fromJson<String>(json['logId']),
      action: $OutboxTable.$converteraction.fromJson(
        serializer.fromJson<String>(json['action']),
      ),
      rejection: serializer.fromJson<String?>(json['rejection']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sequence': serializer.toJson<int>(sequence),
      'userId': serializer.toJson<String>(userId),
      'logTable': serializer.toJson<String>(logTable),
      'logId': serializer.toJson<String>(logId),
      'action': serializer.toJson<String>(
        $OutboxTable.$converteraction.toJson(action),
      ),
      'rejection': serializer.toJson<String?>(rejection),
    };
  }

  OutboxEntry copyWith({
    int? sequence,
    String? userId,
    String? logTable,
    String? logId,
    OutboxAction? action,
    Value<String?> rejection = const Value.absent(),
  }) => OutboxEntry(
    sequence: sequence ?? this.sequence,
    userId: userId ?? this.userId,
    logTable: logTable ?? this.logTable,
    logId: logId ?? this.logId,
    action: action ?? this.action,
    rejection: rejection.present ? rejection.value : this.rejection,
  );
  OutboxEntry copyWithCompanion(OutboxCompanion data) {
    return OutboxEntry(
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      userId: data.userId.present ? data.userId.value : this.userId,
      logTable: data.logTable.present ? data.logTable.value : this.logTable,
      logId: data.logId.present ? data.logId.value : this.logId,
      action: data.action.present ? data.action.value : this.action,
      rejection: data.rejection.present ? data.rejection.value : this.rejection,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxEntry(')
          ..write('sequence: $sequence, ')
          ..write('userId: $userId, ')
          ..write('logTable: $logTable, ')
          ..write('logId: $logId, ')
          ..write('action: $action, ')
          ..write('rejection: $rejection')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sequence, userId, logTable, logId, action, rejection);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxEntry &&
          other.sequence == this.sequence &&
          other.userId == this.userId &&
          other.logTable == this.logTable &&
          other.logId == this.logId &&
          other.action == this.action &&
          other.rejection == this.rejection);
}

class OutboxCompanion extends UpdateCompanion<OutboxEntry> {
  final Value<int> sequence;
  final Value<String> userId;
  final Value<String> logTable;
  final Value<String> logId;
  final Value<OutboxAction> action;
  final Value<String?> rejection;
  const OutboxCompanion({
    this.sequence = const Value.absent(),
    this.userId = const Value.absent(),
    this.logTable = const Value.absent(),
    this.logId = const Value.absent(),
    this.action = const Value.absent(),
    this.rejection = const Value.absent(),
  });
  OutboxCompanion.insert({
    this.sequence = const Value.absent(),
    required String userId,
    required String logTable,
    required String logId,
    required OutboxAction action,
    this.rejection = const Value.absent(),
  }) : userId = Value(userId),
       logTable = Value(logTable),
       logId = Value(logId),
       action = Value(action);
  static Insertable<OutboxEntry> custom({
    Expression<int>? sequence,
    Expression<String>? userId,
    Expression<String>? logTable,
    Expression<String>? logId,
    Expression<String>? action,
    Expression<String>? rejection,
  }) {
    return RawValuesInsertable({
      if (sequence != null) 'sequence': sequence,
      if (userId != null) 'user_id': userId,
      if (logTable != null) 'log_table': logTable,
      if (logId != null) 'log_id': logId,
      if (action != null) 'action': action,
      if (rejection != null) 'rejection': rejection,
    });
  }

  OutboxCompanion copyWith({
    Value<int>? sequence,
    Value<String>? userId,
    Value<String>? logTable,
    Value<String>? logId,
    Value<OutboxAction>? action,
    Value<String?>? rejection,
  }) {
    return OutboxCompanion(
      sequence: sequence ?? this.sequence,
      userId: userId ?? this.userId,
      logTable: logTable ?? this.logTable,
      logId: logId ?? this.logId,
      action: action ?? this.action,
      rejection: rejection ?? this.rejection,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (logTable.present) {
      map['log_table'] = Variable<String>(logTable.value);
    }
    if (logId.present) {
      map['log_id'] = Variable<String>(logId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(
        $OutboxTable.$converteraction.toSql(action.value),
      );
    }
    if (rejection.present) {
      map['rejection'] = Variable<String>(rejection.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxCompanion(')
          ..write('sequence: $sequence, ')
          ..write('userId: $userId, ')
          ..write('logTable: $logTable, ')
          ..write('logId: $logId, ')
          ..write('action: $action, ')
          ..write('rejection: $rejection')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FeedLogsTable feedLogs = $FeedLogsTable(this);
  late final $PumpLogsTable pumpLogs = $PumpLogsTable(this);
  late final $SleepLogsTable sleepLogs = $SleepLogsTable(this);
  late final $OutboxTable outbox = $OutboxTable(this);
  late final Index feedLogsUserDate = Index(
    'feed_logs_user_date',
    'CREATE INDEX feed_logs_user_date ON feed_logs (user_id, logged_date, logged_time)',
  );
  late final Index pumpLogsUserDate = Index(
    'pump_logs_user_date',
    'CREATE INDEX pump_logs_user_date ON pump_logs (user_id, logged_date, logged_time)',
  );
  late final Index sleepLogsUserDate = Index(
    'sleep_logs_user_date',
    'CREATE INDEX sleep_logs_user_date ON sleep_logs (user_id, logged_date, logged_time)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    feedLogs,
    pumpLogs,
    sleepLogs,
    outbox,
    feedLogsUserDate,
    pumpLogsUserDate,
    sleepLogsUserDate,
  ];
}

typedef $$FeedLogsTableCreateCompanionBuilder = FeedLogsCompanion Function({
  required String id,
  required String userId,
  required String loggedDate,
  required String loggedTime,
  required String kind,
  Value<String?> side,
  Value<int?> durationMin,
  Value<int?> amountMl,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$FeedLogsTableUpdateCompanionBuilder = FeedLogsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> loggedDate,
  Value<String> loggedTime,
  Value<String> kind,
  Value<String?> side,
  Value<int?> durationMin,
  Value<int?> amountMl,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$FeedLogsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedLogsTable> {
  $$FeedLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$FeedLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedLogsTable> {
  $$FeedLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeedLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedLogsTable> {
  $$FeedLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FeedLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedLogsTable,
          FeedRow,
          $$FeedLogsTableFilterComposer,
          $$FeedLogsTableOrderingComposer,
          $$FeedLogsTableAnnotationComposer,
          $$FeedLogsTableCreateCompanionBuilder,
          $$FeedLogsTableUpdateCompanionBuilder,
          (FeedRow, BaseReferences<_$AppDatabase, $FeedLogsTable, FeedRow>),
          FeedRow,
          PrefetchHooks Function()
        > {
  $$FeedLogsTableTableManager(_$AppDatabase db, $FeedLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> loggedDate = const Value.absent(),
                Value<String> loggedTime = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> side = const Value.absent(),
                Value<int?> durationMin = const Value.absent(),
                Value<int?> amountMl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FeedLogsCompanion(
                id: id,
                userId: userId,
                loggedDate: loggedDate,
                loggedTime: loggedTime,
                kind: kind,
                side: side,
                durationMin: durationMin,
                amountMl: amountMl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String loggedDate,
                required String loggedTime,
                required String kind,
                Value<String?> side = const Value.absent(),
                Value<int?> durationMin = const Value.absent(),
                Value<int?> amountMl = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => FeedLogsCompanion.insert(
                id: id,
                userId: userId,
                loggedDate: loggedDate,
                loggedTime: loggedTime,
                kind: kind,
                side: side,
                durationMin: durationMin,
                amountMl: amountMl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeedLogsTable, FeedRow>(table),
                  BaseReferences<_$AppDatabase, $FeedLogsTable, FeedRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FeedLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedLogsTable,
      FeedRow,
      $$FeedLogsTableFilterComposer,
      $$FeedLogsTableOrderingComposer,
      $$FeedLogsTableAnnotationComposer,
      $$FeedLogsTableCreateCompanionBuilder,
      $$FeedLogsTableUpdateCompanionBuilder,
      (FeedRow, BaseReferences<_$AppDatabase, $FeedLogsTable, FeedRow>),
      FeedRow,
      PrefetchHooks Function()
    >;
typedef $$PumpLogsTableCreateCompanionBuilder = PumpLogsCompanion Function({
  required String id,
  required String userId,
  required String loggedDate,
  required String loggedTime,
  required int amountMl,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$PumpLogsTableUpdateCompanionBuilder = PumpLogsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> loggedDate,
  Value<String> loggedTime,
  Value<int> amountMl,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$PumpLogsTableFilterComposer
    extends Composer<_$AppDatabase, $PumpLogsTable> {
  $$PumpLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$PumpLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $PumpLogsTable> {
  $$PumpLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PumpLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PumpLogsTable> {
  $$PumpLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PumpLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PumpLogsTable,
          PumpRow,
          $$PumpLogsTableFilterComposer,
          $$PumpLogsTableOrderingComposer,
          $$PumpLogsTableAnnotationComposer,
          $$PumpLogsTableCreateCompanionBuilder,
          $$PumpLogsTableUpdateCompanionBuilder,
          (PumpRow, BaseReferences<_$AppDatabase, $PumpLogsTable, PumpRow>),
          PumpRow,
          PrefetchHooks Function()
        > {
  $$PumpLogsTableTableManager(_$AppDatabase db, $PumpLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PumpLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PumpLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PumpLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> loggedDate = const Value.absent(),
                Value<String> loggedTime = const Value.absent(),
                Value<int> amountMl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PumpLogsCompanion(
                id: id,
                userId: userId,
                loggedDate: loggedDate,
                loggedTime: loggedTime,
                amountMl: amountMl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String loggedDate,
                required String loggedTime,
                required int amountMl,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PumpLogsCompanion.insert(
                id: id,
                userId: userId,
                loggedDate: loggedDate,
                loggedTime: loggedTime,
                amountMl: amountMl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PumpLogsTable, PumpRow>(table),
                  BaseReferences<_$AppDatabase, $PumpLogsTable, PumpRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PumpLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PumpLogsTable,
      PumpRow,
      $$PumpLogsTableFilterComposer,
      $$PumpLogsTableOrderingComposer,
      $$PumpLogsTableAnnotationComposer,
      $$PumpLogsTableCreateCompanionBuilder,
      $$PumpLogsTableUpdateCompanionBuilder,
      (PumpRow, BaseReferences<_$AppDatabase, $PumpLogsTable, PumpRow>),
      PumpRow,
      PrefetchHooks Function()
    >;
typedef $$SleepLogsTableCreateCompanionBuilder = SleepLogsCompanion Function({
  required String id,
  required String userId,
  required String loggedDate,
  required String loggedTime,
  required String kind,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$SleepLogsTableUpdateCompanionBuilder = SleepLogsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> loggedDate,
  Value<String> loggedTime,
  Value<String> kind,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$SleepLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$SleepLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get loggedDate => $composableBuilder(
    column: $table.loggedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loggedTime => $composableBuilder(
    column: $table.loggedTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SleepLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepLogsTable,
          SleepRow,
          $$SleepLogsTableFilterComposer,
          $$SleepLogsTableOrderingComposer,
          $$SleepLogsTableAnnotationComposer,
          $$SleepLogsTableCreateCompanionBuilder,
          $$SleepLogsTableUpdateCompanionBuilder,
          (SleepRow, BaseReferences<_$AppDatabase, $SleepLogsTable, SleepRow>),
          SleepRow,
          PrefetchHooks Function()
        > {
  $$SleepLogsTableTableManager(_$AppDatabase db, $SleepLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> loggedDate = const Value.absent(),
                Value<String> loggedTime = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepLogsCompanion(
                id: id,
                userId: userId,
                loggedDate: loggedDate,
                loggedTime: loggedTime,
                kind: kind,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String loggedDate,
                required String loggedTime,
                required String kind,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => SleepLogsCompanion.insert(
                id: id,
                userId: userId,
                loggedDate: loggedDate,
                loggedTime: loggedTime,
                kind: kind,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepLogsTable, SleepRow>(table),
                  BaseReferences<_$AppDatabase, $SleepLogsTable, SleepRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepLogsTable,
      SleepRow,
      $$SleepLogsTableFilterComposer,
      $$SleepLogsTableOrderingComposer,
      $$SleepLogsTableAnnotationComposer,
      $$SleepLogsTableCreateCompanionBuilder,
      $$SleepLogsTableUpdateCompanionBuilder,
      (SleepRow, BaseReferences<_$AppDatabase, $SleepLogsTable, SleepRow>),
      SleepRow,
      PrefetchHooks Function()
    >;
typedef $$OutboxTableCreateCompanionBuilder = OutboxCompanion Function({
  Value<int> sequence,
  required String userId,
  required String logTable,
  required String logId,
  required OutboxAction action,
  Value<String?> rejection,
});
typedef $$OutboxTableUpdateCompanionBuilder = OutboxCompanion Function({
  Value<int> sequence,
  Value<String> userId,
  Value<String> logTable,
  Value<String> logId,
  Value<OutboxAction> action,
  Value<String?> rejection,
});

class $$OutboxTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logTable => $composableBuilder(
    column: $table.logTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<OutboxAction, OutboxAction, String>
  get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get rejection => $composableBuilder(
    column: $table.rejection,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logTable => $composableBuilder(
    column: $table.logTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rejection => $composableBuilder(
    column: $table.rejection,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get logTable =>
      $composableBuilder(column: $table.logTable, builder: (column) => column);

  GeneratedColumn<String> get logId =>
      $composableBuilder(column: $table.logId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OutboxAction, String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get rejection =>
      $composableBuilder(column: $table.rejection, builder: (column) => column);
}

class $$OutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxTable,
          OutboxEntry,
          $$OutboxTableFilterComposer,
          $$OutboxTableOrderingComposer,
          $$OutboxTableAnnotationComposer,
          $$OutboxTableCreateCompanionBuilder,
          $$OutboxTableUpdateCompanionBuilder,
          (
            OutboxEntry,
            BaseReferences<_$AppDatabase, $OutboxTable, OutboxEntry>,
          ),
          OutboxEntry,
          PrefetchHooks Function()
        > {
  $$OutboxTableTableManager(_$AppDatabase db, $OutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> logTable = const Value.absent(),
                Value<String> logId = const Value.absent(),
                Value<OutboxAction> action = const Value.absent(),
                Value<String?> rejection = const Value.absent(),
              }) => OutboxCompanion(
                sequence: sequence,
                userId: userId,
                logTable: logTable,
                logId: logId,
                action: action,
                rejection: rejection,
              ),
          createCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                required String userId,
                required String logTable,
                required String logId,
                required OutboxAction action,
                Value<String?> rejection = const Value.absent(),
              }) => OutboxCompanion.insert(
                sequence: sequence,
                userId: userId,
                logTable: logTable,
                logId: logId,
                action: action,
                rejection: rejection,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutboxTable, OutboxEntry>(table),
                  BaseReferences<_$AppDatabase, $OutboxTable, OutboxEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxTable,
      OutboxEntry,
      $$OutboxTableFilterComposer,
      $$OutboxTableOrderingComposer,
      $$OutboxTableAnnotationComposer,
      $$OutboxTableCreateCompanionBuilder,
      $$OutboxTableUpdateCompanionBuilder,
      (OutboxEntry, BaseReferences<_$AppDatabase, $OutboxTable, OutboxEntry>),
      OutboxEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FeedLogsTableTableManager get feedLogs =>
      $$FeedLogsTableTableManager(_db, _db.feedLogs);
  $$PumpLogsTableTableManager get pumpLogs =>
      $$PumpLogsTableTableManager(_db, _db.pumpLogs);
  $$SleepLogsTableTableManager get sleepLogs =>
      $$SleepLogsTableTableManager(_db, _db.sleepLogs);
  $$OutboxTableTableManager get outbox =>
      $$OutboxTableTableManager(_db, _db.outbox);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'fa274500f3de0ed3f59f607268f33b73a7f9f7a7';
