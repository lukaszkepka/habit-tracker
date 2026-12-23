import 'package:flutter/material.dart';

import '../core/domain/habit_definition.dart';
import '../core/domain/habit_log.dart';
import '../core/domain/habit_progress.dart';
import '../core/domain/habits_repository.dart';
import '../core/logger.dart';
import '../create_habit/create_habit_flow.dart';
import '../ui/components/empty_state.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';
import 'activity_value_fields.dart';

/// Opens the record dialog (see docs/features/recording_activity.md) and,
/// after saving, shows a message with "Undo".
///
/// [initialHabitId] preselects a habit when it is active today.
Future<void> recordActivity(
  BuildContext context,
  HabitsRepository repository, {
  int? initialHabitId,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final result = await showDialog<_RecordResult>(
    context: context,
    builder: (context) => _RecordActivityDialog(
      repository: repository,
      initialHabitId: initialHabitId,
    ),
  );
  if (result == null || !messenger.mounted) return;

  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text('“${result.habitName}” logged'),
      duration: AppMotion.snackBar,
      // Snack bars with an action stay until dismissed by default.
      persist: false,
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () async {
          try {
            await repository.undoRecordedLog(result.recorded);
          } catch (e, stackTrace) {
            mainLogger.severe('Could not undo the log: $e', e, stackTrace);
            if (!messenger.mounted) return;
            messenger.showSnackBar(
              const SnackBar(content: Text('Could not undo. Try again.')),
            );
          }
        },
      ),
    ),
  );
}

class _RecordResult {
  const _RecordResult(this.habitName, this.recorded);

  final String habitName;
  final RecordedLog recorded;
}

class _RecordActivityDialog extends StatefulWidget {
  const _RecordActivityDialog({required this.repository, this.initialHabitId});

  final HabitsRepository repository;
  final int? initialHabitId;

  @override
  State<_RecordActivityDialog> createState() => _RecordActivityDialogState();
}

class _RecordActivityDialogState extends State<_RecordActivityDialog> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();

  late Stream<List<HabitDefinition>> _habits = widget.repository.watchHabits();
  Stream<List<HabitLog>>? _weekLogs;

  final DateTime _today = dateOnly(DateTime.now());
  late DateTime _date = _today;
  late int? _habitId = widget.initialHabitId;

  /// Entered value; null while the input is empty or invalid.
  int? _value;
  bool _saving = false;
  bool _saveFailed = false;

  @override
  void initState() {
    super.initState();
    _watchWeek();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _watchWeek() {
    final weekStart = weekStartOf(_date);
    _weekLogs = widget.repository.watchLogsBetween(
      weekStart,
      addDays(weekStart, 7),
    );
  }

  Future<void> _pickDate(
    List<HabitDefinition> habits,
    HabitDefinition? selected,
  ) async {
    final starts = selected == null
        ? habits.map((h) => dateOnly(h.startDate))
        : [dateOnly(selected.startDate)];
    var first = starts.reduce((a, b) => a.isBefore(b) ? a : b);
    if (first.isAfter(_date)) first = _date;

    // A selected habit stays valid: no days after its end can be picked.
    var last = _today;
    final end = selected?.endDate;
    if (end != null && dateOnly(end).isBefore(last)) last = dateOnly(end);

    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: first,
      lastDate: last,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _date = dateOnly(picked);
      _watchWeek();
    });
  }

  Future<void> _save(HabitDefinition habit) async {
    final value = _value;
    if (_saving || value == null) return;
    setState(() {
      _saving = true;
      _saveFailed = false;
    });

    final now = DateTime.now();
    final at = _date == dateOnly(now)
        ? now
        : DateTime(_date.year, _date.month, _date.day, 12);
    final noteText = _noteController.text.trim();
    final note = noteText.isEmpty ? null : noteText;

    try {
      final recorded = habit.goalType == GoalType.yesNo
          ? await widget.repository.replaceDayLogs(
              habit.id,
              at: at,
              value: value,
              note: note,
            )
          : RecordedLog(
              log: await widget.repository.addLog(
                habit.id,
                at: at,
                value: value,
                note: note,
              ),
            );
      if (!mounted) return;
      Navigator.of(context).pop(_RecordResult(habit.name, recorded));
    } catch (e, stackTrace) {
      mainLogger.severe('Could not save the log: $e', e, stackTrace);
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveFailed = true;
      });
    }
  }

  String _formatDate() {
    if (_date == _today) return 'Today';
    if (_date == addDays(_today, -1)) return 'Yesterday';
    final formatted = MaterialLocalizations.of(context).formatMediumDate(_date);
    return _date.year == _today.year ? formatted : '$formatted, ${_date.year}';
  }

  @override
  Widget build(BuildContext context) {
    // Dialog keeps itself centered in the space above the keyboard.
    return Dialog(
      insetPadding: const EdgeInsets.all(AppSpacing.l),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppLayout.maxContentWidth),
        child: StreamBuilder<List<HabitDefinition>>(
          stream: _habits,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return EmptyState.error(
                title: 'Could not load habits',
                message: '${snapshot.error}',
                onRetry: () =>
                    setState(() => _habits = widget.repository.watchHabits()),
              );
            }
            final habits = snapshot.data;
            if (habits == null) {
              return const SizedBox(
                height: AppSpacing.xxl * 4,
                width: double.infinity,
              );
            }
            if (habits.isEmpty) {
              return EmptyState(
                icon: AppIcons.habits,
                title: 'No habits yet',
                message: 'Create a habit to log your first activity.',
                actionLabel: 'Create habit',
                onAction: () => createHabit(context, widget.repository),
              );
            }
            return _form(habits);
          },
        ),
      ),
    );
  }

  Widget _form(List<HabitDefinition> habits) {
    final theme = Theme.of(context);
    final active = habits.where((h) => isInHabitRange(h, _date)).toList();
    final habit = active.where((h) => h.id == _habitId).firstOrNull;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Record activity', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.l),
            if (active.isEmpty)
              const _Hint('No habits are active on this date.')
            else
              DropdownButtonFormField<int>(
                // Rebuilt when the date changes the available habits.
                key: ValueKey(_date),
                initialValue: habit?.id,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Habit'),
                items: [
                  for (final h in active)
                    DropdownMenuItem(
                      value: h.id,
                      child: Text(h.name, overflow: TextOverflow.ellipsis),
                    ),
                ],
                validator: (id) => id == null ? 'Choose a habit' : null,
                onChanged: (id) => setState(() {
                  _habitId = id;
                  _value = null;
                }),
              ),
            const SizedBox(height: AppSpacing.s),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Date'),
              subtitle: Text(_formatDate()),
              trailing: const Icon(AppIcons.date),
              onTap: () => _pickDate(habits, habit),
            ),
            if (habit != null) ...[
              const SizedBox(height: AppSpacing.s),
              ActivityValueFields(
                // Input of one habit must not carry over to another.
                key: ValueKey(habit.id),
                habit: habit,
                onSaved: (value) => _value = value,
              ),
              _progress(habit),
            ],
            const SizedBox(height: AppSpacing.l),
            TextFormField(
              controller: _noteController,
              decoration: const InputDecoration(
                labelText: 'Note (optional)',
                alignLabelWithHint: true,
              ),
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),
            if (_saveFailed) ...[
              const SizedBox(height: AppSpacing.m),
              Semantics(
                liveRegion: true,
                child: Text(
                  'Could not save the activity. Try again.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: _saving
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: FilledButton(
                    onPressed: _saving || active.isEmpty
                        ? null
                        : () {
                            final form = _formKey.currentState!;
                            if (!form.validate() || habit == null) return;
                            form.save();
                            _save(habit);
                          },
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// What is already logged in the period, and whether the day counts.
  Widget _progress(HabitDefinition habit) {
    return StreamBuilder<List<HabitLog>>(
      stream: _weekLogs,
      builder: (context, snapshot) {
        final logs = snapshot.data;
        final hints = <String>[
          if (logs != null) ?_progressText(habit, logs),
          if (habit.period == HabitPeriod.daily &&
              !isScheduledDay(habit, _date))
            'This day is not scheduled, so it will not count to the goal.',
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final hint in hints) ...[
              const SizedBox(height: AppSpacing.s),
              _Hint(hint),
            ],
          ],
        );
      },
    );
  }

  String? _progressText(HabitDefinition habit, List<HabitLog> logs) {
    final week = HabitWeek(
      habit: habit,
      weekStart: weekStartOf(_date),
      logs: logs,
      today: _today,
    );
    final day = week.days[_date.weekday - 1];

    if (habit.goalType == GoalType.yesNo) {
      if (!day.hasLogs) return null;
      final answer = yesNoAnswerLabel(habit, day.total >= habit.goalTarget);
      return 'Already answered: $answer. Saving replaces this answer.';
    }

    final daily = habit.period == HabitPeriod.daily;
    final logged = daily ? day.total : week.progress.done;
    final unit = switch (habit.goalType) {
      GoalType.time => ' minutes',
      _ when habit.goalUnit?.isNotEmpty ?? false => ' ${habit.goalUnit}',
      _ => '',
    };
    final period = daily ? 'on this day' : 'in this week';
    return '$logged of ${habit.goalTarget}$unit logged $period';
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
