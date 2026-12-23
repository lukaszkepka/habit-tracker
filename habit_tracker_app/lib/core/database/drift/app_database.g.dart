// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $HabitDefinitionsTable extends HabitDefinitions
    with TableInfo<$HabitDefinitionsTable, HabitDefinitionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitDefinitionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<HabitPeriod, String> period =
      GeneratedColumn<String>(
        'period',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<HabitPeriod>($HabitDefinitionsTable.$converterperiod);
  @override
  late final GeneratedColumnWithTypeConverter<GoalType, String> goalType =
      GeneratedColumn<String>(
        'goal_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<GoalType>($HabitDefinitionsTable.$convertergoalType);
  static const VerificationMeta _goalTargetMeta = const VerificationMeta(
    'goalTarget',
  );
  @override
  late final GeneratedColumn<int> goalTarget = GeneratedColumn<int>(
    'goal_target',
    aliasedName,
    false,
    check: () => ComparableExpr(goalTarget).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalUnitMeta = const VerificationMeta(
    'goalUnit',
  );
  @override
  late final GeneratedColumn<String> goalUnit = GeneratedColumn<String>(
    'goal_unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yesNoDoMeta = const VerificationMeta(
    'yesNoDo',
  );
  @override
  late final GeneratedColumn<bool> yesNoDo = GeneratedColumn<bool>(
    'yes_no_do',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("yes_no_do" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<HabitTint, String> tint =
      GeneratedColumn<String>(
        'tint',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('teal'),
      ).withConverter<HabitTint>($HabitDefinitionsTable.$convertertint);
  @override
  late final GeneratedColumnWithTypeConverter<HabitIcon, String> icon =
      GeneratedColumn<String>(
        'icon',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('check'),
      ).withConverter<HabitIcon>($HabitDefinitionsTable.$convertericon);
  static const VerificationMeta _activeDaysMeta = const VerificationMeta(
    'activeDays',
  );
  @override
  late final GeneratedColumn<int> activeDays = GeneratedColumn<int>(
    'active_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0x7f),
  );
  static const VerificationMeta _notificationDaysMeta = const VerificationMeta(
    'notificationDays',
  );
  @override
  late final GeneratedColumn<int> notificationDays = GeneratedColumn<int>(
    'notification_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0x7f),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notificationTimeMinutesMeta =
      const VerificationMeta('notificationTimeMinutes');
  @override
  late final GeneratedColumn<int> notificationTimeMinutes =
      GeneratedColumn<int>(
        'notification_time_minutes',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastRecordedAtMeta = const VerificationMeta(
    'lastRecordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastRecordedAt =
      GeneratedColumn<DateTime>(
        'last_recorded_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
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
    description,
    period,
    goalType,
    goalTarget,
    goalUnit,
    yesNoDo,
    tint,
    icon,
    activeDays,
    notificationDays,
    startDate,
    endDate,
    notificationTimeMinutes,
    sortOrder,
    lastRecordedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_definitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitDefinitionRow> instance, {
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
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('goal_target')) {
      context.handle(
        _goalTargetMeta,
        goalTarget.isAcceptableOrUnknown(data['goal_target']!, _goalTargetMeta),
      );
    } else if (isInserting) {
      context.missing(_goalTargetMeta);
    }
    if (data.containsKey('goal_unit')) {
      context.handle(
        _goalUnitMeta,
        goalUnit.isAcceptableOrUnknown(data['goal_unit']!, _goalUnitMeta),
      );
    }
    if (data.containsKey('yes_no_do')) {
      context.handle(
        _yesNoDoMeta,
        yesNoDo.isAcceptableOrUnknown(data['yes_no_do']!, _yesNoDoMeta),
      );
    }
    if (data.containsKey('active_days')) {
      context.handle(
        _activeDaysMeta,
        activeDays.isAcceptableOrUnknown(data['active_days']!, _activeDaysMeta),
      );
    }
    if (data.containsKey('notification_days')) {
      context.handle(
        _notificationDaysMeta,
        notificationDays.isAcceptableOrUnknown(
          data['notification_days']!,
          _notificationDaysMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('notification_time_minutes')) {
      context.handle(
        _notificationTimeMinutesMeta,
        notificationTimeMinutes.isAcceptableOrUnknown(
          data['notification_time_minutes']!,
          _notificationTimeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('last_recorded_at')) {
      context.handle(
        _lastRecordedAtMeta,
        lastRecordedAt.isAcceptableOrUnknown(
          data['last_recorded_at']!,
          _lastRecordedAtMeta,
        ),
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
  HabitDefinitionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitDefinitionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      period: $HabitDefinitionsTable.$converterperiod.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}period'],
        )!,
      ),
      goalType: $HabitDefinitionsTable.$convertergoalType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}goal_type'],
        )!,
      ),
      goalTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_target'],
      )!,
      goalUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_unit'],
      ),
      yesNoDo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}yes_no_do'],
      )!,
      tint: $HabitDefinitionsTable.$convertertint.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tint'],
        )!,
      ),
      icon: $HabitDefinitionsTable.$convertericon.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}icon'],
        )!,
      ),
      activeDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_days'],
      )!,
      notificationDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_days'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      notificationTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_time_minutes'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      lastRecordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_recorded_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $HabitDefinitionsTable createAlias(String alias) {
    return $HabitDefinitionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<HabitPeriod, String, String> $converterperiod =
      const EnumNameConverter<HabitPeriod>(HabitPeriod.values);
  static JsonTypeConverter2<GoalType, String, String> $convertergoalType =
      const EnumNameConverter<GoalType>(GoalType.values);
  static JsonTypeConverter2<HabitTint, String, String> $convertertint =
      const EnumNameConverter<HabitTint>(HabitTint.values);
  static JsonTypeConverter2<HabitIcon, String, String> $convertericon =
      const EnumNameConverter<HabitIcon>(HabitIcon.values);
}

class HabitDefinitionRow extends DataClass
    implements Insertable<HabitDefinitionRow> {
  final int id;
  final String name;
  final String description;
  final HabitPeriod period;
  final GoalType goalType;

  /// Count, minutes or 1 (yes/no) depending on [goalType].
  final int goalTarget;
  final String? goalUnit;

  /// Yes/no goals: true = "do it", false = "don't do it".
  final bool yesNoDo;
  final HabitTint tint;
  final HabitIcon icon;

  /// Weekday bitmask (bit 0 = Monday ... bit 6 = Sunday).
  final int activeDays;

  /// Weekday bitmask for reminders, same encoding as [activeDays].
  final int notificationDays;
  final DateTime startDate;
  final DateTime? endDate;

  /// Minutes since midnight for the reminder; null = no notification.
  final int? notificationTimeMinutes;

  /// Position in the user-ordered habit list.
  final int sortOrder;

  /// Most recent log date for this habit. Updated when logging occurs.
  final DateTime? lastRecordedAt;
  final DateTime createdAt;
  const HabitDefinitionRow({
    required this.id,
    required this.name,
    required this.description,
    required this.period,
    required this.goalType,
    required this.goalTarget,
    this.goalUnit,
    required this.yesNoDo,
    required this.tint,
    required this.icon,
    required this.activeDays,
    required this.notificationDays,
    required this.startDate,
    this.endDate,
    this.notificationTimeMinutes,
    required this.sortOrder,
    this.lastRecordedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    {
      map['period'] = Variable<String>(
        $HabitDefinitionsTable.$converterperiod.toSql(period),
      );
    }
    {
      map['goal_type'] = Variable<String>(
        $HabitDefinitionsTable.$convertergoalType.toSql(goalType),
      );
    }
    map['goal_target'] = Variable<int>(goalTarget);
    if (!nullToAbsent || goalUnit != null) {
      map['goal_unit'] = Variable<String>(goalUnit);
    }
    map['yes_no_do'] = Variable<bool>(yesNoDo);
    {
      map['tint'] = Variable<String>(
        $HabitDefinitionsTable.$convertertint.toSql(tint),
      );
    }
    {
      map['icon'] = Variable<String>(
        $HabitDefinitionsTable.$convertericon.toSql(icon),
      );
    }
    map['active_days'] = Variable<int>(activeDays);
    map['notification_days'] = Variable<int>(notificationDays);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    if (!nullToAbsent || notificationTimeMinutes != null) {
      map['notification_time_minutes'] = Variable<int>(notificationTimeMinutes);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || lastRecordedAt != null) {
      map['last_recorded_at'] = Variable<DateTime>(lastRecordedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  HabitDefinitionsCompanion toCompanion(bool nullToAbsent) {
    return HabitDefinitionsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      period: Value(period),
      goalType: Value(goalType),
      goalTarget: Value(goalTarget),
      goalUnit: goalUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(goalUnit),
      yesNoDo: Value(yesNoDo),
      tint: Value(tint),
      icon: Value(icon),
      activeDays: Value(activeDays),
      notificationDays: Value(notificationDays),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      notificationTimeMinutes: notificationTimeMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(notificationTimeMinutes),
      sortOrder: Value(sortOrder),
      lastRecordedAt: lastRecordedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRecordedAt),
      createdAt: Value(createdAt),
    );
  }

  factory HabitDefinitionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitDefinitionRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      period: $HabitDefinitionsTable.$converterperiod.fromJson(
        serializer.fromJson<String>(json['period']),
      ),
      goalType: $HabitDefinitionsTable.$convertergoalType.fromJson(
        serializer.fromJson<String>(json['goalType']),
      ),
      goalTarget: serializer.fromJson<int>(json['goalTarget']),
      goalUnit: serializer.fromJson<String?>(json['goalUnit']),
      yesNoDo: serializer.fromJson<bool>(json['yesNoDo']),
      tint: $HabitDefinitionsTable.$convertertint.fromJson(
        serializer.fromJson<String>(json['tint']),
      ),
      icon: $HabitDefinitionsTable.$convertericon.fromJson(
        serializer.fromJson<String>(json['icon']),
      ),
      activeDays: serializer.fromJson<int>(json['activeDays']),
      notificationDays: serializer.fromJson<int>(json['notificationDays']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      notificationTimeMinutes: serializer.fromJson<int?>(
        json['notificationTimeMinutes'],
      ),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      lastRecordedAt: serializer.fromJson<DateTime?>(json['lastRecordedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'period': serializer.toJson<String>(
        $HabitDefinitionsTable.$converterperiod.toJson(period),
      ),
      'goalType': serializer.toJson<String>(
        $HabitDefinitionsTable.$convertergoalType.toJson(goalType),
      ),
      'goalTarget': serializer.toJson<int>(goalTarget),
      'goalUnit': serializer.toJson<String?>(goalUnit),
      'yesNoDo': serializer.toJson<bool>(yesNoDo),
      'tint': serializer.toJson<String>(
        $HabitDefinitionsTable.$convertertint.toJson(tint),
      ),
      'icon': serializer.toJson<String>(
        $HabitDefinitionsTable.$convertericon.toJson(icon),
      ),
      'activeDays': serializer.toJson<int>(activeDays),
      'notificationDays': serializer.toJson<int>(notificationDays),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'notificationTimeMinutes': serializer.toJson<int?>(
        notificationTimeMinutes,
      ),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'lastRecordedAt': serializer.toJson<DateTime?>(lastRecordedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  HabitDefinitionRow copyWith({
    int? id,
    String? name,
    String? description,
    HabitPeriod? period,
    GoalType? goalType,
    int? goalTarget,
    Value<String?> goalUnit = const Value.absent(),
    bool? yesNoDo,
    HabitTint? tint,
    HabitIcon? icon,
    int? activeDays,
    int? notificationDays,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    Value<int?> notificationTimeMinutes = const Value.absent(),
    int? sortOrder,
    Value<DateTime?> lastRecordedAt = const Value.absent(),
    DateTime? createdAt,
  }) => HabitDefinitionRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    period: period ?? this.period,
    goalType: goalType ?? this.goalType,
    goalTarget: goalTarget ?? this.goalTarget,
    goalUnit: goalUnit.present ? goalUnit.value : this.goalUnit,
    yesNoDo: yesNoDo ?? this.yesNoDo,
    tint: tint ?? this.tint,
    icon: icon ?? this.icon,
    activeDays: activeDays ?? this.activeDays,
    notificationDays: notificationDays ?? this.notificationDays,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    notificationTimeMinutes: notificationTimeMinutes.present
        ? notificationTimeMinutes.value
        : this.notificationTimeMinutes,
    sortOrder: sortOrder ?? this.sortOrder,
    lastRecordedAt: lastRecordedAt.present
        ? lastRecordedAt.value
        : this.lastRecordedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  HabitDefinitionRow copyWithCompanion(HabitDefinitionsCompanion data) {
    return HabitDefinitionRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      period: data.period.present ? data.period.value : this.period,
      goalType: data.goalType.present ? data.goalType.value : this.goalType,
      goalTarget: data.goalTarget.present
          ? data.goalTarget.value
          : this.goalTarget,
      goalUnit: data.goalUnit.present ? data.goalUnit.value : this.goalUnit,
      yesNoDo: data.yesNoDo.present ? data.yesNoDo.value : this.yesNoDo,
      tint: data.tint.present ? data.tint.value : this.tint,
      icon: data.icon.present ? data.icon.value : this.icon,
      activeDays: data.activeDays.present
          ? data.activeDays.value
          : this.activeDays,
      notificationDays: data.notificationDays.present
          ? data.notificationDays.value
          : this.notificationDays,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      notificationTimeMinutes: data.notificationTimeMinutes.present
          ? data.notificationTimeMinutes.value
          : this.notificationTimeMinutes,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      lastRecordedAt: data.lastRecordedAt.present
          ? data.lastRecordedAt.value
          : this.lastRecordedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitDefinitionRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('period: $period, ')
          ..write('goalType: $goalType, ')
          ..write('goalTarget: $goalTarget, ')
          ..write('goalUnit: $goalUnit, ')
          ..write('yesNoDo: $yesNoDo, ')
          ..write('tint: $tint, ')
          ..write('icon: $icon, ')
          ..write('activeDays: $activeDays, ')
          ..write('notificationDays: $notificationDays, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notificationTimeMinutes: $notificationTimeMinutes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('lastRecordedAt: $lastRecordedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    period,
    goalType,
    goalTarget,
    goalUnit,
    yesNoDo,
    tint,
    icon,
    activeDays,
    notificationDays,
    startDate,
    endDate,
    notificationTimeMinutes,
    sortOrder,
    lastRecordedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitDefinitionRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.period == this.period &&
          other.goalType == this.goalType &&
          other.goalTarget == this.goalTarget &&
          other.goalUnit == this.goalUnit &&
          other.yesNoDo == this.yesNoDo &&
          other.tint == this.tint &&
          other.icon == this.icon &&
          other.activeDays == this.activeDays &&
          other.notificationDays == this.notificationDays &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.notificationTimeMinutes == this.notificationTimeMinutes &&
          other.sortOrder == this.sortOrder &&
          other.lastRecordedAt == this.lastRecordedAt &&
          other.createdAt == this.createdAt);
}

class HabitDefinitionsCompanion extends UpdateCompanion<HabitDefinitionRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<HabitPeriod> period;
  final Value<GoalType> goalType;
  final Value<int> goalTarget;
  final Value<String?> goalUnit;
  final Value<bool> yesNoDo;
  final Value<HabitTint> tint;
  final Value<HabitIcon> icon;
  final Value<int> activeDays;
  final Value<int> notificationDays;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<int?> notificationTimeMinutes;
  final Value<int> sortOrder;
  final Value<DateTime?> lastRecordedAt;
  final Value<DateTime> createdAt;
  const HabitDefinitionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.period = const Value.absent(),
    this.goalType = const Value.absent(),
    this.goalTarget = const Value.absent(),
    this.goalUnit = const Value.absent(),
    this.yesNoDo = const Value.absent(),
    this.tint = const Value.absent(),
    this.icon = const Value.absent(),
    this.activeDays = const Value.absent(),
    this.notificationDays = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.notificationTimeMinutes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.lastRecordedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  HabitDefinitionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required HabitPeriod period,
    required GoalType goalType,
    required int goalTarget,
    this.goalUnit = const Value.absent(),
    this.yesNoDo = const Value.absent(),
    this.tint = const Value.absent(),
    this.icon = const Value.absent(),
    this.activeDays = const Value.absent(),
    this.notificationDays = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.notificationTimeMinutes = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.lastRecordedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       period = Value(period),
       goalType = Value(goalType),
       goalTarget = Value(goalTarget);
  static Insertable<HabitDefinitionRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? period,
    Expression<String>? goalType,
    Expression<int>? goalTarget,
    Expression<String>? goalUnit,
    Expression<bool>? yesNoDo,
    Expression<String>? tint,
    Expression<String>? icon,
    Expression<int>? activeDays,
    Expression<int>? notificationDays,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<int>? notificationTimeMinutes,
    Expression<int>? sortOrder,
    Expression<DateTime>? lastRecordedAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (period != null) 'period': period,
      if (goalType != null) 'goal_type': goalType,
      if (goalTarget != null) 'goal_target': goalTarget,
      if (goalUnit != null) 'goal_unit': goalUnit,
      if (yesNoDo != null) 'yes_no_do': yesNoDo,
      if (tint != null) 'tint': tint,
      if (icon != null) 'icon': icon,
      if (activeDays != null) 'active_days': activeDays,
      if (notificationDays != null) 'notification_days': notificationDays,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (notificationTimeMinutes != null)
        'notification_time_minutes': notificationTimeMinutes,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (lastRecordedAt != null) 'last_recorded_at': lastRecordedAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  HabitDefinitionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? description,
    Value<HabitPeriod>? period,
    Value<GoalType>? goalType,
    Value<int>? goalTarget,
    Value<String?>? goalUnit,
    Value<bool>? yesNoDo,
    Value<HabitTint>? tint,
    Value<HabitIcon>? icon,
    Value<int>? activeDays,
    Value<int>? notificationDays,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<int?>? notificationTimeMinutes,
    Value<int>? sortOrder,
    Value<DateTime?>? lastRecordedAt,
    Value<DateTime>? createdAt,
  }) {
    return HabitDefinitionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      period: period ?? this.period,
      goalType: goalType ?? this.goalType,
      goalTarget: goalTarget ?? this.goalTarget,
      goalUnit: goalUnit ?? this.goalUnit,
      yesNoDo: yesNoDo ?? this.yesNoDo,
      tint: tint ?? this.tint,
      icon: icon ?? this.icon,
      activeDays: activeDays ?? this.activeDays,
      notificationDays: notificationDays ?? this.notificationDays,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      notificationTimeMinutes:
          notificationTimeMinutes ?? this.notificationTimeMinutes,
      sortOrder: sortOrder ?? this.sortOrder,
      lastRecordedAt: lastRecordedAt ?? this.lastRecordedAt,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(
        $HabitDefinitionsTable.$converterperiod.toSql(period.value),
      );
    }
    if (goalType.present) {
      map['goal_type'] = Variable<String>(
        $HabitDefinitionsTable.$convertergoalType.toSql(goalType.value),
      );
    }
    if (goalTarget.present) {
      map['goal_target'] = Variable<int>(goalTarget.value);
    }
    if (goalUnit.present) {
      map['goal_unit'] = Variable<String>(goalUnit.value);
    }
    if (yesNoDo.present) {
      map['yes_no_do'] = Variable<bool>(yesNoDo.value);
    }
    if (tint.present) {
      map['tint'] = Variable<String>(
        $HabitDefinitionsTable.$convertertint.toSql(tint.value),
      );
    }
    if (icon.present) {
      map['icon'] = Variable<String>(
        $HabitDefinitionsTable.$convertericon.toSql(icon.value),
      );
    }
    if (activeDays.present) {
      map['active_days'] = Variable<int>(activeDays.value);
    }
    if (notificationDays.present) {
      map['notification_days'] = Variable<int>(notificationDays.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (notificationTimeMinutes.present) {
      map['notification_time_minutes'] = Variable<int>(
        notificationTimeMinutes.value,
      );
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (lastRecordedAt.present) {
      map['last_recorded_at'] = Variable<DateTime>(lastRecordedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitDefinitionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('period: $period, ')
          ..write('goalType: $goalType, ')
          ..write('goalTarget: $goalTarget, ')
          ..write('goalUnit: $goalUnit, ')
          ..write('yesNoDo: $yesNoDo, ')
          ..write('tint: $tint, ')
          ..write('icon: $icon, ')
          ..write('activeDays: $activeDays, ')
          ..write('notificationDays: $notificationDays, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notificationTimeMinutes: $notificationTimeMinutes, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('lastRecordedAt: $lastRecordedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HabitLogsTable extends HabitLogs
    with TableInfo<$HabitLogsTable, HabitLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _habitDefinitionIdMeta = const VerificationMeta(
    'habitDefinitionId',
  );
  @override
  late final GeneratedColumn<int> habitDefinitionId = GeneratedColumn<int>(
    'habit_definition_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES habit_definitions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    habitDefinitionId,
    loggedAt,
    value,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('habit_definition_id')) {
      context.handle(
        _habitDefinitionIdMeta,
        habitDefinitionId.isAcceptableOrUnknown(
          data['habit_definition_id']!,
          _habitDefinitionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_habitDefinitionIdMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      habitDefinitionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}habit_definition_id'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $HabitLogsTable createAlias(String alias) {
    return $HabitLogsTable(attachedDatabase, alias);
  }
}

class HabitLogRow extends DataClass implements Insertable<HabitLogRow> {
  final int id;
  final int habitDefinitionId;
  final DateTime loggedAt;

  /// Count, minutes, or 1/0 for yes/no goals.
  final int? value;
  final String? note;
  const HabitLogRow({
    required this.id,
    required this.habitDefinitionId,
    required this.loggedAt,
    this.value,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['habit_definition_id'] = Variable<int>(habitDefinitionId);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<int>(value);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  HabitLogsCompanion toCompanion(bool nullToAbsent) {
    return HabitLogsCompanion(
      id: Value(id),
      habitDefinitionId: Value(habitDefinitionId),
      loggedAt: Value(loggedAt),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory HabitLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitLogRow(
      id: serializer.fromJson<int>(json['id']),
      habitDefinitionId: serializer.fromJson<int>(json['habitDefinitionId']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      value: serializer.fromJson<int?>(json['value']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'habitDefinitionId': serializer.toJson<int>(habitDefinitionId),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'value': serializer.toJson<int?>(value),
      'note': serializer.toJson<String?>(note),
    };
  }

  HabitLogRow copyWith({
    int? id,
    int? habitDefinitionId,
    DateTime? loggedAt,
    Value<int?> value = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => HabitLogRow(
    id: id ?? this.id,
    habitDefinitionId: habitDefinitionId ?? this.habitDefinitionId,
    loggedAt: loggedAt ?? this.loggedAt,
    value: value.present ? value.value : this.value,
    note: note.present ? note.value : this.note,
  );
  HabitLogRow copyWithCompanion(HabitLogsCompanion data) {
    return HabitLogRow(
      id: data.id.present ? data.id.value : this.id,
      habitDefinitionId: data.habitDefinitionId.present
          ? data.habitDefinitionId.value
          : this.habitDefinitionId,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      value: data.value.present ? data.value.value : this.value,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitLogRow(')
          ..write('id: $id, ')
          ..write('habitDefinitionId: $habitDefinitionId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('value: $value, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, habitDefinitionId, loggedAt, value, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitLogRow &&
          other.id == this.id &&
          other.habitDefinitionId == this.habitDefinitionId &&
          other.loggedAt == this.loggedAt &&
          other.value == this.value &&
          other.note == this.note);
}

class HabitLogsCompanion extends UpdateCompanion<HabitLogRow> {
  final Value<int> id;
  final Value<int> habitDefinitionId;
  final Value<DateTime> loggedAt;
  final Value<int?> value;
  final Value<String?> note;
  const HabitLogsCompanion({
    this.id = const Value.absent(),
    this.habitDefinitionId = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.value = const Value.absent(),
    this.note = const Value.absent(),
  });
  HabitLogsCompanion.insert({
    this.id = const Value.absent(),
    required int habitDefinitionId,
    this.loggedAt = const Value.absent(),
    this.value = const Value.absent(),
    this.note = const Value.absent(),
  }) : habitDefinitionId = Value(habitDefinitionId);
  static Insertable<HabitLogRow> custom({
    Expression<int>? id,
    Expression<int>? habitDefinitionId,
    Expression<DateTime>? loggedAt,
    Expression<int>? value,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (habitDefinitionId != null) 'habit_definition_id': habitDefinitionId,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (value != null) 'value': value,
      if (note != null) 'note': note,
    });
  }

  HabitLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? habitDefinitionId,
    Value<DateTime>? loggedAt,
    Value<int?>? value,
    Value<String?>? note,
  }) {
    return HabitLogsCompanion(
      id: id ?? this.id,
      habitDefinitionId: habitDefinitionId ?? this.habitDefinitionId,
      loggedAt: loggedAt ?? this.loggedAt,
      value: value ?? this.value,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (habitDefinitionId.present) {
      map['habit_definition_id'] = Variable<int>(habitDefinitionId.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitLogsCompanion(')
          ..write('id: $id, ')
          ..write('habitDefinitionId: $habitDefinitionId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('value: $value, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String value;
  const AppSettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSettingRow copyWith({String? key, String? value}) =>
      AppSettingRow(key: key ?? this.key, value: value ?? this.value);
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HabitDefinitionsTable habitDefinitions = $HabitDefinitionsTable(
    this,
  );
  late final $HabitLogsTable habitLogs = $HabitLogsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    habitDefinitions,
    habitLogs,
    appSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'habit_definitions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('habit_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$HabitDefinitionsTableCreateCompanionBuilder =
    HabitDefinitionsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> description,
      required HabitPeriod period,
      required GoalType goalType,
      required int goalTarget,
      Value<String?> goalUnit,
      Value<bool> yesNoDo,
      Value<HabitTint> tint,
      Value<HabitIcon> icon,
      Value<int> activeDays,
      Value<int> notificationDays,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<int?> notificationTimeMinutes,
      Value<int> sortOrder,
      Value<DateTime?> lastRecordedAt,
      Value<DateTime> createdAt,
    });
typedef $$HabitDefinitionsTableUpdateCompanionBuilder =
    HabitDefinitionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> description,
      Value<HabitPeriod> period,
      Value<GoalType> goalType,
      Value<int> goalTarget,
      Value<String?> goalUnit,
      Value<bool> yesNoDo,
      Value<HabitTint> tint,
      Value<HabitIcon> icon,
      Value<int> activeDays,
      Value<int> notificationDays,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<int?> notificationTimeMinutes,
      Value<int> sortOrder,
      Value<DateTime?> lastRecordedAt,
      Value<DateTime> createdAt,
    });

final class $$HabitDefinitionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HabitDefinitionsTable,
          HabitDefinitionRow
        > {
  $$HabitDefinitionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$HabitLogsTable, List<HabitLogRow>>
  _habitLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.habitLogs,
    aliasName: $_aliasNameGenerator(
      db.habitDefinitions.id,
      db.habitLogs.habitDefinitionId,
    ),
  );

  $$HabitLogsTableProcessedTableManager get habitLogsRefs {
    final manager = $$HabitLogsTableTableManager(
      $_db,
      $_db.habitLogs,
    ).filter((f) => f.habitDefinitionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_habitLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HabitDefinitionsTableFilterComposer
    extends Composer<_$AppDatabase, $HabitDefinitionsTable> {
  $$HabitDefinitionsTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<HabitPeriod, HabitPeriod, String> get period =>
      $composableBuilder(
        column: $table.period,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<GoalType, GoalType, String> get goalType =>
      $composableBuilder(
        column: $table.goalType,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get goalTarget => $composableBuilder(
    column: $table.goalTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalUnit => $composableBuilder(
    column: $table.goalUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get yesNoDo => $composableBuilder(
    column: $table.yesNoDo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<HabitTint, HabitTint, String> get tint =>
      $composableBuilder(
        column: $table.tint,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<HabitIcon, HabitIcon, String> get icon =>
      $composableBuilder(
        column: $table.icon,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get activeDays => $composableBuilder(
    column: $table.activeDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationDays => $composableBuilder(
    column: $table.notificationDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationTimeMinutes => $composableBuilder(
    column: $table.notificationTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastRecordedAt => $composableBuilder(
    column: $table.lastRecordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> habitLogsRefs(
    Expression<bool> Function($$HabitLogsTableFilterComposer f) f,
  ) {
    final $$HabitLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.habitLogs,
      getReferencedColumn: (t) => t.habitDefinitionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitLogsTableFilterComposer(
            $db: $db,
            $table: $db.habitLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HabitDefinitionsTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitDefinitionsTable> {
  $$HabitDefinitionsTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalType => $composableBuilder(
    column: $table.goalType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goalTarget => $composableBuilder(
    column: $table.goalTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalUnit => $composableBuilder(
    column: $table.goalUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get yesNoDo => $composableBuilder(
    column: $table.yesNoDo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tint => $composableBuilder(
    column: $table.tint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeDays => $composableBuilder(
    column: $table.activeDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationDays => $composableBuilder(
    column: $table.notificationDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationTimeMinutes => $composableBuilder(
    column: $table.notificationTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastRecordedAt => $composableBuilder(
    column: $table.lastRecordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HabitDefinitionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitDefinitionsTable> {
  $$HabitDefinitionsTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<HabitPeriod, String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GoalType, String> get goalType =>
      $composableBuilder(column: $table.goalType, builder: (column) => column);

  GeneratedColumn<int> get goalTarget => $composableBuilder(
    column: $table.goalTarget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goalUnit =>
      $composableBuilder(column: $table.goalUnit, builder: (column) => column);

  GeneratedColumn<bool> get yesNoDo =>
      $composableBuilder(column: $table.yesNoDo, builder: (column) => column);

  GeneratedColumnWithTypeConverter<HabitTint, String> get tint =>
      $composableBuilder(column: $table.tint, builder: (column) => column);

  GeneratedColumnWithTypeConverter<HabitIcon, String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get activeDays => $composableBuilder(
    column: $table.activeDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notificationDays => $composableBuilder(
    column: $table.notificationDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get notificationTimeMinutes => $composableBuilder(
    column: $table.notificationTimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get lastRecordedAt => $composableBuilder(
    column: $table.lastRecordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> habitLogsRefs<T extends Object>(
    Expression<T> Function($$HabitLogsTableAnnotationComposer a) f,
  ) {
    final $$HabitLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.habitLogs,
      getReferencedColumn: (t) => t.habitDefinitionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.habitLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HabitDefinitionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HabitDefinitionsTable,
          HabitDefinitionRow,
          $$HabitDefinitionsTableFilterComposer,
          $$HabitDefinitionsTableOrderingComposer,
          $$HabitDefinitionsTableAnnotationComposer,
          $$HabitDefinitionsTableCreateCompanionBuilder,
          $$HabitDefinitionsTableUpdateCompanionBuilder,
          (HabitDefinitionRow, $$HabitDefinitionsTableReferences),
          HabitDefinitionRow,
          PrefetchHooks Function({bool habitLogsRefs})
        > {
  $$HabitDefinitionsTableTableManager(
    _$AppDatabase db,
    $HabitDefinitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitDefinitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitDefinitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitDefinitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<HabitPeriod> period = const Value.absent(),
                Value<GoalType> goalType = const Value.absent(),
                Value<int> goalTarget = const Value.absent(),
                Value<String?> goalUnit = const Value.absent(),
                Value<bool> yesNoDo = const Value.absent(),
                Value<HabitTint> tint = const Value.absent(),
                Value<HabitIcon> icon = const Value.absent(),
                Value<int> activeDays = const Value.absent(),
                Value<int> notificationDays = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<int?> notificationTimeMinutes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> lastRecordedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => HabitDefinitionsCompanion(
                id: id,
                name: name,
                description: description,
                period: period,
                goalType: goalType,
                goalTarget: goalTarget,
                goalUnit: goalUnit,
                yesNoDo: yesNoDo,
                tint: tint,
                icon: icon,
                activeDays: activeDays,
                notificationDays: notificationDays,
                startDate: startDate,
                endDate: endDate,
                notificationTimeMinutes: notificationTimeMinutes,
                sortOrder: sortOrder,
                lastRecordedAt: lastRecordedAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> description = const Value.absent(),
                required HabitPeriod period,
                required GoalType goalType,
                required int goalTarget,
                Value<String?> goalUnit = const Value.absent(),
                Value<bool> yesNoDo = const Value.absent(),
                Value<HabitTint> tint = const Value.absent(),
                Value<HabitIcon> icon = const Value.absent(),
                Value<int> activeDays = const Value.absent(),
                Value<int> notificationDays = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<int?> notificationTimeMinutes = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> lastRecordedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => HabitDefinitionsCompanion.insert(
                id: id,
                name: name,
                description: description,
                period: period,
                goalType: goalType,
                goalTarget: goalTarget,
                goalUnit: goalUnit,
                yesNoDo: yesNoDo,
                tint: tint,
                icon: icon,
                activeDays: activeDays,
                notificationDays: notificationDays,
                startDate: startDate,
                endDate: endDate,
                notificationTimeMinutes: notificationTimeMinutes,
                sortOrder: sortOrder,
                lastRecordedAt: lastRecordedAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HabitDefinitionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (habitLogsRefs) db.habitLogs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (habitLogsRefs)
                    await $_getPrefetchedData<
                      HabitDefinitionRow,
                      $HabitDefinitionsTable,
                      HabitLogRow
                    >(
                      currentTable: table,
                      referencedTable: $$HabitDefinitionsTableReferences
                          ._habitLogsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$HabitDefinitionsTableReferences(
                            db,
                            table,
                            p0,
                          ).habitLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.habitDefinitionId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$HabitDefinitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HabitDefinitionsTable,
      HabitDefinitionRow,
      $$HabitDefinitionsTableFilterComposer,
      $$HabitDefinitionsTableOrderingComposer,
      $$HabitDefinitionsTableAnnotationComposer,
      $$HabitDefinitionsTableCreateCompanionBuilder,
      $$HabitDefinitionsTableUpdateCompanionBuilder,
      (HabitDefinitionRow, $$HabitDefinitionsTableReferences),
      HabitDefinitionRow,
      PrefetchHooks Function({bool habitLogsRefs})
    >;
typedef $$HabitLogsTableCreateCompanionBuilder =
    HabitLogsCompanion Function({
      Value<int> id,
      required int habitDefinitionId,
      Value<DateTime> loggedAt,
      Value<int?> value,
      Value<String?> note,
    });
typedef $$HabitLogsTableUpdateCompanionBuilder =
    HabitLogsCompanion Function({
      Value<int> id,
      Value<int> habitDefinitionId,
      Value<DateTime> loggedAt,
      Value<int?> value,
      Value<String?> note,
    });

final class $$HabitLogsTableReferences
    extends BaseReferences<_$AppDatabase, $HabitLogsTable, HabitLogRow> {
  $$HabitLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HabitDefinitionsTable _habitDefinitionIdTable(_$AppDatabase db) =>
      db.habitDefinitions.createAlias(
        $_aliasNameGenerator(
          db.habitLogs.habitDefinitionId,
          db.habitDefinitions.id,
        ),
      );

  $$HabitDefinitionsTableProcessedTableManager get habitDefinitionId {
    final $_column = $_itemColumn<int>('habit_definition_id')!;

    final manager = $$HabitDefinitionsTableTableManager(
      $_db,
      $_db.habitDefinitions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_habitDefinitionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HabitLogsTableFilterComposer
    extends Composer<_$AppDatabase, $HabitLogsTable> {
  $$HabitLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$HabitDefinitionsTableFilterComposer get habitDefinitionId {
    final $$HabitDefinitionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitDefinitionId,
      referencedTable: $db.habitDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitDefinitionsTableFilterComposer(
            $db: $db,
            $table: $db.habitDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $HabitLogsTable> {
  $$HabitLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$HabitDefinitionsTableOrderingComposer get habitDefinitionId {
    final $$HabitDefinitionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitDefinitionId,
      referencedTable: $db.habitDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitDefinitionsTableOrderingComposer(
            $db: $db,
            $table: $db.habitDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HabitLogsTable> {
  $$HabitLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$HabitDefinitionsTableAnnotationComposer get habitDefinitionId {
    final $$HabitDefinitionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitDefinitionId,
      referencedTable: $db.habitDefinitions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitDefinitionsTableAnnotationComposer(
            $db: $db,
            $table: $db.habitDefinitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HabitLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HabitLogsTable,
          HabitLogRow,
          $$HabitLogsTableFilterComposer,
          $$HabitLogsTableOrderingComposer,
          $$HabitLogsTableAnnotationComposer,
          $$HabitLogsTableCreateCompanionBuilder,
          $$HabitLogsTableUpdateCompanionBuilder,
          (HabitLogRow, $$HabitLogsTableReferences),
          HabitLogRow,
          PrefetchHooks Function({bool habitDefinitionId})
        > {
  $$HabitLogsTableTableManager(_$AppDatabase db, $HabitLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> habitDefinitionId = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int?> value = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => HabitLogsCompanion(
                id: id,
                habitDefinitionId: habitDefinitionId,
                loggedAt: loggedAt,
                value: value,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int habitDefinitionId,
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int?> value = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => HabitLogsCompanion.insert(
                id: id,
                habitDefinitionId: habitDefinitionId,
                loggedAt: loggedAt,
                value: value,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HabitLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitDefinitionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic
                    >
                  >(state) {
                    if (habitDefinitionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.habitDefinitionId,
                                referencedTable: $$HabitLogsTableReferences
                                    ._habitDefinitionIdTable(db),
                                referencedColumn: $$HabitLogsTableReferences
                                    ._habitDefinitionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HabitLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HabitLogsTable,
      HabitLogRow,
      $$HabitLogsTableFilterComposer,
      $$HabitLogsTableOrderingComposer,
      $$HabitLogsTableAnnotationComposer,
      $$HabitLogsTableCreateCompanionBuilder,
      $$HabitLogsTableUpdateCompanionBuilder,
      (HabitLogRow, $$HabitLogsTableReferences),
      HabitLogRow,
      PrefetchHooks Function({bool habitDefinitionId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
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
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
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
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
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
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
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
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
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
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HabitDefinitionsTableTableManager get habitDefinitions =>
      $$HabitDefinitionsTableTableManager(_db, _db.habitDefinitions);
  $$HabitLogsTableTableManager get habitLogs =>
      $$HabitLogsTableTableManager(_db, _db.habitLogs);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
