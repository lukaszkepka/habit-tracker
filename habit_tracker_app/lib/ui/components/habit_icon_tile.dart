import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';
import '../theme/app_icons.dart';
import '../theme/app_tokens.dart';
import '../theme/habit_tints.dart';

/// 40×40 rounded square in the habit tint with the habit icon; 28×28 when
/// [small].
class HabitIconTile extends StatelessWidget {
  const HabitIconTile({
    super.key,
    required this.icon,
    required this.tint,
    this.small = false,
  });

  static const double size = 40;
  static const double smallSize = 28;
  static const double smallRadius = AppRadius.s * smallSize / size;

  final HabitIcon icon;
  final HabitTint tint;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final tints = context.habitTints;
    return Container(
      width: small ? smallSize : size,
      height: small ? smallSize : size,
      decoration: BoxDecoration(
        color: tints.of(tint),
        borderRadius: BorderRadius.circular(small ? smallRadius : AppRadius.s),
      ),
      child: Icon(
        AppIcons.habit(icon),
        size: small ? AppIconSize.small : AppIconSize.tile,
        color: tints.onTint,
      ),
    );
  }
}
