import 'package:flutter/material.dart';

import '../create_habit/create_habit_flow.dart';
import '../core/domain/habits_repository.dart';
import '../record_activity/record_activity_dialog.dart';
import '../ui/components/app_fab.dart';
import '../ui/components/empty_state.dart';
import '../ui/components/habit_tile.dart';
import '../ui/components/skeleton_list.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';
import '../ui/theme/habit_tints.dart';
import 'active_habit.dart';
import 'delete_habit_flow.dart';

/// DD-MM-YYYY, e.g. "01-12-2026".
String _formatCalendarDate(DateTime d) {
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$day-$m-$y';
}

const _numberWords = [
  'two',
  'three',
  'four',
  'five',
  'six',
  'seven',
  'eight',
  'nine',
  'ten',
];

/// How long ago [date] was in calendar days: "never", "today", "yesterday",
/// "two days ago", "11 days ago".
String _formatLastRecord(DateTime? date, DateTime now) {
  if (date == null) return 'never';
  // UTC, as a local day can have 23 or 25 hours around DST changes.
  final days = DateTime.utc(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime.utc(date.year, date.month, date.day)).inDays;
  if (days <= 0) return 'today';
  if (days == 1) return 'yesterday';
  final count = days <= 10 ? _numberWords[days - 2] : '$days';
  return '$count days ago';
}

/// Lists all habits: name, goal, last record date, started date. Each one can
/// be expanded to edit or delete it; a double tap records an activity.
///
/// Habits are read from (and created in) [repository].
class ActiveHabitsList extends StatefulWidget {
  const ActiveHabitsList({super.key, required this.repository});

  final HabitsRepository repository;

  @override
  State<ActiveHabitsList> createState() => _ActiveHabitsListState();
}

class _ActiveHabitsListState extends State<ActiveHabitsList> {
  late Stream<List<ActiveHabit>> _habits;

  /// Only one habit is expanded at a time.
  int? _expandedId;

  @override
  void initState() {
    super.initState();
    _habits = _watch();
  }

  @override
  void didUpdateWidget(ActiveHabitsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.repository != widget.repository) {
      _habits = _watch();
    }
  }

  Stream<List<ActiveHabit>> _watch() => widget.repository.watchHabits().map(
    (habits) => habits.map(ActiveHabit.fromDefinition).toList(),
  );

  Future<void> _openCreateHabit() => createHabit(context, widget.repository);

  @override
  Widget build(BuildContext context) {
    // The top and bottom menus are provided by AppShell; this Scaffold only
    // hosts the add button.
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: AppFab(
        icon: AppIcons.add,
        tooltip: 'Add habit',
        onPressed: _openCreateHabit,
      ),
      body: StreamBuilder<List<ActiveHabit>>(
        stream: _habits,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return EmptyState.error(
              title: 'Could not load habits',
              message: '${snapshot.error}',
              onRetry: () => setState(() => _habits = _watch()),
            );
          }
          final habits = snapshot.data;
          if (habits == null) {
            return const SkeletonList();
          }
          if (habits.isEmpty) {
            return EmptyState(
              icon: AppIcons.habits,
              title: 'No habits yet',
              message: 'Create your first habit to start tracking.',
              actionLabel: 'Create habit',
              onAction: _openCreateHabit,
            );
          }
          return ListView.separated(
            // Extra bottom space so the FAB never covers the last item.
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.l,
              AppSpacing.l,
              AppSpacing.l,
              AppSpacing.xxl + AppSpacing.xxl + AppSpacing.l,
            ),
            itemCount: habits.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: AppSpacing.m),
            itemBuilder: (context, index) {
              final habit = habits[index];
              final lastRecord = _formatLastRecord(
                habit.lastRecordDate,
                DateTime.now(),
              );
              final expanded = habit.id == _expandedId;
              return HabitTile(
                key: ValueKey(habit.id),
                name: habit.name,
                goalType: habit.goalType,
                tint: HabitTint.forHabitId(habit.id),
                subtitle: habit.goal,
                details:
                    'Last record $lastRecord\nStarted ${_formatCalendarDate(habit.started)}',
                onDoubleTap: () => recordActivity(
                  this.context,
                  widget.repository,
                  initialHabitId: habit.id,
                ),
                expanded: expanded,
                onToggleExpanded: () =>
                    setState(() => _expandedId = expanded ? null : habit.id),
                actions: [
                  IconButton(
                    icon: const Icon(AppIcons.edit),
                    tooltip: 'Edit',
                    onPressed: () => editHabit(
                      this.context,
                      widget.repository,
                      habit.definition,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(AppIcons.delete),
                    tooltip: 'Delete',
                    onPressed: () => deleteHabit(
                      this.context,
                      widget.repository,
                      habit.definition,
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
