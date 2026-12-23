import 'package:flutter/material.dart';

import '../core/domain/habit_definition.dart';
import '../core/domain/habits_repository.dart';
import '../core/logger.dart';
import '../l10n/l10n.dart';
import '../ui/theme/app_tokens.dart';

/// Asks for confirmation and deletes [habit] together with its logs.
Future<void> deleteHabit(
  BuildContext context,
  HabitsRepository repository,
  HabitDefinition habit,
) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.deleteHabit),
      content: Text(l10n.deleteHabitQuestion(habit.name)),
      actions: [
        FilledButton.tonal(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.delete),
        ),
      ],
    ),
  );
  if (confirmed != true) return;

  String message;
  try {
    await repository.deleteHabit(habit.id);
    message = l10n.habitDeleted(habit.name);
  } catch (e, stackTrace) {
    mainLogger.severe('Could not delete the habit: $e', e, stackTrace);
    message = l10n.couldNotDeleteHabit;
  }
  if (!messenger.mounted) return;
  messenger.showSnackBar(
    SnackBar(content: Text(message), duration: AppMotion.snackBar),
  );
}
