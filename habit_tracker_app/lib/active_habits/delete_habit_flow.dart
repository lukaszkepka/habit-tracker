import 'package:flutter/material.dart';

import '../core/domain/habit_definition.dart';
import '../core/domain/habits_repository.dart';
import '../core/logger.dart';
import '../ui/theme/app_tokens.dart';

/// Asks for confirmation and deletes [habit] together with its logs.
Future<void> deleteHabit(
  BuildContext context,
  HabitsRepository repository,
  HabitDefinition habit,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Delete habit'),
      content: Text(
        'Delete “${habit.name}” and all its logged activities? '
        'This can’t be undone.',
      ),
      actions: [
        FilledButton.tonal(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  if (confirmed != true) return;

  String message;
  try {
    await repository.deleteHabit(habit.id);
    message = '“${habit.name}” deleted';
  } catch (e, stackTrace) {
    mainLogger.severe('Could not delete the habit: $e', e, stackTrace);
    message = 'Could not delete the habit. Try again.';
  }
  if (!messenger.mounted) return;
  messenger.showSnackBar(
    SnackBar(content: Text(message), duration: AppMotion.snackBar),
  );
}
