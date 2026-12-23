import 'package:flutter/material.dart';

import '../core/domain/habit_appearance.dart';
import '../core/domain/habit_definition.dart';
import '../core/domain/habits_repository.dart';
import '../core/logger.dart';
import '../l10n/l10n.dart';
import '../notifications/reminder_service.dart';
import '../ui/theme/app_tokens.dart';
import 'create_habit_page.dart';

/// Asks for the notification permission if the saved habit has a reminder.
/// Returns [message], extended with a hint when reminders are blocked.
Future<String> _withRemindersHint(
  AppLocalizations l10n,
  String message,
  NewHabitDefinition habit,
) async {
  if (habit.notificationTimeMinutes == null ||
      await reminderService.requestPermission()) {
    return message;
  }
  return '$message. ${l10n.remindersBlocked}';
}

/// Opens the create-habit form and saves the result to [repository].
Future<void> createHabit(
  BuildContext context,
  HabitsRepository repository,
) async {
  final l10n = context.l10n;
  final habits = await repository.watchHabits().first;
  if (!context.mounted) return;
  final created = await Navigator.of(context).push<NewHabitDefinition>(
    MaterialPageRoute<NewHabitDefinition>(
      builder: (context) => CreateHabitPage(
        initialTint: HabitTint.preselected(habits.map((h) => h.tint)),
      ),
    ),
  );
  if (created == null) {
    return;
  }
  await repository.createHabit(created);
  final message = await _withRemindersHint(
    l10n,
    l10n.habitCreated(created.name),
    created,
  );
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), duration: AppMotion.snackBar),
  );
}

/// Opens the form filled with [habit] and saves the changes to [repository].
Future<void> editHabit(
  BuildContext context,
  HabitsRepository repository,
  HabitDefinition habit,
) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final edited = await Navigator.of(context).push<NewHabitDefinition>(
    MaterialPageRoute<NewHabitDefinition>(
      builder: (context) =>
          CreateHabitPage(habit: habit, initialTint: habit.tint),
    ),
  );
  if (edited == null) return;

  String message;
  try {
    await repository.updateHabit(
      HabitDefinition(
        id: habit.id,
        name: edited.name,
        description: edited.description,
        period: edited.period,
        goalType: edited.goalType,
        goalTarget: edited.goalTarget,
        tint: edited.tint,
        icon: edited.icon,
        goalUnit: edited.goalUnit,
        yesNoDo: edited.yesNoDo,
        activeDays: edited.activeDays,
        notificationDays: edited.notificationDays,
        startDate: edited.startDate ?? habit.startDate,
        endDate: edited.endDate,
        notificationTimeMinutes: edited.notificationTimeMinutes,
        sortOrder: habit.sortOrder,
        lastRecordedAt: habit.lastRecordedAt,
      ),
    );
    message = await _withRemindersHint(
      l10n,
      l10n.habitSaved(edited.name),
      edited,
    );
  } catch (e, stackTrace) {
    mainLogger.severe('Could not update the habit: $e', e, stackTrace);
    message = l10n.couldNotSaveHabit;
  }
  if (!messenger.mounted) return;
  messenger.showSnackBar(
    SnackBar(content: Text(message), duration: AppMotion.snackBar),
  );
}
