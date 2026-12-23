import 'package:flutter/material.dart';

import '../../core/domain/habit_definition.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_tints.dart';

/// 40×40 rounded square in the habit tint with the goal type icon.
class HabitIconTile extends StatelessWidget {
  const HabitIconTile({super.key, required this.goalType, required this.tint});

  static const double size = 40;

  final GoalType goalType;
  final HabitTint tint;

  @override
  Widget build(BuildContext context) {
    final tints = context.habitTints;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tints.of(tint),
        borderRadius: BorderRadius.circular(AppRadius.s),
      ),
      child: Icon(
        AppIcons.goalType(goalType),
        size: AppIconSize.tile,
        color: tints.onTint,
      ),
    );
  }
}
