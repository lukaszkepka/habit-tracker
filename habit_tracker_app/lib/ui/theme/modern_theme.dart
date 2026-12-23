import 'package:flutter/material.dart';

import 'app_tokens.dart';
import 'habit_colors.dart';
import 'habit_tints.dart';

/// Dark-first "dashboard" theme from docs/ui_system/ui_system_modern.md.
abstract final class ModernTheme {
  /// Bundled in assets/fonts/poppins; falls back to the system font.
  static const fontFamily = 'Poppins';

  /// Mint teal accent.
  static const seed = Color(0xFF1FC7A5);

  static ThemeData dark() => _build(
    ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark).copyWith(
      surface: const Color(0xFF0E0E11),
      surfaceContainerLowest: const Color(0xFF0B0B0D),
      surfaceContainerLow: const Color(0xFF1A1A1F),
      surfaceContainer: const Color(0xFF202026),
      surfaceContainerHigh: const Color(0xFF2A2A31),
      surfaceContainerHighest: const Color(0xFF34343C),
      primary: const Color(0xFF1FC7A5),
      onPrimary: const Color(0xFF04211B),
      onSurface: const Color(0xFFF2F2F5),
      onSurfaceVariant: const Color(0xFF8B8B96),
      outlineVariant: const Color(0xFF2C2C33),
      error: const Color(0xFFFF6B6B),
      // Tonal (secondary) buttons sit on the chip/pill surface.
      secondaryContainer: const Color(0xFF2A2A31),
      onSecondaryContainer: const Color(0xFFF2F2F5),
      surfaceTint: Colors.transparent,
    ),
  );

  static ThemeData light() => _build(
    ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    ).copyWith(
      surface: const Color(0xFFF4F5F7),
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainerLow: const Color(0xFFFFFFFF),
      surfaceContainer: const Color(0xFFF0F1F4),
      surfaceContainerHigh: const Color(0xFFE6E8EC),
      surfaceContainerHighest: const Color(0xFFDADDE2),
      primary: const Color(0xFF11977C),
      onPrimary: const Color(0xFFFFFFFF),
      onSurface: const Color(0xFF16161A),
      onSurfaceVariant: const Color(0xFF6B6B76),
      outlineVariant: const Color(0xFFE1E3E7),
      error: const Color(0xFFD93F3F),
      secondaryContainer: const Color(0xFFE6E8EC),
      onSecondaryContainer: const Color(0xFF16161A),
      surfaceTint: Colors.transparent,
    ),
  );

  static TextTheme _textTheme(TextTheme base) {
    const tabular = [FontFeature.tabularFigures()];
    return base.copyWith(
      displaySmall: base.displaySmall?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        fontFeatures: tabular,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        fontFeatures: tabular,
      ),
      titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        fontFeatures: tabular,
      ),
      labelSmall: base.labelSmall?.copyWith(
        fontWeight: FontWeight.w600,
        fontFeatures: tabular,
      ),
    );
  }

  static ThemeData _build(ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: fontFamily,
    );
    final textTheme = _textTheme(base.textTheme);

    const stadium = StadiumBorder();
    final buttonShape = WidgetStateProperty.all<OutlinedBorder>(stadium);
    final mediumShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.m),
    );
    final largeShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.l),
    );
    final fieldRadius = BorderRadius.circular(AppRadius.s);
    final minButtonSize = WidgetStateProperty.all(
      const Size(64, AppLayout.minTapTarget),
    );

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      extensions: [
        isDark
            ? HabitColors.modernDark(scheme)
            : HabitColors.modernLight(scheme),
        HabitTints.standard,
        isDark ? AppShadows.dark(scheme) : AppShadows.light(scheme),
      ],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: scheme.onSurface),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: scheme.primary.withValues(alpha: 0.2),
        indicatorShape: stadium,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected)
                ? scheme.onSurface
                : scheme.onSurfaceVariant,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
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
        filled: true,
        fillColor: scheme.surfaceContainerHigh,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.error, width: 1.5),
        ),
      ),
      // Weekday chips: pills, `primary` fill when selected.
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide.none,
        showCheckmark: false,
        backgroundColor: scheme.surfaceContainerHigh,
        selectedColor: scheme.primary,
        labelStyle: textTheme.labelMedium?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: scheme.onPrimary,
        ),
        padding: const EdgeInsets.all(AppSpacing.s),
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(shape: buttonShape, minimumSize: minButtonSize),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(shape: buttonShape, minimumSize: minButtonSize),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          foregroundColor: WidgetStateProperty.all(scheme.primary),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: buttonShape,
          side: WidgetStateProperty.all(BorderSide.none),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.surfaceContainerHigh,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? scheme.onSurfaceVariant.withValues(alpha: 0.5)
                : states.contains(WidgetState.selected)
                ? scheme.onPrimary
                : scheme.onSurface,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: const CircleBorder(),
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        // The glow comes from AppShadows.fab.
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.l),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        shape: largeShape,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.surfaceContainerHigh,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onSurface,
        ),
        actionTextColor: scheme.primary,
        shape: mediumShape,
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        shape: mediumShape,
      ),
    );
  }
}
