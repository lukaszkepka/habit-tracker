import 'package:flutter/material.dart';

/// Per-habit accent tint, used for the icon tile and the card glow only —
/// never for text.
enum HabitTint {
  teal,
  amber,
  coral,
  violet,
  blue;

  /// Stable tint for a habit until habits store their own choice.
  static HabitTint forHabitId(int id) => values[id % values.length];
}

/// Tint values; read via `context.habitTints`.
@immutable
class HabitTints extends ThemeExtension<HabitTints> {
  const HabitTints({
    required this.teal,
    required this.amber,
    required this.coral,
    required this.violet,
    required this.blue,
    required this.onTint,
  });

  static const standard = HabitTints(
    teal: Color(0xFF1FC7A5),
    amber: Color(0xFFF5A524),
    coral: Color(0xFFE8604C),
    violet: Color(0xFF8B6CF0),
    blue: Color(0xFF3D8BFD),
    onTint: Color(0xFFFFFFFF),
  );

  /// Alpha of the corner glow on cards.
  static const glowAlpha = 0.24;

  final Color teal;
  final Color amber;
  final Color coral;
  final Color violet;
  final Color blue;

  /// Icon on a tint tile.
  final Color onTint;

  Color of(HabitTint tint) => switch (tint) {
    HabitTint.teal => teal,
    HabitTint.amber => amber,
    HabitTint.coral => coral,
    HabitTint.violet => violet,
    HabitTint.blue => blue,
  };

  Color glow(HabitTint tint) => of(tint).withValues(alpha: glowAlpha);

  @override
  HabitTints copyWith({
    Color? teal,
    Color? amber,
    Color? coral,
    Color? violet,
    Color? blue,
    Color? onTint,
  }) {
    return HabitTints(
      teal: teal ?? this.teal,
      amber: amber ?? this.amber,
      coral: coral ?? this.coral,
      violet: violet ?? this.violet,
      blue: blue ?? this.blue,
      onTint: onTint ?? this.onTint,
    );
  }

  @override
  HabitTints lerp(HabitTints? other, double t) {
    if (other == null) return this;
    return HabitTints(
      teal: Color.lerp(teal, other.teal, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      coral: Color.lerp(coral, other.coral, t)!,
      violet: Color.lerp(violet, other.violet, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      onTint: Color.lerp(onTint, other.onTint, t)!,
    );
  }
}

extension HabitTintsContext on BuildContext {
  HabitTints get habitTints => Theme.of(this).extension<HabitTints>()!;
}
