// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PomodoroPlansTable extends PomodoroPlans
    with TableInfo<$PomodoroPlansTable, PomodoroPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PomodoroPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _focusActivityMeta = const VerificationMeta(
    'focusActivity',
  );
  @override
  late final GeneratedColumn<String> focusActivity = GeneratedColumn<String>(
    'focus_activity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _focusDurationMeta = const VerificationMeta(
    'focusDuration',
  );
  @override
  late final GeneratedColumn<int> focusDuration = GeneratedColumn<int>(
    'focus_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breakActivityMeta = const VerificationMeta(
    'breakActivity',
  );
  @override
  late final GeneratedColumn<String> breakActivity = GeneratedColumn<String>(
    'break_activity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _breakDurationMeta = const VerificationMeta(
    'breakDuration',
  );
  @override
  late final GeneratedColumn<int> breakDuration = GeneratedColumn<int>(
    'break_duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalSessionsMeta = const VerificationMeta(
    'totalSessions',
  );
  @override
  late final GeneratedColumn<int> totalSessions = GeneratedColumn<int>(
    'total_sessions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _physicalFocusEnabledMeta =
      const VerificationMeta('physicalFocusEnabled');
  @override
  late final GeneratedColumn<bool> physicalFocusEnabled = GeneratedColumn<bool>(
    'physical_focus_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("physical_focus_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _locationNameMeta = const VerificationMeta(
    'locationName',
  );
  @override
  late final GeneratedColumn<String> locationName = GeneratedColumn<String>(
    'location_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _radiusMetersMeta = const VerificationMeta(
    'radiusMeters',
  );
  @override
  late final GeneratedColumn<int> radiusMeters = GeneratedColumn<int>(
    'radius_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(50),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    focusActivity,
    focusDuration,
    breakActivity,
    breakDuration,
    totalSessions,
    physicalFocusEnabled,
    locationName,
    radiusMeters,
    isCompleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pomodoro_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PomodoroPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('focus_activity')) {
      context.handle(
        _focusActivityMeta,
        focusActivity.isAcceptableOrUnknown(
          data['focus_activity']!,
          _focusActivityMeta,
        ),
      );
    }
    if (data.containsKey('focus_duration')) {
      context.handle(
        _focusDurationMeta,
        focusDuration.isAcceptableOrUnknown(
          data['focus_duration']!,
          _focusDurationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_focusDurationMeta);
    }
    if (data.containsKey('break_activity')) {
      context.handle(
        _breakActivityMeta,
        breakActivity.isAcceptableOrUnknown(
          data['break_activity']!,
          _breakActivityMeta,
        ),
      );
    }
    if (data.containsKey('break_duration')) {
      context.handle(
        _breakDurationMeta,
        breakDuration.isAcceptableOrUnknown(
          data['break_duration']!,
          _breakDurationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_breakDurationMeta);
    }
    if (data.containsKey('total_sessions')) {
      context.handle(
        _totalSessionsMeta,
        totalSessions.isAcceptableOrUnknown(
          data['total_sessions']!,
          _totalSessionsMeta,
        ),
      );
    }
    if (data.containsKey('physical_focus_enabled')) {
      context.handle(
        _physicalFocusEnabledMeta,
        physicalFocusEnabled.isAcceptableOrUnknown(
          data['physical_focus_enabled']!,
          _physicalFocusEnabledMeta,
        ),
      );
    }
    if (data.containsKey('location_name')) {
      context.handle(
        _locationNameMeta,
        locationName.isAcceptableOrUnknown(
          data['location_name']!,
          _locationNameMeta,
        ),
      );
    }
    if (data.containsKey('radius_meters')) {
      context.handle(
        _radiusMetersMeta,
        radiusMeters.isAcceptableOrUnknown(
          data['radius_meters']!,
          _radiusMetersMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PomodoroPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PomodoroPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      focusActivity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus_activity'],
      )!,
      focusDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus_duration'],
      )!,
      breakActivity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}break_activity'],
      )!,
      breakDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_duration'],
      )!,
      totalSessions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_sessions'],
      )!,
      physicalFocusEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}physical_focus_enabled'],
      )!,
      locationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_name'],
      )!,
      radiusMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}radius_meters'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PomodoroPlansTable createAlias(String alias) {
    return $PomodoroPlansTable(attachedDatabase, alias);
  }
}

class PomodoroPlan extends DataClass implements Insertable<PomodoroPlan> {
  final int id;
  final String name;
  final String category;
  final String focusActivity;
  final int focusDuration;
  final String breakActivity;
  final int breakDuration;
  final int totalSessions;
  final bool physicalFocusEnabled;
  final String locationName;
  final int radiusMeters;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PomodoroPlan({
    required this.id,
    required this.name,
    required this.category,
    required this.focusActivity,
    required this.focusDuration,
    required this.breakActivity,
    required this.breakDuration,
    required this.totalSessions,
    required this.physicalFocusEnabled,
    required this.locationName,
    required this.radiusMeters,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['focus_activity'] = Variable<String>(focusActivity);
    map['focus_duration'] = Variable<int>(focusDuration);
    map['break_activity'] = Variable<String>(breakActivity);
    map['break_duration'] = Variable<int>(breakDuration);
    map['total_sessions'] = Variable<int>(totalSessions);
    map['physical_focus_enabled'] = Variable<bool>(physicalFocusEnabled);
    map['location_name'] = Variable<String>(locationName);
    map['radius_meters'] = Variable<int>(radiusMeters);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PomodoroPlansCompanion toCompanion(bool nullToAbsent) {
    return PomodoroPlansCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      focusActivity: Value(focusActivity),
      focusDuration: Value(focusDuration),
      breakActivity: Value(breakActivity),
      breakDuration: Value(breakDuration),
      totalSessions: Value(totalSessions),
      physicalFocusEnabled: Value(physicalFocusEnabled),
      locationName: Value(locationName),
      radiusMeters: Value(radiusMeters),
      isCompleted: Value(isCompleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PomodoroPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PomodoroPlan(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      focusActivity: serializer.fromJson<String>(json['focusActivity']),
      focusDuration: serializer.fromJson<int>(json['focusDuration']),
      breakActivity: serializer.fromJson<String>(json['breakActivity']),
      breakDuration: serializer.fromJson<int>(json['breakDuration']),
      totalSessions: serializer.fromJson<int>(json['totalSessions']),
      physicalFocusEnabled: serializer.fromJson<bool>(
        json['physicalFocusEnabled'],
      ),
      locationName: serializer.fromJson<String>(json['locationName']),
      radiusMeters: serializer.fromJson<int>(json['radiusMeters']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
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
      'category': serializer.toJson<String>(category),
      'focusActivity': serializer.toJson<String>(focusActivity),
      'focusDuration': serializer.toJson<int>(focusDuration),
      'breakActivity': serializer.toJson<String>(breakActivity),
      'breakDuration': serializer.toJson<int>(breakDuration),
      'totalSessions': serializer.toJson<int>(totalSessions),
      'physicalFocusEnabled': serializer.toJson<bool>(physicalFocusEnabled),
      'locationName': serializer.toJson<String>(locationName),
      'radiusMeters': serializer.toJson<int>(radiusMeters),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PomodoroPlan copyWith({
    int? id,
    String? name,
    String? category,
    String? focusActivity,
    int? focusDuration,
    String? breakActivity,
    int? breakDuration,
    int? totalSessions,
    bool? physicalFocusEnabled,
    String? locationName,
    int? radiusMeters,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PomodoroPlan(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    focusActivity: focusActivity ?? this.focusActivity,
    focusDuration: focusDuration ?? this.focusDuration,
    breakActivity: breakActivity ?? this.breakActivity,
    breakDuration: breakDuration ?? this.breakDuration,
    totalSessions: totalSessions ?? this.totalSessions,
    physicalFocusEnabled: physicalFocusEnabled ?? this.physicalFocusEnabled,
    locationName: locationName ?? this.locationName,
    radiusMeters: radiusMeters ?? this.radiusMeters,
    isCompleted: isCompleted ?? this.isCompleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PomodoroPlan copyWithCompanion(PomodoroPlansCompanion data) {
    return PomodoroPlan(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      focusActivity: data.focusActivity.present
          ? data.focusActivity.value
          : this.focusActivity,
      focusDuration: data.focusDuration.present
          ? data.focusDuration.value
          : this.focusDuration,
      breakActivity: data.breakActivity.present
          ? data.breakActivity.value
          : this.breakActivity,
      breakDuration: data.breakDuration.present
          ? data.breakDuration.value
          : this.breakDuration,
      totalSessions: data.totalSessions.present
          ? data.totalSessions.value
          : this.totalSessions,
      physicalFocusEnabled: data.physicalFocusEnabled.present
          ? data.physicalFocusEnabled.value
          : this.physicalFocusEnabled,
      locationName: data.locationName.present
          ? data.locationName.value
          : this.locationName,
      radiusMeters: data.radiusMeters.present
          ? data.radiusMeters.value
          : this.radiusMeters,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PomodoroPlan(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('focusActivity: $focusActivity, ')
          ..write('focusDuration: $focusDuration, ')
          ..write('breakActivity: $breakActivity, ')
          ..write('breakDuration: $breakDuration, ')
          ..write('totalSessions: $totalSessions, ')
          ..write('physicalFocusEnabled: $physicalFocusEnabled, ')
          ..write('locationName: $locationName, ')
          ..write('radiusMeters: $radiusMeters, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    focusActivity,
    focusDuration,
    breakActivity,
    breakDuration,
    totalSessions,
    physicalFocusEnabled,
    locationName,
    radiusMeters,
    isCompleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PomodoroPlan &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.focusActivity == this.focusActivity &&
          other.focusDuration == this.focusDuration &&
          other.breakActivity == this.breakActivity &&
          other.breakDuration == this.breakDuration &&
          other.totalSessions == this.totalSessions &&
          other.physicalFocusEnabled == this.physicalFocusEnabled &&
          other.locationName == this.locationName &&
          other.radiusMeters == this.radiusMeters &&
          other.isCompleted == this.isCompleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PomodoroPlansCompanion extends UpdateCompanion<PomodoroPlan> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String> focusActivity;
  final Value<int> focusDuration;
  final Value<String> breakActivity;
  final Value<int> breakDuration;
  final Value<int> totalSessions;
  final Value<bool> physicalFocusEnabled;
  final Value<String> locationName;
  final Value<int> radiusMeters;
  final Value<bool> isCompleted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PomodoroPlansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.focusActivity = const Value.absent(),
    this.focusDuration = const Value.absent(),
    this.breakActivity = const Value.absent(),
    this.breakDuration = const Value.absent(),
    this.totalSessions = const Value.absent(),
    this.physicalFocusEnabled = const Value.absent(),
    this.locationName = const Value.absent(),
    this.radiusMeters = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PomodoroPlansCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.category = const Value.absent(),
    this.focusActivity = const Value.absent(),
    required int focusDuration,
    this.breakActivity = const Value.absent(),
    required int breakDuration,
    this.totalSessions = const Value.absent(),
    this.physicalFocusEnabled = const Value.absent(),
    this.locationName = const Value.absent(),
    this.radiusMeters = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       focusDuration = Value(focusDuration),
       breakDuration = Value(breakDuration);
  static Insertable<PomodoroPlan> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? focusActivity,
    Expression<int>? focusDuration,
    Expression<String>? breakActivity,
    Expression<int>? breakDuration,
    Expression<int>? totalSessions,
    Expression<bool>? physicalFocusEnabled,
    Expression<String>? locationName,
    Expression<int>? radiusMeters,
    Expression<bool>? isCompleted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (focusActivity != null) 'focus_activity': focusActivity,
      if (focusDuration != null) 'focus_duration': focusDuration,
      if (breakActivity != null) 'break_activity': breakActivity,
      if (breakDuration != null) 'break_duration': breakDuration,
      if (totalSessions != null) 'total_sessions': totalSessions,
      if (physicalFocusEnabled != null)
        'physical_focus_enabled': physicalFocusEnabled,
      if (locationName != null) 'location_name': locationName,
      if (radiusMeters != null) 'radius_meters': radiusMeters,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PomodoroPlansCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String>? focusActivity,
    Value<int>? focusDuration,
    Value<String>? breakActivity,
    Value<int>? breakDuration,
    Value<int>? totalSessions,
    Value<bool>? physicalFocusEnabled,
    Value<String>? locationName,
    Value<int>? radiusMeters,
    Value<bool>? isCompleted,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PomodoroPlansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      focusActivity: focusActivity ?? this.focusActivity,
      focusDuration: focusDuration ?? this.focusDuration,
      breakActivity: breakActivity ?? this.breakActivity,
      breakDuration: breakDuration ?? this.breakDuration,
      totalSessions: totalSessions ?? this.totalSessions,
      physicalFocusEnabled: physicalFocusEnabled ?? this.physicalFocusEnabled,
      locationName: locationName ?? this.locationName,
      radiusMeters: radiusMeters ?? this.radiusMeters,
      isCompleted: isCompleted ?? this.isCompleted,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (focusActivity.present) {
      map['focus_activity'] = Variable<String>(focusActivity.value);
    }
    if (focusDuration.present) {
      map['focus_duration'] = Variable<int>(focusDuration.value);
    }
    if (breakActivity.present) {
      map['break_activity'] = Variable<String>(breakActivity.value);
    }
    if (breakDuration.present) {
      map['break_duration'] = Variable<int>(breakDuration.value);
    }
    if (totalSessions.present) {
      map['total_sessions'] = Variable<int>(totalSessions.value);
    }
    if (physicalFocusEnabled.present) {
      map['physical_focus_enabled'] = Variable<bool>(
        physicalFocusEnabled.value,
      );
    }
    if (locationName.present) {
      map['location_name'] = Variable<String>(locationName.value);
    }
    if (radiusMeters.present) {
      map['radius_meters'] = Variable<int>(radiusMeters.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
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
    return (StringBuffer('PomodoroPlansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('focusActivity: $focusActivity, ')
          ..write('focusDuration: $focusDuration, ')
          ..write('breakActivity: $breakActivity, ')
          ..write('breakDuration: $breakDuration, ')
          ..write('totalSessions: $totalSessions, ')
          ..write('physicalFocusEnabled: $physicalFocusEnabled, ')
          ..write('locationName: $locationName, ')
          ..write('radiusMeters: $radiusMeters, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $FocusSessionsTable extends FocusSessions
    with TableInfo<$FocusSessionsTable, FocusSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<int> planId = GeneratedColumn<int>(
    'plan_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationIdMeta = const VerificationMeta(
    'locationId',
  );
  @override
  late final GeneratedColumn<int> locationId = GeneratedColumn<int>(
    'location_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planTitleMeta = const VerificationMeta(
    'planTitle',
  );
  @override
  late final GeneratedColumn<String> planTitle = GeneratedColumn<String>(
    'plan_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _focusDurationActualMeta =
      const VerificationMeta('focusDurationActual');
  @override
  late final GeneratedColumn<int> focusDurationActual = GeneratedColumn<int>(
    'focus_duration_actual',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breakDurationActualMeta =
      const VerificationMeta('breakDurationActual');
  @override
  late final GeneratedColumn<int> breakDurationActual = GeneratedColumn<int>(
    'break_duration_actual',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionsCompletedMeta = const VerificationMeta(
    'sessionsCompleted',
  );
  @override
  late final GeneratedColumn<int> sessionsCompleted = GeneratedColumn<int>(
    'sessions_completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _interruptionCountMeta = const VerificationMeta(
    'interruptionCount',
  );
  @override
  late final GeneratedColumn<int> interruptionCount = GeneratedColumn<int>(
    'interruption_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planId,
    locationId,
    planTitle,
    category,
    startTime,
    endTime,
    focusDurationActual,
    breakDurationActual,
    sessionsCompleted,
    interruptionCount,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    }
    if (data.containsKey('location_id')) {
      context.handle(
        _locationIdMeta,
        locationId.isAcceptableOrUnknown(data['location_id']!, _locationIdMeta),
      );
    }
    if (data.containsKey('plan_title')) {
      context.handle(
        _planTitleMeta,
        planTitle.isAcceptableOrUnknown(data['plan_title']!, _planTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_planTitleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('focus_duration_actual')) {
      context.handle(
        _focusDurationActualMeta,
        focusDurationActual.isAcceptableOrUnknown(
          data['focus_duration_actual']!,
          _focusDurationActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_focusDurationActualMeta);
    }
    if (data.containsKey('break_duration_actual')) {
      context.handle(
        _breakDurationActualMeta,
        breakDurationActual.isAcceptableOrUnknown(
          data['break_duration_actual']!,
          _breakDurationActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_breakDurationActualMeta);
    }
    if (data.containsKey('sessions_completed')) {
      context.handle(
        _sessionsCompletedMeta,
        sessionsCompleted.isAcceptableOrUnknown(
          data['sessions_completed']!,
          _sessionsCompletedMeta,
        ),
      );
    }
    if (data.containsKey('interruption_count')) {
      context.handle(
        _interruptionCountMeta,
        interruptionCount.isAcceptableOrUnknown(
          data['interruption_count']!,
          _interruptionCountMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_id'],
      ),
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}location_id'],
      ),
      planTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      ),
      focusDurationActual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}focus_duration_actual'],
      )!,
      breakDurationActual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}break_duration_actual'],
      )!,
      sessionsCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sessions_completed'],
      )!,
      interruptionCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interruption_count'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $FocusSessionsTable createAlias(String alias) {
    return $FocusSessionsTable(attachedDatabase, alias);
  }
}

class FocusSession extends DataClass implements Insertable<FocusSession> {
  final int id;
  final int? planId;
  final int? locationId;
  final String planTitle;
  final String category;
  final DateTime startTime;
  final DateTime? endTime;
  final int focusDurationActual;
  final int breakDurationActual;
  final int sessionsCompleted;
  final int interruptionCount;
  final String status;
  const FocusSession({
    required this.id,
    this.planId,
    this.locationId,
    required this.planTitle,
    required this.category,
    required this.startTime,
    this.endTime,
    required this.focusDurationActual,
    required this.breakDurationActual,
    required this.sessionsCompleted,
    required this.interruptionCount,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || planId != null) {
      map['plan_id'] = Variable<int>(planId);
    }
    if (!nullToAbsent || locationId != null) {
      map['location_id'] = Variable<int>(locationId);
    }
    map['plan_title'] = Variable<String>(planTitle);
    map['category'] = Variable<String>(category);
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    map['focus_duration_actual'] = Variable<int>(focusDurationActual);
    map['break_duration_actual'] = Variable<int>(breakDurationActual);
    map['sessions_completed'] = Variable<int>(sessionsCompleted);
    map['interruption_count'] = Variable<int>(interruptionCount);
    map['status'] = Variable<String>(status);
    return map;
  }

  FocusSessionsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionsCompanion(
      id: Value(id),
      planId: planId == null && nullToAbsent
          ? const Value.absent()
          : Value(planId),
      locationId: locationId == null && nullToAbsent
          ? const Value.absent()
          : Value(locationId),
      planTitle: Value(planTitle),
      category: Value(category),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      focusDurationActual: Value(focusDurationActual),
      breakDurationActual: Value(breakDurationActual),
      sessionsCompleted: Value(sessionsCompleted),
      interruptionCount: Value(interruptionCount),
      status: Value(status),
    );
  }

  factory FocusSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSession(
      id: serializer.fromJson<int>(json['id']),
      planId: serializer.fromJson<int?>(json['planId']),
      locationId: serializer.fromJson<int?>(json['locationId']),
      planTitle: serializer.fromJson<String>(json['planTitle']),
      category: serializer.fromJson<String>(json['category']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      focusDurationActual: serializer.fromJson<int>(
        json['focusDurationActual'],
      ),
      breakDurationActual: serializer.fromJson<int>(
        json['breakDurationActual'],
      ),
      sessionsCompleted: serializer.fromJson<int>(json['sessionsCompleted']),
      interruptionCount: serializer.fromJson<int>(json['interruptionCount']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'planId': serializer.toJson<int?>(planId),
      'locationId': serializer.toJson<int?>(locationId),
      'planTitle': serializer.toJson<String>(planTitle),
      'category': serializer.toJson<String>(category),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'focusDurationActual': serializer.toJson<int>(focusDurationActual),
      'breakDurationActual': serializer.toJson<int>(breakDurationActual),
      'sessionsCompleted': serializer.toJson<int>(sessionsCompleted),
      'interruptionCount': serializer.toJson<int>(interruptionCount),
      'status': serializer.toJson<String>(status),
    };
  }

  FocusSession copyWith({
    int? id,
    Value<int?> planId = const Value.absent(),
    Value<int?> locationId = const Value.absent(),
    String? planTitle,
    String? category,
    DateTime? startTime,
    Value<DateTime?> endTime = const Value.absent(),
    int? focusDurationActual,
    int? breakDurationActual,
    int? sessionsCompleted,
    int? interruptionCount,
    String? status,
  }) => FocusSession(
    id: id ?? this.id,
    planId: planId.present ? planId.value : this.planId,
    locationId: locationId.present ? locationId.value : this.locationId,
    planTitle: planTitle ?? this.planTitle,
    category: category ?? this.category,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    focusDurationActual: focusDurationActual ?? this.focusDurationActual,
    breakDurationActual: breakDurationActual ?? this.breakDurationActual,
    sessionsCompleted: sessionsCompleted ?? this.sessionsCompleted,
    interruptionCount: interruptionCount ?? this.interruptionCount,
    status: status ?? this.status,
  );
  FocusSession copyWithCompanion(FocusSessionsCompanion data) {
    return FocusSession(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
      planTitle: data.planTitle.present ? data.planTitle.value : this.planTitle,
      category: data.category.present ? data.category.value : this.category,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      focusDurationActual: data.focusDurationActual.present
          ? data.focusDurationActual.value
          : this.focusDurationActual,
      breakDurationActual: data.breakDurationActual.present
          ? data.breakDurationActual.value
          : this.breakDurationActual,
      sessionsCompleted: data.sessionsCompleted.present
          ? data.sessionsCompleted.value
          : this.sessionsCompleted,
      interruptionCount: data.interruptionCount.present
          ? data.interruptionCount.value
          : this.interruptionCount,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSession(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('locationId: $locationId, ')
          ..write('planTitle: $planTitle, ')
          ..write('category: $category, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('focusDurationActual: $focusDurationActual, ')
          ..write('breakDurationActual: $breakDurationActual, ')
          ..write('sessionsCompleted: $sessionsCompleted, ')
          ..write('interruptionCount: $interruptionCount, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planId,
    locationId,
    planTitle,
    category,
    startTime,
    endTime,
    focusDurationActual,
    breakDurationActual,
    sessionsCompleted,
    interruptionCount,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSession &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.locationId == this.locationId &&
          other.planTitle == this.planTitle &&
          other.category == this.category &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.focusDurationActual == this.focusDurationActual &&
          other.breakDurationActual == this.breakDurationActual &&
          other.sessionsCompleted == this.sessionsCompleted &&
          other.interruptionCount == this.interruptionCount &&
          other.status == this.status);
}

class FocusSessionsCompanion extends UpdateCompanion<FocusSession> {
  final Value<int> id;
  final Value<int?> planId;
  final Value<int?> locationId;
  final Value<String> planTitle;
  final Value<String> category;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<int> focusDurationActual;
  final Value<int> breakDurationActual;
  final Value<int> sessionsCompleted;
  final Value<int> interruptionCount;
  final Value<String> status;
  const FocusSessionsCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.locationId = const Value.absent(),
    this.planTitle = const Value.absent(),
    this.category = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.focusDurationActual = const Value.absent(),
    this.breakDurationActual = const Value.absent(),
    this.sessionsCompleted = const Value.absent(),
    this.interruptionCount = const Value.absent(),
    this.status = const Value.absent(),
  });
  FocusSessionsCompanion.insert({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.locationId = const Value.absent(),
    required String planTitle,
    this.category = const Value.absent(),
    required DateTime startTime,
    this.endTime = const Value.absent(),
    required int focusDurationActual,
    required int breakDurationActual,
    this.sessionsCompleted = const Value.absent(),
    this.interruptionCount = const Value.absent(),
    required String status,
  }) : planTitle = Value(planTitle),
       startTime = Value(startTime),
       focusDurationActual = Value(focusDurationActual),
       breakDurationActual = Value(breakDurationActual),
       status = Value(status);
  static Insertable<FocusSession> custom({
    Expression<int>? id,
    Expression<int>? planId,
    Expression<int>? locationId,
    Expression<String>? planTitle,
    Expression<String>? category,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<int>? focusDurationActual,
    Expression<int>? breakDurationActual,
    Expression<int>? sessionsCompleted,
    Expression<int>? interruptionCount,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (locationId != null) 'location_id': locationId,
      if (planTitle != null) 'plan_title': planTitle,
      if (category != null) 'category': category,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (focusDurationActual != null)
        'focus_duration_actual': focusDurationActual,
      if (breakDurationActual != null)
        'break_duration_actual': breakDurationActual,
      if (sessionsCompleted != null) 'sessions_completed': sessionsCompleted,
      if (interruptionCount != null) 'interruption_count': interruptionCount,
      if (status != null) 'status': status,
    });
  }

  FocusSessionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? planId,
    Value<int?>? locationId,
    Value<String>? planTitle,
    Value<String>? category,
    Value<DateTime>? startTime,
    Value<DateTime?>? endTime,
    Value<int>? focusDurationActual,
    Value<int>? breakDurationActual,
    Value<int>? sessionsCompleted,
    Value<int>? interruptionCount,
    Value<String>? status,
  }) {
    return FocusSessionsCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      locationId: locationId ?? this.locationId,
      planTitle: planTitle ?? this.planTitle,
      category: category ?? this.category,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      focusDurationActual: focusDurationActual ?? this.focusDurationActual,
      breakDurationActual: breakDurationActual ?? this.breakDurationActual,
      sessionsCompleted: sessionsCompleted ?? this.sessionsCompleted,
      interruptionCount: interruptionCount ?? this.interruptionCount,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<int>(planId.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<int>(locationId.value);
    }
    if (planTitle.present) {
      map['plan_title'] = Variable<String>(planTitle.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (focusDurationActual.present) {
      map['focus_duration_actual'] = Variable<int>(focusDurationActual.value);
    }
    if (breakDurationActual.present) {
      map['break_duration_actual'] = Variable<int>(breakDurationActual.value);
    }
    if (sessionsCompleted.present) {
      map['sessions_completed'] = Variable<int>(sessionsCompleted.value);
    }
    if (interruptionCount.present) {
      map['interruption_count'] = Variable<int>(interruptionCount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionsCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('locationId: $locationId, ')
          ..write('planTitle: $planTitle, ')
          ..write('category: $category, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('focusDurationActual: $focusDurationActual, ')
          ..write('breakDurationActual: $breakDurationActual, ')
          ..write('sessionsCompleted: $sessionsCompleted, ')
          ..write('interruptionCount: $interruptionCount, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $FocusLocationsTable extends FocusLocations
    with TableInfo<$FocusLocationsTable, FocusLocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusLocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _radiusMeta = const VerificationMeta('radius');
  @override
  late final GeneratedColumn<double> radius = GeneratedColumn<double>(
    'radius',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(50.0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    latitude,
    longitude,
    radius,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusLocation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('radius')) {
      context.handle(
        _radiusMeta,
        radius.isAcceptableOrUnknown(data['radius']!, _radiusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusLocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusLocation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      radius: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}radius'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FocusLocationsTable createAlias(String alias) {
    return $FocusLocationsTable(attachedDatabase, alias);
  }
}

class FocusLocation extends DataClass implements Insertable<FocusLocation> {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final double radius;
  final DateTime createdAt;
  const FocusLocation({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.radius,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['radius'] = Variable<double>(radius);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FocusLocationsCompanion toCompanion(bool nullToAbsent) {
    return FocusLocationsCompanion(
      id: Value(id),
      name: Value(name),
      latitude: Value(latitude),
      longitude: Value(longitude),
      radius: Value(radius),
      createdAt: Value(createdAt),
    );
  }

  factory FocusLocation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusLocation(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      radius: serializer.fromJson<double>(json['radius']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'radius': serializer.toJson<double>(radius),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FocusLocation copyWith({
    int? id,
    String? name,
    double? latitude,
    double? longitude,
    double? radius,
    DateTime? createdAt,
  }) => FocusLocation(
    id: id ?? this.id,
    name: name ?? this.name,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    radius: radius ?? this.radius,
    createdAt: createdAt ?? this.createdAt,
  );
  FocusLocation copyWithCompanion(FocusLocationsCompanion data) {
    return FocusLocation(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      radius: data.radius.present ? data.radius.value : this.radius,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusLocation(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('radius: $radius, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, latitude, longitude, radius, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusLocation &&
          other.id == this.id &&
          other.name == this.name &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.radius == this.radius &&
          other.createdAt == this.createdAt);
}

class FocusLocationsCompanion extends UpdateCompanion<FocusLocation> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> radius;
  final Value<DateTime> createdAt;
  const FocusLocationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.radius = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FocusLocationsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double latitude,
    required double longitude,
    this.radius = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       latitude = Value(latitude),
       longitude = Value(longitude);
  static Insertable<FocusLocation> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? radius,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (radius != null) 'radius': radius,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FocusLocationsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double>? radius,
    Value<DateTime>? createdAt,
  }) {
    return FocusLocationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radius: radius ?? this.radius,
      createdAt: createdAt ?? this.createdAt,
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
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (radius.present) {
      map['radius'] = Variable<double>(radius.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusLocationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('radius: $radius, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FocusInterruptionsTable extends FocusInterruptions
    with TableInfo<$FocusInterruptionsTable, FocusInterruption> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusInterruptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pausedDurationMeta = const VerificationMeta(
    'pausedDuration',
  );
  @override
  late final GeneratedColumn<int> pausedDuration = GeneratedColumn<int>(
    'paused_duration',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
    'distance_meters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    occurredAt,
    reason,
    pausedDuration,
    distanceMeters,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_interruptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusInterruption> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('paused_duration')) {
      context.handle(
        _pausedDurationMeta,
        pausedDuration.isAcceptableOrUnknown(
          data['paused_duration']!,
          _pausedDurationMeta,
        ),
      );
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusInterruption map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusInterruption(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      pausedDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paused_duration'],
      ),
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_meters'],
      ),
    );
  }

  @override
  $FocusInterruptionsTable createAlias(String alias) {
    return $FocusInterruptionsTable(attachedDatabase, alias);
  }
}

class FocusInterruption extends DataClass
    implements Insertable<FocusInterruption> {
  final int id;
  final int sessionId;
  final DateTime occurredAt;
  final String reason;
  final int? pausedDuration;
  final double? distanceMeters;
  const FocusInterruption({
    required this.id,
    required this.sessionId,
    required this.occurredAt,
    required this.reason,
    this.pausedDuration,
    this.distanceMeters,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || pausedDuration != null) {
      map['paused_duration'] = Variable<int>(pausedDuration);
    }
    if (!nullToAbsent || distanceMeters != null) {
      map['distance_meters'] = Variable<double>(distanceMeters);
    }
    return map;
  }

  FocusInterruptionsCompanion toCompanion(bool nullToAbsent) {
    return FocusInterruptionsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      occurredAt: Value(occurredAt),
      reason: Value(reason),
      pausedDuration: pausedDuration == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedDuration),
      distanceMeters: distanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceMeters),
    );
  }

  factory FocusInterruption.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusInterruption(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      reason: serializer.fromJson<String>(json['reason']),
      pausedDuration: serializer.fromJson<int?>(json['pausedDuration']),
      distanceMeters: serializer.fromJson<double?>(json['distanceMeters']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'reason': serializer.toJson<String>(reason),
      'pausedDuration': serializer.toJson<int?>(pausedDuration),
      'distanceMeters': serializer.toJson<double?>(distanceMeters),
    };
  }

  FocusInterruption copyWith({
    int? id,
    int? sessionId,
    DateTime? occurredAt,
    String? reason,
    Value<int?> pausedDuration = const Value.absent(),
    Value<double?> distanceMeters = const Value.absent(),
  }) => FocusInterruption(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    occurredAt: occurredAt ?? this.occurredAt,
    reason: reason ?? this.reason,
    pausedDuration: pausedDuration.present
        ? pausedDuration.value
        : this.pausedDuration,
    distanceMeters: distanceMeters.present
        ? distanceMeters.value
        : this.distanceMeters,
  );
  FocusInterruption copyWithCompanion(FocusInterruptionsCompanion data) {
    return FocusInterruption(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      reason: data.reason.present ? data.reason.value : this.reason,
      pausedDuration: data.pausedDuration.present
          ? data.pausedDuration.value
          : this.pausedDuration,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusInterruption(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('reason: $reason, ')
          ..write('pausedDuration: $pausedDuration, ')
          ..write('distanceMeters: $distanceMeters')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    occurredAt,
    reason,
    pausedDuration,
    distanceMeters,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusInterruption &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.occurredAt == this.occurredAt &&
          other.reason == this.reason &&
          other.pausedDuration == this.pausedDuration &&
          other.distanceMeters == this.distanceMeters);
}

class FocusInterruptionsCompanion extends UpdateCompanion<FocusInterruption> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<DateTime> occurredAt;
  final Value<String> reason;
  final Value<int?> pausedDuration;
  final Value<double?> distanceMeters;
  const FocusInterruptionsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.reason = const Value.absent(),
    this.pausedDuration = const Value.absent(),
    this.distanceMeters = const Value.absent(),
  });
  FocusInterruptionsCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required DateTime occurredAt,
    required String reason,
    this.pausedDuration = const Value.absent(),
    this.distanceMeters = const Value.absent(),
  }) : sessionId = Value(sessionId),
       occurredAt = Value(occurredAt),
       reason = Value(reason);
  static Insertable<FocusInterruption> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<DateTime>? occurredAt,
    Expression<String>? reason,
    Expression<int>? pausedDuration,
    Expression<double>? distanceMeters,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (reason != null) 'reason': reason,
      if (pausedDuration != null) 'paused_duration': pausedDuration,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
    });
  }

  FocusInterruptionsCompanion copyWith({
    Value<int>? id,
    Value<int>? sessionId,
    Value<DateTime>? occurredAt,
    Value<String>? reason,
    Value<int?>? pausedDuration,
    Value<double?>? distanceMeters,
  }) {
    return FocusInterruptionsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      occurredAt: occurredAt ?? this.occurredAt,
      reason: reason ?? this.reason,
      pausedDuration: pausedDuration ?? this.pausedDuration,
      distanceMeters: distanceMeters ?? this.distanceMeters,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (pausedDuration.present) {
      map['paused_duration'] = Variable<int>(pausedDuration.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusInterruptionsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('reason: $reason, ')
          ..write('pausedDuration: $pausedDuration, ')
          ..write('distanceMeters: $distanceMeters')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _settingValueMeta = const VerificationMeta(
    'settingValue',
  );
  @override
  late final GeneratedColumn<String> settingValue = GeneratedColumn<String>(
    'setting_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, settingKey, settingValue];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('setting_value')) {
      context.handle(
        _settingValueMeta,
        settingValue.isAcceptableOrUnknown(
          data['setting_value']!,
          _settingValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingValueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      settingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_key'],
      )!,
      settingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String settingKey;
  final String settingValue;
  const AppSetting({
    required this.id,
    required this.settingKey,
    required this.settingValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['setting_key'] = Variable<String>(settingKey);
    map['setting_value'] = Variable<String>(settingValue);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      settingKey: Value(settingKey),
      settingValue: Value(settingValue),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      settingKey: serializer.fromJson<String>(json['settingKey']),
      settingValue: serializer.fromJson<String>(json['settingValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'settingKey': serializer.toJson<String>(settingKey),
      'settingValue': serializer.toJson<String>(settingValue),
    };
  }

  AppSetting copyWith({int? id, String? settingKey, String? settingValue}) =>
      AppSetting(
        id: id ?? this.id,
        settingKey: settingKey ?? this.settingKey,
        settingValue: settingValue ?? this.settingValue,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      settingKey: data.settingKey.present
          ? data.settingKey.value
          : this.settingKey,
      settingValue: data.settingValue.present
          ? data.settingValue.value
          : this.settingValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, settingKey, settingValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.settingKey == this.settingKey &&
          other.settingValue == this.settingValue);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> settingKey;
  final Value<String> settingValue;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.settingKey = const Value.absent(),
    this.settingValue = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String settingKey,
    required String settingValue,
  }) : settingKey = Value(settingKey),
       settingValue = Value(settingValue);
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? settingKey,
    Expression<String>? settingValue,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (settingKey != null) 'setting_key': settingKey,
      if (settingValue != null) 'setting_value': settingValue,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? settingKey,
    Value<String>? settingValue,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      settingKey: settingKey ?? this.settingKey,
      settingValue: settingValue ?? this.settingValue,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (settingValue.present) {
      map['setting_value'] = Variable<String>(settingValue.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PomodoroPlansTable pomodoroPlans = $PomodoroPlansTable(this);
  late final $FocusSessionsTable focusSessions = $FocusSessionsTable(this);
  late final $FocusLocationsTable focusLocations = $FocusLocationsTable(this);
  late final $FocusInterruptionsTable focusInterruptions =
      $FocusInterruptionsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pomodoroPlans,
    focusSessions,
    focusLocations,
    focusInterruptions,
    appSettings,
  ];
}

typedef $$PomodoroPlansTableCreateCompanionBuilder =
    PomodoroPlansCompanion Function({
      Value<int> id,
      required String name,
      Value<String> category,
      Value<String> focusActivity,
      required int focusDuration,
      Value<String> breakActivity,
      required int breakDuration,
      Value<int> totalSessions,
      Value<bool> physicalFocusEnabled,
      Value<String> locationName,
      Value<int> radiusMeters,
      Value<bool> isCompleted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$PomodoroPlansTableUpdateCompanionBuilder =
    PomodoroPlansCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> category,
      Value<String> focusActivity,
      Value<int> focusDuration,
      Value<String> breakActivity,
      Value<int> breakDuration,
      Value<int> totalSessions,
      Value<bool> physicalFocusEnabled,
      Value<String> locationName,
      Value<int> radiusMeters,
      Value<bool> isCompleted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$PomodoroPlansTableFilterComposer
    extends Composer<_$AppDatabase, $PomodoroPlansTable> {
  $$PomodoroPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focusActivity => $composableBuilder(
    column: $table.focusActivity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get focusDuration => $composableBuilder(
    column: $table.focusDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breakActivity => $composableBuilder(
    column: $table.breakActivity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakDuration => $composableBuilder(
    column: $table.breakDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalSessions => $composableBuilder(
    column: $table.totalSessions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get physicalFocusEnabled => $composableBuilder(
    column: $table.physicalFocusEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get radiusMeters => $composableBuilder(
    column: $table.radiusMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PomodoroPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $PomodoroPlansTable> {
  $$PomodoroPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focusActivity => $composableBuilder(
    column: $table.focusActivity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focusDuration => $composableBuilder(
    column: $table.focusDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breakActivity => $composableBuilder(
    column: $table.breakActivity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakDuration => $composableBuilder(
    column: $table.breakDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalSessions => $composableBuilder(
    column: $table.totalSessions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get physicalFocusEnabled => $composableBuilder(
    column: $table.physicalFocusEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get radiusMeters => $composableBuilder(
    column: $table.radiusMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PomodoroPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PomodoroPlansTable> {
  $$PomodoroPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get focusActivity => $composableBuilder(
    column: $table.focusActivity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get focusDuration => $composableBuilder(
    column: $table.focusDuration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get breakActivity => $composableBuilder(
    column: $table.breakActivity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get breakDuration => $composableBuilder(
    column: $table.breakDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalSessions => $composableBuilder(
    column: $table.totalSessions,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get physicalFocusEnabled => $composableBuilder(
    column: $table.physicalFocusEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get radiusMeters => $composableBuilder(
    column: $table.radiusMeters,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PomodoroPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PomodoroPlansTable,
          PomodoroPlan,
          $$PomodoroPlansTableFilterComposer,
          $$PomodoroPlansTableOrderingComposer,
          $$PomodoroPlansTableAnnotationComposer,
          $$PomodoroPlansTableCreateCompanionBuilder,
          $$PomodoroPlansTableUpdateCompanionBuilder,
          (
            PomodoroPlan,
            BaseReferences<_$AppDatabase, $PomodoroPlansTable, PomodoroPlan>,
          ),
          PomodoroPlan,
          PrefetchHooks Function()
        > {
  $$PomodoroPlansTableTableManager(_$AppDatabase db, $PomodoroPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PomodoroPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PomodoroPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PomodoroPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> focusActivity = const Value.absent(),
                Value<int> focusDuration = const Value.absent(),
                Value<String> breakActivity = const Value.absent(),
                Value<int> breakDuration = const Value.absent(),
                Value<int> totalSessions = const Value.absent(),
                Value<bool> physicalFocusEnabled = const Value.absent(),
                Value<String> locationName = const Value.absent(),
                Value<int> radiusMeters = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PomodoroPlansCompanion(
                id: id,
                name: name,
                category: category,
                focusActivity: focusActivity,
                focusDuration: focusDuration,
                breakActivity: breakActivity,
                breakDuration: breakDuration,
                totalSessions: totalSessions,
                physicalFocusEnabled: physicalFocusEnabled,
                locationName: locationName,
                radiusMeters: radiusMeters,
                isCompleted: isCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> category = const Value.absent(),
                Value<String> focusActivity = const Value.absent(),
                required int focusDuration,
                Value<String> breakActivity = const Value.absent(),
                required int breakDuration,
                Value<int> totalSessions = const Value.absent(),
                Value<bool> physicalFocusEnabled = const Value.absent(),
                Value<String> locationName = const Value.absent(),
                Value<int> radiusMeters = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PomodoroPlansCompanion.insert(
                id: id,
                name: name,
                category: category,
                focusActivity: focusActivity,
                focusDuration: focusDuration,
                breakActivity: breakActivity,
                breakDuration: breakDuration,
                totalSessions: totalSessions,
                physicalFocusEnabled: physicalFocusEnabled,
                locationName: locationName,
                radiusMeters: radiusMeters,
                isCompleted: isCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PomodoroPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PomodoroPlansTable,
      PomodoroPlan,
      $$PomodoroPlansTableFilterComposer,
      $$PomodoroPlansTableOrderingComposer,
      $$PomodoroPlansTableAnnotationComposer,
      $$PomodoroPlansTableCreateCompanionBuilder,
      $$PomodoroPlansTableUpdateCompanionBuilder,
      (
        PomodoroPlan,
        BaseReferences<_$AppDatabase, $PomodoroPlansTable, PomodoroPlan>,
      ),
      PomodoroPlan,
      PrefetchHooks Function()
    >;
typedef $$FocusSessionsTableCreateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      Value<int?> planId,
      Value<int?> locationId,
      required String planTitle,
      Value<String> category,
      required DateTime startTime,
      Value<DateTime?> endTime,
      required int focusDurationActual,
      required int breakDurationActual,
      Value<int> sessionsCompleted,
      Value<int> interruptionCount,
      required String status,
    });
typedef $$FocusSessionsTableUpdateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<int> id,
      Value<int?> planId,
      Value<int?> locationId,
      Value<String> planTitle,
      Value<String> category,
      Value<DateTime> startTime,
      Value<DateTime?> endTime,
      Value<int> focusDurationActual,
      Value<int> breakDurationActual,
      Value<int> sessionsCompleted,
      Value<int> interruptionCount,
      Value<String> status,
    });

class $$FocusSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planTitle => $composableBuilder(
    column: $table.planTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get focusDurationActual => $composableBuilder(
    column: $table.focusDurationActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get breakDurationActual => $composableBuilder(
    column: $table.breakDurationActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionsCompleted => $composableBuilder(
    column: $table.sessionsCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interruptionCount => $composableBuilder(
    column: $table.interruptionCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planTitle => $composableBuilder(
    column: $table.planTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get focusDurationActual => $composableBuilder(
    column: $table.focusDurationActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get breakDurationActual => $composableBuilder(
    column: $table.breakDurationActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionsCompleted => $composableBuilder(
    column: $table.sessionsCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interruptionCount => $composableBuilder(
    column: $table.interruptionCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<int> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planTitle =>
      $composableBuilder(column: $table.planTitle, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<int> get focusDurationActual => $composableBuilder(
    column: $table.focusDurationActual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get breakDurationActual => $composableBuilder(
    column: $table.breakDurationActual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionsCompleted => $composableBuilder(
    column: $table.sessionsCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get interruptionCount => $composableBuilder(
    column: $table.interruptionCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$FocusSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusSessionsTable,
          FocusSession,
          $$FocusSessionsTableFilterComposer,
          $$FocusSessionsTableOrderingComposer,
          $$FocusSessionsTableAnnotationComposer,
          $$FocusSessionsTableCreateCompanionBuilder,
          $$FocusSessionsTableUpdateCompanionBuilder,
          (
            FocusSession,
            BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSession>,
          ),
          FocusSession,
          PrefetchHooks Function()
        > {
  $$FocusSessionsTableTableManager(_$AppDatabase db, $FocusSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> planId = const Value.absent(),
                Value<int?> locationId = const Value.absent(),
                Value<String> planTitle = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime?> endTime = const Value.absent(),
                Value<int> focusDurationActual = const Value.absent(),
                Value<int> breakDurationActual = const Value.absent(),
                Value<int> sessionsCompleted = const Value.absent(),
                Value<int> interruptionCount = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => FocusSessionsCompanion(
                id: id,
                planId: planId,
                locationId: locationId,
                planTitle: planTitle,
                category: category,
                startTime: startTime,
                endTime: endTime,
                focusDurationActual: focusDurationActual,
                breakDurationActual: breakDurationActual,
                sessionsCompleted: sessionsCompleted,
                interruptionCount: interruptionCount,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> planId = const Value.absent(),
                Value<int?> locationId = const Value.absent(),
                required String planTitle,
                Value<String> category = const Value.absent(),
                required DateTime startTime,
                Value<DateTime?> endTime = const Value.absent(),
                required int focusDurationActual,
                required int breakDurationActual,
                Value<int> sessionsCompleted = const Value.absent(),
                Value<int> interruptionCount = const Value.absent(),
                required String status,
              }) => FocusSessionsCompanion.insert(
                id: id,
                planId: planId,
                locationId: locationId,
                planTitle: planTitle,
                category: category,
                startTime: startTime,
                endTime: endTime,
                focusDurationActual: focusDurationActual,
                breakDurationActual: breakDurationActual,
                sessionsCompleted: sessionsCompleted,
                interruptionCount: interruptionCount,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusSessionsTable,
      FocusSession,
      $$FocusSessionsTableFilterComposer,
      $$FocusSessionsTableOrderingComposer,
      $$FocusSessionsTableAnnotationComposer,
      $$FocusSessionsTableCreateCompanionBuilder,
      $$FocusSessionsTableUpdateCompanionBuilder,
      (
        FocusSession,
        BaseReferences<_$AppDatabase, $FocusSessionsTable, FocusSession>,
      ),
      FocusSession,
      PrefetchHooks Function()
    >;
typedef $$FocusLocationsTableCreateCompanionBuilder =
    FocusLocationsCompanion Function({
      Value<int> id,
      required String name,
      required double latitude,
      required double longitude,
      Value<double> radius,
      Value<DateTime> createdAt,
    });
typedef $$FocusLocationsTableUpdateCompanionBuilder =
    FocusLocationsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> latitude,
      Value<double> longitude,
      Value<double> radius,
      Value<DateTime> createdAt,
    });

class $$FocusLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $FocusLocationsTable> {
  $$FocusLocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get radius => $composableBuilder(
    column: $table.radius,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusLocationsTable> {
  $$FocusLocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get radius => $composableBuilder(
    column: $table.radius,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusLocationsTable> {
  $$FocusLocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get radius =>
      $composableBuilder(column: $table.radius, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FocusLocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusLocationsTable,
          FocusLocation,
          $$FocusLocationsTableFilterComposer,
          $$FocusLocationsTableOrderingComposer,
          $$FocusLocationsTableAnnotationComposer,
          $$FocusLocationsTableCreateCompanionBuilder,
          $$FocusLocationsTableUpdateCompanionBuilder,
          (
            FocusLocation,
            BaseReferences<_$AppDatabase, $FocusLocationsTable, FocusLocation>,
          ),
          FocusLocation,
          PrefetchHooks Function()
        > {
  $$FocusLocationsTableTableManager(
    _$AppDatabase db,
    $FocusLocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusLocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusLocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusLocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<double> radius = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FocusLocationsCompanion(
                id: id,
                name: name,
                latitude: latitude,
                longitude: longitude,
                radius: radius,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double latitude,
                required double longitude,
                Value<double> radius = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FocusLocationsCompanion.insert(
                id: id,
                name: name,
                latitude: latitude,
                longitude: longitude,
                radius: radius,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusLocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusLocationsTable,
      FocusLocation,
      $$FocusLocationsTableFilterComposer,
      $$FocusLocationsTableOrderingComposer,
      $$FocusLocationsTableAnnotationComposer,
      $$FocusLocationsTableCreateCompanionBuilder,
      $$FocusLocationsTableUpdateCompanionBuilder,
      (
        FocusLocation,
        BaseReferences<_$AppDatabase, $FocusLocationsTable, FocusLocation>,
      ),
      FocusLocation,
      PrefetchHooks Function()
    >;
typedef $$FocusInterruptionsTableCreateCompanionBuilder =
    FocusInterruptionsCompanion Function({
      Value<int> id,
      required int sessionId,
      required DateTime occurredAt,
      required String reason,
      Value<int?> pausedDuration,
      Value<double?> distanceMeters,
    });
typedef $$FocusInterruptionsTableUpdateCompanionBuilder =
    FocusInterruptionsCompanion Function({
      Value<int> id,
      Value<int> sessionId,
      Value<DateTime> occurredAt,
      Value<String> reason,
      Value<int?> pausedDuration,
      Value<double?> distanceMeters,
    });

class $$FocusInterruptionsTableFilterComposer
    extends Composer<_$AppDatabase, $FocusInterruptionsTable> {
  $$FocusInterruptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pausedDuration => $composableBuilder(
    column: $table.pausedDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusInterruptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FocusInterruptionsTable> {
  $$FocusInterruptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pausedDuration => $composableBuilder(
    column: $table.pausedDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusInterruptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FocusInterruptionsTable> {
  $$FocusInterruptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<int> get pausedDuration => $composableBuilder(
    column: $table.pausedDuration,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );
}

class $$FocusInterruptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FocusInterruptionsTable,
          FocusInterruption,
          $$FocusInterruptionsTableFilterComposer,
          $$FocusInterruptionsTableOrderingComposer,
          $$FocusInterruptionsTableAnnotationComposer,
          $$FocusInterruptionsTableCreateCompanionBuilder,
          $$FocusInterruptionsTableUpdateCompanionBuilder,
          (
            FocusInterruption,
            BaseReferences<
              _$AppDatabase,
              $FocusInterruptionsTable,
              FocusInterruption
            >,
          ),
          FocusInterruption,
          PrefetchHooks Function()
        > {
  $$FocusInterruptionsTableTableManager(
    _$AppDatabase db,
    $FocusInterruptionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusInterruptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusInterruptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusInterruptionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<int?> pausedDuration = const Value.absent(),
                Value<double?> distanceMeters = const Value.absent(),
              }) => FocusInterruptionsCompanion(
                id: id,
                sessionId: sessionId,
                occurredAt: occurredAt,
                reason: reason,
                pausedDuration: pausedDuration,
                distanceMeters: distanceMeters,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sessionId,
                required DateTime occurredAt,
                required String reason,
                Value<int?> pausedDuration = const Value.absent(),
                Value<double?> distanceMeters = const Value.absent(),
              }) => FocusInterruptionsCompanion.insert(
                id: id,
                sessionId: sessionId,
                occurredAt: occurredAt,
                reason: reason,
                pausedDuration: pausedDuration,
                distanceMeters: distanceMeters,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusInterruptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FocusInterruptionsTable,
      FocusInterruption,
      $$FocusInterruptionsTableFilterComposer,
      $$FocusInterruptionsTableOrderingComposer,
      $$FocusInterruptionsTableAnnotationComposer,
      $$FocusInterruptionsTableCreateCompanionBuilder,
      $$FocusInterruptionsTableUpdateCompanionBuilder,
      (
        FocusInterruption,
        BaseReferences<
          _$AppDatabase,
          $FocusInterruptionsTable,
          FocusInterruption
        >,
      ),
      FocusInterruption,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      required String settingKey,
      required String settingValue,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> settingKey,
      Value<String> settingValue,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> settingKey = const Value.absent(),
                Value<String> settingValue = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                settingKey: settingKey,
                settingValue: settingValue,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String settingKey,
                required String settingValue,
              }) => AppSettingsCompanion.insert(
                id: id,
                settingKey: settingKey,
                settingValue: settingValue,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PomodoroPlansTableTableManager get pomodoroPlans =>
      $$PomodoroPlansTableTableManager(_db, _db.pomodoroPlans);
  $$FocusSessionsTableTableManager get focusSessions =>
      $$FocusSessionsTableTableManager(_db, _db.focusSessions);
  $$FocusLocationsTableTableManager get focusLocations =>
      $$FocusLocationsTableTableManager(_db, _db.focusLocations);
  $$FocusInterruptionsTableTableManager get focusInterruptions =>
      $$FocusInterruptionsTableTableManager(_db, _db.focusInterruptions);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
