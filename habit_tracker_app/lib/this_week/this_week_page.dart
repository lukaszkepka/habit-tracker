import 'package:flutter/material.dart';

import '../core/domain/habit_definition.dart';
import '../core/domain/habit_log.dart';
import '../core/domain/habit_progress.dart';
import '../core/domain/habits_repository.dart';
import '../l10n/l10n.dart';
import '../record_activity/record_activity_dialog.dart';
import '../ui/components/animated_count.dart';
import '../ui/components/habit_bars.dart';
import '../ui/components/skeleton_list.dart';
import '../ui/components/stat_card.dart';
import '../ui/components/empty_state.dart';
import '../ui/components/section_header.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';
import 'week_habits_list.dart';
import 'week_view.dart';

/// How many habits reached their goal, e.g. "1 of 4 habits completed".
String _completedText(
  AppLocalizations l10n,
  int reached,
  int total, {
  required bool isPast,
}) {
  if (reached == 0) return isPast ? l10n.noneCompleted : l10n.noneCompletedYet;
  if (reached == total) return l10n.allCompleted(total);
  return l10n.someCompleted(reached, total);
}

/// The week view and the habits active in the selected week (see
/// docs/features/this_week.md). Swipe left/right to change the week.
class ThisWeekPage extends StatefulWidget {
  const ThisWeekPage({
    super.key,
    required this.repository,
    required this.onWeekChanged,
  });

  final HabitsRepository repository;

  /// Called with the Monday of the week the user switched to.
  final ValueChanged<DateTime> onWeekChanged;

  @override
  State<ThisWeekPage> createState() => _ThisWeekPageState();
}

class _ThisWeekPageState extends State<ThisWeekPage> {
  /// Page index of the current week; large so swiping back is practically
  /// unlimited.
  static const _currentWeekPage = 100000;

  final _controller = PageController(initialPage: _currentWeekPage);
  final _currentWeekStart = weekStartOf(DateTime.now());
  late Stream<List<HabitDefinition>> _habits;
  int? _selectedHabitId;

  DateTime _weekStartAt(int page) =>
      addDays(_currentWeekStart, (page - _currentWeekPage) * 7);

  @override
  void initState() {
    super.initState();
    _habits = widget.repository.watchHabits();
  }

  @override
  void didUpdateWidget(ThisWeekPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.repository != widget.repository) {
      _habits = widget.repository.watchHabits();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<HabitDefinition>>(
      stream: _habits,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return EmptyState.error(
            title: context.l10n.couldNotLoadHabits,
            message: '${snapshot.error}',
            onRetry: () {
              // The page view is created again, on the current week.
              widget.onWeekChanged(_currentWeekStart);
              setState(() => _habits = widget.repository.watchHabits());
            },
          );
        }
        final habits = snapshot.data;
        if (habits == null) {
          return const SkeletonList();
        }
        return PageView.builder(
          controller: _controller,
          onPageChanged: (page) => widget.onWeekChanged(_weekStartAt(page)),
          itemBuilder: (context, index) => _WeekPage(
            key: ValueKey(index),
            repository: widget.repository,
            weekStart: _weekStartAt(index),
            habits: habits,
            selectedHabitId: _selectedHabitId,
            onSelect: (id) => setState(() => _selectedHabitId = id),
          ),
        );
      },
    );
  }
}

class _WeekPage extends StatefulWidget {
  const _WeekPage({
    super.key,
    required this.repository,
    required this.weekStart,
    required this.habits,
    required this.selectedHabitId,
    required this.onSelect,
  });

  final HabitsRepository repository;
  final DateTime weekStart;
  final List<HabitDefinition> habits;
  final int? selectedHabitId;
  final ValueChanged<int> onSelect;

  @override
  State<_WeekPage> createState() => _WeekPageState();
}

class _WeekPageState extends State<_WeekPage> {
  late Stream<List<HabitLog>> _logs;

  @override
  void initState() {
    super.initState();
    _logs = _watchLogs();
  }

  @override
  void didUpdateWidget(_WeekPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.repository != widget.repository ||
        oldWidget.weekStart != widget.weekStart) {
      _logs = _watchLogs();
    }
  }

  Stream<List<HabitLog>> _watchLogs() => widget.repository.watchLogsBetween(
    widget.weekStart,
    addDays(widget.weekStart, 7),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = DateTime.now();

    return StreamBuilder<List<HabitLog>>(
      stream: _logs,
      builder: (context, snapshot) {
        final logs = snapshot.data ?? const <HabitLog>[];
        final weeks = [
          for (final habit in widget.habits)
            if (isActiveInWeek(habit, widget.weekStart))
              HabitWeek(
                habit: habit,
                weekStart: widget.weekStart,
                logs: logs,
                today: today,
              ),
        ];
        // Fall back to the first habit when the selected one is not active
        // in this week.
        final selected =
            weeks
                .where((w) => w.habit.id == widget.selectedHabitId)
                .firstOrNull ??
            weeks.firstOrNull;

        final reached = weeks
            .where(
              (w) =>
                  w.progress.outcome == WeekOutcome.success ||
                  (w.progress.target > 0 &&
                      w.progress.done >= w.progress.target),
            )
            .length;
        final percent = weeks.isEmpty
            ? 0
            : (weeks.map((w) => w.progress.fraction).reduce((a, b) => a + b) /
                      weeks.length *
                      100)
                  .round();

        final completed = _completedText(
          l10n,
          reached,
          weeks.length,
          isPast: addDays(widget.weekStart, 6).isBefore(dateOnly(today)),
        );
        final weekView = WeekView(
          weekStart: widget.weekStart,
          today: today,
          days: selected?.days,
        );

        if (snapshot.hasError) {
          return EmptyState.error(
            title: l10n.couldNotLoadLogs,
            message: '${snapshot.error}',
            onRetry: () => setState(() => _logs = _watchLogs()),
          );
        }
        if (weeks.isEmpty) {
          return ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.l,
              vertical: AppSpacing.m,
            ),
            children: [
              weekView,
              EmptyState(
                icon: AppIcons.habits,
                title: l10n.noHabitsThisWeek,
                message: l10n.createHabitOnHabitsTab,
              ),
            ],
          );
        }

        return WeekHabitsList(
          weeks: weeks,
          selectedHabitId: selected?.habit.id,
          onSelect: widget.onSelect,
          onRecord: (id) {
            // Also select it, so the days above show the new log.
            widget.onSelect(id);
            recordActivity(this.context, widget.repository, initialHabitId: id);
          },
          summary: StatCard(
            hero: true,
            value: AnimatedCount(value: percent, suffix: '%'),
            caption: l10n.ofWeeklyGoals,
            secondaryCaption: completed,
            semanticsLabel: '$percent% ${l10n.ofWeeklyGoals}. $completed',
            side: HabitBars(
              bars: [
                for (final w in weeks)
                  HabitBarValue(
                    // Without scheduled days there is nothing to fill.
                    value: w.progress.target == 0 ? 0 : w.progress.fraction,
                    icon: w.habit.icon,
                    tint: w.habit.tint,
                    selected: w.habit.id == selected?.habit.id,
                  ),
              ],
            ),
          ),
          calendar: weekView,
          header: SectionHeader(
            selected == null
                ? l10n.habits
                : '${l10n.habits} · ${selected.habit.name}',
            // Selecting a habit with a long name must not move the list.
            maxLines: 1,
            padding: const EdgeInsets.only(
              top: AppSpacing.xl,
              bottom: AppSpacing.xs,
            ),
          ),
        );
      },
    );
  }
}
