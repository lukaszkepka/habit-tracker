import 'package:flutter/material.dart';

import '../create_habit/create_habit_flow.dart';
import '../core/domain/habits_repository.dart';
import '../l10n/l10n.dart';
import '../record_activity/record_activity_dialog.dart';
import '../ui/components/app_fab.dart';
import '../ui/components/empty_state.dart';
import '../ui/components/habit_tile.dart';
import '../ui/components/skeleton_list.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';
import 'active_habit.dart';
import 'delete_habit_flow.dart';

/// DD-MM-YYYY, e.g. "01-12-2026".
String _formatCalendarDate(DateTime d) {
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$day-$m-$y';
}

/// How long ago [date] was in calendar days, e.g. "Last record never",
/// "Last record yesterday", "Last record two days ago".
String _formatLastRecord(AppLocalizations l10n, DateTime? date, DateTime now) {
  if (date == null) return l10n.lastRecordNever;
  // UTC, as a local day can have 23 or 25 hours around DST changes.
  final days = DateTime.utc(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime.utc(date.year, date.month, date.day)).inDays;
  return l10n.lastRecord('${days < 0 ? 0 : days}');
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
    final l10n = context.l10n;
    // The top and bottom menus are provided by AppShell; this Scaffold only
    // hosts the add button.
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: AppFab(
        icon: AppIcons.add,
        tooltip: l10n.addHabit,
        onPressed: _openCreateHabit,
      ),
      body: StreamBuilder<List<ActiveHabit>>(
        stream: _habits,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return EmptyState.error(
              title: l10n.couldNotLoadHabits,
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
              title: l10n.noHabitsYet,
              message: l10n.createFirstHabit,
              actionLabel: l10n.createHabit,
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
                l10n,
                habit.lastRecordDate,
                DateTime.now(),
              );
              final expanded = habit.id == _expandedId;
              return HabitTile(
                key: ValueKey(habit.id),
                name: habit.name,
                icon: habit.icon,
                tint: habit.tint,
                subtitle: l10n.goalDescription(habit.definition),
                details:
                    '$lastRecord\n${l10n.startedOn(_formatCalendarDate(habit.started))}',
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
                    tooltip: l10n.edit,
                    onPressed: () => editHabit(
                      this.context,
                      widget.repository,
                      habit.definition,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(AppIcons.delete),
                    tooltip: l10n.delete,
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
