import 'package:flutter/material.dart';

import '../core/domain/habit_progress.dart';
import '../l10n/l10n.dart';
import '../ui/components/habit_progress_indicator.dart';
import '../ui/components/habit_tile.dart';
import '../ui/components/week_dots.dart';
import '../ui/theme/app_tokens.dart';

/// Habits active in a week with their goal and week result, as cards.
/// Tapping a card selects it, double tapping it records an activity.
///
/// [summary], [calendar] and [header] stay pinned above the scrolling cards, unless the
/// screen is too low for that; then everything scrolls together.
class WeekHabitsList extends StatelessWidget {
  const WeekHabitsList({
    super.key,
    required this.weeks,
    required this.selectedHabitId,
    required this.onSelect,
    required this.onRecord,
    required this.summary,
    required this.calendar,
    required this.header,
  });

  final List<HabitWeek> weeks;
  final int? selectedHabitId;
  final ValueChanged<int> onSelect;

  /// Called with the id of the double tapped habit.
  final ValueChanged<int> onRecord;

  final Widget summary;
  final Widget calendar;

  /// Title of the cards, above the first one.
  final Widget header;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        if (height < AppLayout.minHeightForPinned) {
          return _list(l10n, [
            const SizedBox(height: AppSpacing.m),
            summary,
            const SizedBox(height: AppSpacing.xl),
            calendar,
            header,
          ]);
        }
        return Column(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: height * AppLayout.maxPinnedFraction,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Scrolls on its own when many habits or large text make it
                  // too tall, so the calendar and the list stay visible.
                  Flexible(
                    child: SingleChildScrollView(
                      primary: false,
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.l,
                        AppSpacing.m,
                        AppSpacing.l,
                        AppSpacing.xl,
                      ),
                      child: summary,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.l,
                    ),
                    child: calendar,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.l,
                    ),
                    child: header,
                  ),
                ],
              ),
            ),
            Expanded(child: _list(l10n, const [])),
          ],
        );
      },
    );
  }

  Widget _list(AppLocalizations l10n, List<Widget> leading) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.l,
        0,
        AppSpacing.l,
        AppSpacing.xxl,
      ),
      children: [
        ...leading,
        // Scrolls away, so the cards slide right under the header.
        const SizedBox(height: AppSpacing.s),
        for (final (i, week) in weeks.indexed) ...[
          if (i > 0) const SizedBox(height: AppSpacing.m),
          HabitTile(
            name: week.habit.name,
            icon: week.habit.icon,
            tint: week.habit.tint,
            subtitle: l10n.goalDescription(week.habit),
            selected: week.habit.id == selectedHabitId,
            onTap: () => onSelect(week.habit.id),
            onDoubleTap: () => onRecord(week.habit.id),
            trailing: HabitProgressIndicator(progress: week.progress),
            bottom: WeekDots(days: week.days),
          ),
        ],
      ],
    );
  }
}
