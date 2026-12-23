import 'package:flutter/material.dart';

/// Spacing scale (4-point) from docs/ui_system/ui_system_modern.md.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 20;
  static const double xxl = 32;
}

/// Corner radii from docs/ui_system/ui_system_modern.md.
abstract final class AppRadius {
  static const double s = 12;
  static const double m = 20;
  static const double l = 28;
  static const double full = 999;
}

/// Icon sizes from docs/ui_system/ui_system_modern.md.
abstract final class AppIconSize {
  static const double small = 16;

  /// Inside a habit icon tile.
  static const double tile = 20;
  static const double regular = 24;
  static const double large = 48;
}

/// Layout constants.
abstract final class AppLayout {
  /// Content is centered and limited to this width on tablets/desktop.
  static const double maxContentWidth = 600;

  /// Minimum tap target size.
  static const double minTapTarget = 48;

  /// Below this height (e.g. a phone in landscape) nothing is pinned above a
  /// list, as there would be no space left for it.
  static const double minHeightForPinned = 420;

  /// Largest part of the height taken by content pinned above a list.
  static const double maxPinnedFraction = 0.65;
}

/// Motion (M3 defaults).
abstract final class AppMotion {
  static const Duration short = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 300);
  static const Curve curve = Curves.easeInOutCubicEmphasized;

  /// Numbers count up from their previous value.
  static const Duration countUp = Duration(milliseconds: 400);

  /// A light sweeping up a progress bar when its habit gets selected.
  static const Duration shine = Duration(milliseconds: 900);

  /// Spinners only appear for actions taking longer than this.
  static const Duration loadingDelay = Duration(milliseconds: 300);

  /// How long success snack bars stay visible.
  static const Duration snackBar = Duration(seconds: 3);

  /// Whether the user asked the system to reduce motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// Shadows per theme; read via `context.appShadows`.
@immutable
class AppShadows extends ThemeExtension<AppShadows> {
  const AppShadows({required this.card, required this.fab});

  factory AppShadows.dark(ColorScheme scheme) => AppShadows(
    card: const [
      BoxShadow(color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 8)),
    ],
    fab: [
      BoxShadow(
        color: scheme.primary.withValues(alpha: 0.35),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ],
  );

  factory AppShadows.light(ColorScheme scheme) => AppShadows(
    card: const [
      BoxShadow(color: Color(0x0F000000), blurRadius: 24, offset: Offset(0, 8)),
    ],
    fab: [
      BoxShadow(
        color: scheme.primary.withValues(alpha: 0.35),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ],
  );

  /// Soft shadow under cards.
  final List<BoxShadow> card;

  /// Accent-tinted glow under the FAB.
  final List<BoxShadow> fab;

  @override
  AppShadows copyWith({List<BoxShadow>? card, List<BoxShadow>? fab}) =>
      AppShadows(card: card ?? this.card, fab: fab ?? this.fab);

  @override
  AppShadows lerp(AppShadows? other, double t) {
    if (other == null) return this;
    return AppShadows(
      card: BoxShadow.lerpList(card, other.card, t)!,
      fab: BoxShadow.lerpList(fab, other.fab, t)!,
    );
  }
}

extension AppShadowsContext on BuildContext {
  AppShadows get appShadows => Theme.of(this).extension<AppShadows>()!;
}
