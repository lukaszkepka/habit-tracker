import 'package:flutter/material.dart';

import 'app_tokens.dart';
import 'habit_colors.dart';
import 'habit_tints.dart';

/// Base palette, typography and component themes from
/// docs/ui_system/ui_system.md.
abstract final class AppTheme {
  /// Muted teal; calm, not "alarm" colored.
  static const seed = Color(0xFF3F6E5F);

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );
    final habitColors = brightness == Brightness.light
        ? HabitColors.light(scheme)
        : HabitColors.dark(scheme);

    const stadium = StadiumBorder();
    final smallShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.s),
    );
    final mediumShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.m),
    );
    final largeShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.l),
    );
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.s),
    );
    final buttonShape = WidgetStateProperty.all<OutlinedBorder>(stadium);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      // Modern-theme extensions too, so the two themes can be swapped.
      extensions: [
        habitColors,
        HabitTints.standard,
        brightness == Brightness.light
            ? AppShadows.light(scheme)
            : AppShadows.dark(scheme),
      ],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: scheme.secondaryContainer,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLow,
        shape: mediumShape,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: inputBorder,
        enabledBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: scheme.outline),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
      chipTheme: ChipThemeData(shape: smallShape),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          minimumSize: WidgetStateProperty.all(
            const Size(64, AppLayout.minTapTarget),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          minimumSize: WidgetStateProperty.all(
            const Size(64, AppLayout.minTapTarget),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(shape: buttonShape),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(shape: buttonShape),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        shape: stadium,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.l),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(shape: largeShape),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        shape: mediumShape,
      ),
    );
  }
}
