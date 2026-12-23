import 'package:flutter/material.dart';

import '../core/domain/habit_definition.dart';
import '../core/domain/habit_log.dart';
import '../core/domain/habit_progress.dart';
import '../core/domain/habits_repository.dart';
import '../ui/components/animated_count.dart';
import '../ui/components/progress_ring.dart';
import '../ui/components/skeleton_list.dart';
import '../ui/components/stat_card.dart';
import '../ui/components/empty_state.dart';
import '../ui/components/section_header.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';
import 'week_habits_list.dart';
import 'week_view.dart';

const _monthAbbreviations = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String _formatWeekRange(DateTime start) {
  final end = addDays(start, 6);
  final startMonth = start.month == end.month
      ? ''
      : ' ${_monthAbbreviations[start.month - 1]}';
  final startYear = start.year == end.year ? '' : ' ${start.year}';
  return '${start.day}$startMonth$startYear – ${end.day} ${_monthAbbreviations[end.month - 1]} ${end.year}';
}

/// The week view and the habits active in the selected week (see
/// docs/features/this_week.md). Swipe left/right to change the week.
class ThisWeekPage extends StatefulWidget {
  const ThisWeekPage({super.key, required this.repository});

  final HabitsRepository repository;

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
            title: 'Could not load habits',
            message: '${snapshot.error}',
            onRetry: () =>
                setState(() => _habits = widget.repository.watchHabits()),
          );
        }
        final habits = snapshot.data;
        if (habits == null) {
          return const SkeletonList();
        }
        return PageView.builder(
          controller: _controller,
          itemBuilder: (context, index) => _WeekPage(
            key: ValueKey(index),
            repository: widget.repository,
            weekStart: addDays(
              _currentWeekStart,
              (index - _currentWeekPage) * 7,
            ),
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
    final theme = Theme.of(context);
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
        final primary = theme.colorScheme.primary;
        const ringAlphas = [1.0, 0.7, 0.45];

        final weekRange = Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
          child: Text(
            _formatWeekRange(widget.weekStart),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        );
        final weekView = WeekView(
          weekStart: widget.weekStart,
          today: today,
          days: selected?.days,
        );

        if (snapshot.hasError) {
          return EmptyState.error(
            title: 'Could not load logs',
            message: '${snapshot.error}',
            onRetry: () => setState(() => _logs = _watchLogs()),
          );
        }
        if (weeks.isEmpty) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
            children: [
              weekRange,
              weekView,
              const EmptyState(
                icon: AppIcons.habits,
                title: 'No habits this week',
                message: 'Create a habit on the Habits tab to start tracking.',
              ),
            ],
          );
        }

        return WeekHabitsList(
          weeks: weeks,
          selectedHabitId: selected?.habit.id,
          onSelect: widget.onSelect,
          leading: [
            weekRange,
            StatCard(
              hero: true,
              value: AnimatedCount(value: reached, suffix: '/${weeks.length}'),
              captionEmphasis: '$percent%',
              caption: 'this week',
              semanticsLabel:
                  '$reached of ${weeks.length} habits reached their goal, '
                  '$percent% overall progress this week',
              visual: ProgressRing(
                size: 160,
                strokeWidth: 14,
                rings: [
                  for (final (i, w) in weeks.take(3).indexed)
                    RingValue(
                      w.progress.fraction,
                      primary.withValues(alpha: ringAlphas[i]),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            weekView,
            SectionHeader(
              selected == null ? 'Habits' : 'Habits · ${selected.habit.name}',
              hint: 'Tap a habit to show its days above.',
              padding: const EdgeInsets.only(
                top: AppSpacing.xl,
                bottom: AppSpacing.m,
              ),
            ),
          ],
        );
      },
    );
  }
}
