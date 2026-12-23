import 'package:flutter/material.dart';

import '../../core/domain/habit_appearance.dart';

/// Values of the per-habit accent tints, used for the icon tile, the progress
/// bar and the card glow only — never for text. Read via `context.habitTints`.
@immutable
class HabitTints extends ThemeExtension<HabitTints> {
  const HabitTints({required this.colors, required this.onTint});

  static const standard = HabitTints(
    colors: {
      HabitTint.teal: Color(0xFF1FC7A5),
      HabitTint.amber: Color(0xFFF5A524),
      HabitTint.coral: Color(0xFFE8604C),
      HabitTint.violet: Color(0xFF8B6CF0),
      HabitTint.blue: Color(0xFF3D8BFD),
      HabitTint.pink: Color(0xFFEC6FA9),
      HabitTint.green: Color(0xFF45B054),
      HabitTint.brown: Color(0xFFA5714F),
      HabitTint.cyan: Color(0xFF22B5DB),
      HabitTint.orange: Color(0xFFF27A1A),
      HabitTint.indigo: Color(0xFF4C55D9),
      HabitTint.lime: Color(0xFF93BC2B),
      HabitTint.magenta: Color(0xFFC548D1),
      HabitTint.slate: Color(0xFF6E8198),
      HabitTint.yellow: Color(0xFFD1AE12),
      HabitTint.crimson: Color(0xFFC42B50),
      HabitTint.forest: Color(0xFF26794F),
      HabitTint.navy: Color(0xFF2A5B9E),
      HabitTint.plum: Color(0xFF86407F),
      HabitTint.olive: Color(0xFF7C7D32),
    },
    onTint: Color(0xFFFFFFFF),
  );

  /// Alpha of the corner glow on cards.
  static const glowAlpha = 0.24;

  /// Contains every [HabitTint].
  final Map<HabitTint, Color> colors;

  /// Icon on a tint tile.
  final Color onTint;

  Color of(HabitTint tint) => colors[tint]!;

  Color glow(HabitTint tint) => of(tint).withValues(alpha: glowAlpha);

  @override
  HabitTints copyWith({Map<HabitTint, Color>? colors, Color? onTint}) =>
      HabitTints(colors: colors ?? this.colors, onTint: onTint ?? this.onTint);

  @override
  HabitTints lerp(HabitTints? other, double t) {
    if (other == null) return this;
    return HabitTints(
      colors: {
        for (final tint in HabitTint.values)
          tint: Color.lerp(of(tint), other.of(tint), t)!,
      },
      onTint: Color.lerp(onTint, other.onTint, t)!,
    );
  }
}

extension HabitTintsContext on BuildContext {
  HabitTints get habitTints => Theme.of(this).extension<HabitTints>()!;
}
