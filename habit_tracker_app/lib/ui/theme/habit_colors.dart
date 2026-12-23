import 'package:flutter/material.dart';

/// Semantic habit status colors (docs/ui_system/ui_system.md), which have no
/// Material 3 role.
@immutable
class HabitColors extends ThemeExtension<HabitColors> {
  const HabitColors({
    required this.habitDone,
    required this.habitPartial,
    required this.habitMissed,
    required this.habitScheduled,
    required this.habitInactive,
    required this.onHabitStatus,
  });

  factory HabitColors.light(ColorScheme scheme) => HabitColors(
    habitDone: const Color(0xFF2E7D32),
    habitPartial: const Color(0xFFF9A825),
    habitMissed: const Color(0xFFC62828),
    habitScheduled: const Color(0xFF1565C0),
    habitInactive: scheme.surfaceContainerHighest,
    onHabitStatus: const Color(0xFFFFFFFF),
  );

  factory HabitColors.dark(ColorScheme scheme) => HabitColors(
    habitDone: const Color(0xFF81C784),
    habitPartial: const Color(0xFFFFD54F),
    habitMissed: const Color(0xFFE57373),
    habitScheduled: const Color(0xFF64B5F6),
    habitInactive: scheme.surfaceContainerHighest,
    onHabitStatus: const Color(0xFF000000),
  );

  /// Modern theme (docs/ui_system/ui_system_modern.md); done reuses the accent.
  factory HabitColors.modernDark(ColorScheme scheme) => HabitColors(
    habitDone: const Color(0xFF1FC7A5),
    habitPartial: const Color(0xFFF5A524),
    habitMissed: const Color(0xFFE8604C),
    habitScheduled: const Color(0xFF3A3A43),
    habitInactive: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
    onHabitStatus: const Color(0xFF0E0E11),
  );

  factory HabitColors.modernLight(ColorScheme scheme) => HabitColors(
    habitDone: const Color(0xFF11977C),
    habitPartial: const Color(0xFFC77F0A),
    habitMissed: const Color(0xFFC8432F),
    habitScheduled: const Color(0xFFE6E8EC),
    habitInactive: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
    onHabitStatus: const Color(0xFFFFFFFF),
  );

  /// Goal reached for the day/week.
  final Color habitDone;

  /// Some progress, goal not reached yet.
  final Color habitPartial;

  /// Period ended, goal not reached.
  final Color habitMissed;

  /// Upcoming day the habit is due.
  final Color habitScheduled;

  /// Day the habit is not active.
  final Color habitInactive;

  /// Text/icon on a filled status color.
  final Color onHabitStatus;

  @override
  HabitColors copyWith({
    Color? habitDone,
    Color? habitPartial,
    Color? habitMissed,
    Color? habitScheduled,
    Color? habitInactive,
    Color? onHabitStatus,
  }) {
    return HabitColors(
      habitDone: habitDone ?? this.habitDone,
      habitPartial: habitPartial ?? this.habitPartial,
      habitMissed: habitMissed ?? this.habitMissed,
      habitScheduled: habitScheduled ?? this.habitScheduled,
      habitInactive: habitInactive ?? this.habitInactive,
      onHabitStatus: onHabitStatus ?? this.onHabitStatus,
    );
  }

  @override
  HabitColors lerp(HabitColors? other, double t) {
    if (other == null) return this;
    return HabitColors(
      habitDone: Color.lerp(habitDone, other.habitDone, t)!,
      habitPartial: Color.lerp(habitPartial, other.habitPartial, t)!,
      habitMissed: Color.lerp(habitMissed, other.habitMissed, t)!,
      habitScheduled: Color.lerp(habitScheduled, other.habitScheduled, t)!,
      habitInactive: Color.lerp(habitInactive, other.habitInactive, t)!,
      onHabitStatus: Color.lerp(onHabitStatus, other.onHabitStatus, t)!,
    );
  }
}

extension HabitColorsContext on BuildContext {
  HabitColors get habitColors => Theme.of(this).extension<HabitColors>()!;
}
