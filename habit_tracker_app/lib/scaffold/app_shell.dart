import 'package:flutter/material.dart';

import '../active_habits/active_habits.dart';
import '../core/domain/habits_repository.dart';
import '../record_activity/record_activity_dialog.dart';
import '../this_week/this_week_page.dart';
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
  final String title;

  /// Shown under the icon in the bottom menu.
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// Null for destinations that open over the current screen (Record).
  final WidgetBuilder? builder;
}

/// Durable UI scaffold (see docs/features/ui_scaffold.md): a top menu with the
/// current screen name and a settings button, and a bottom menu switching
/// between the main screens.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.repository});

  final HabitsRepository repository;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  late final List<_Destination> _destinations = [
    _Destination(
      title: 'This week',
      label: 'This week',
      icon: AppIcons.thisWeek,
      selectedIcon: AppIcons.thisWeekSelected,
      builder: (context) => ThisWeekPage(repository: widget.repository),
    ),
    _Destination(
      title: 'Habits',
      label: 'Habits',
      icon: AppIcons.habits,
      selectedIcon: AppIcons.habitsSelected,
      builder: (context) => ActiveHabitsList(repository: widget.repository),
    ),
    _Destination(
      title: 'Record',
      label: 'Record',
      icon: AppIcons.record,
      selectedIcon: AppIcons.recordSelected,
    ),
    _Destination(
      title: 'History',
      label: 'History',
      icon: AppIcons.history,
      selectedIcon: AppIcons.historySelected,
      builder: (context) => const PlaceholderScreen(
        icon: AppIcons.historySelected,
        message: 'Activity history is coming soon.',
      ),
    ),
  ];

  void _onDestinationSelected(int index) {
    if (_destinations[index].builder == null) {
      recordActivity(context, widget.repository);
      return;
    }
    setState(() => _selectedIndex = index);
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: const PlaceholderScreen(
            icon: AppIcons.settings,
            message: 'Settings are coming soon.',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final current = _destinations[_selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(current.title),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.settings),
            tooltip: 'Settings',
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
              for (final d in _destinations)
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
        onDestinationSelected: _onDestinationSelected,
        destinations: [
          for (final d in _destinations)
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
