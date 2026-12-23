import 'package:flutter/material.dart';

import '../core/domain/habit_appearance.dart';
import '../core/domain/habit_definition.dart';
import '../core/domain/habits_repository.dart';
import '../core/logger.dart';
import '../ui/theme/app_tokens.dart';
import 'create_habit_page.dart';

/// Opens the create-habit form and saves the result to [repository].
Future<void> createHabit(
  BuildContext context,
  HabitsRepository repository,
) async {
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
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('“${created.name}” created'),
      duration: AppMotion.snackBar,
    ),
  );
}

/// Opens the form filled with [habit] and saves the changes to [repository].
Future<void> editHabit(
  BuildContext context,
  HabitsRepository repository,
  HabitDefinition habit,
) async {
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
    message = '“${edited.name}” saved';
  } catch (e, stackTrace) {
    mainLogger.severe('Could not update the habit: $e', e, stackTrace);
    message = 'Could not save the habit. Try again.';
  }
  if (!messenger.mounted) return;
  messenger.showSnackBar(
    SnackBar(content: Text(message), duration: AppMotion.snackBar),
  );
}
