import 'package:flutter/material.dart';

import '../active_habits/active_habits.dart';
import '../core/domain/habit_progress.dart';
import '../core/domain/habits_repository.dart';
import '../l10n/l10n.dart';
import '../notifications/reminder_service.dart';
import '../record_activity/record_activity_dialog.dart';
import '../settings/settings_controller.dart';
import '../settings/settings_page.dart';
import '../this_week/this_week_page.dart';
import '../this_week/week_range.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';
import 'placeholder_screen.dart';

/// One destination reachable from the bottom menu.
class _Destination {
  const _Destination({
    required this.title,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.builder,
  });

  /// Shown in the top menu while this destination is active.
  final Widget title;

  /// Shown under the icon in the bottom menu.
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// Null for destinations that open over the current screen (Record).
  final WidgetBuilder? builder;
}

/// Durable UI scaffold (see docs/features/ui_scaffold.md): a top menu with the
/// current screen name (or the selected week) and a settings button, and a bottom menu switching
/// between the main screens.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.repository, required this.settings});

  final HabitsRepository repository;
  final SettingsController settings;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  /// Monday of the week selected on This week.
  final _weekStart = ValueNotifier(weekStartOf(DateTime.now()));

  List<_Destination> _destinations(AppLocalizations l10n) => [
    _Destination(
      title: ValueListenableBuilder(
        valueListenable: _weekStart,
        // Long ranges shrink instead of being cut on narrow screens.
        builder: (context, weekStart, _) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(formatWeekRange(weekStart, l10n.localeName)),
        ),
      ),
      label: l10n.thisWeek,
      icon: AppIcons.thisWeek,
      selectedIcon: AppIcons.thisWeekSelected,
      builder: (context) => ThisWeekPage(
        repository: widget.repository,
        onWeekChanged: (weekStart) => _weekStart.value = weekStart,
      ),
    ),
    _Destination(
      title: Text(l10n.habits),
      label: l10n.habits,
      icon: AppIcons.habits,
      selectedIcon: AppIcons.habitsSelected,
      builder: (context) => ActiveHabitsList(repository: widget.repository),
    ),
    _Destination(
      title: Text(l10n.record),
      label: l10n.record,
      icon: AppIcons.record,
      selectedIcon: AppIcons.recordSelected,
    ),
    _Destination(
      title: Text(l10n.history),
      label: l10n.history,
      icon: AppIcons.history,
      selectedIcon: AppIcons.historySelected,
      builder: (context) => PlaceholderScreen(
        icon: AppIcons.historySelected,
        message: l10n.historyComingSoon,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    reminderService.tappedHabitId.addListener(_onReminderTapped);
    // The app may have been started by tapping a notification.
    WidgetsBinding.instance.addPostFrameCallback((_) => _onReminderTapped());
  }

  @override
  void dispose() {
    reminderService.tappedHabitId.removeListener(_onReminderTapped);
    _weekStart.dispose();
    super.dispose();
  }

  void _onReminderTapped() {
    final habitId = reminderService.tappedHabitId.value;
    if (habitId == null || !mounted) return;
    reminderService.tappedHabitId.value = null;
    recordActivity(context, widget.repository, initialHabitId: habitId);
  }

  void _onDestinationSelected(_Destination destination, int index) {
    if (destination.builder == null) {
      recordActivity(context, widget.repository);
      return;
    }
    setState(() => _selectedIndex = index);
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => SettingsPage(settings: widget.settings),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final destinations = _destinations(l10n);
    final current = destinations[_selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: current.title,
        actions: [
          IconButton(
            icon: const Icon(AppIcons.settings),
            tooltip: l10n.settings,
            onPressed: _openSettings,
          ),
        ],
      ),
      // IndexedStack keeps each screen's state (scroll position, streams)
      // alive while switching tabs.
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: IndexedStack(
            index: _selectedIndex,
            children: [
              for (final d in destinations)
                if (d.builder case final builder?)
                  Builder(builder: builder)
                else
                  const SizedBox.shrink(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            _onDestinationSelected(destinations[index], index),
        destinations: [
          for (final d in destinations)
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
