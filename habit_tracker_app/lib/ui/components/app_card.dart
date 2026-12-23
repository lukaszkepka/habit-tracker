import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Floating card: `surfaceContainerLow`, radius `m`, soft shadow, no border,
/// optional corner glow. Tappable when [onTap] or [onDoubleTap] is set.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
    this.radius = AppRadius.m,
    this.glow,
    this.glowAlignment = Alignment.topRight,
    this.selected = false,
    this.onTap,
    this.onDoubleTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Corner glow color (already at glow alpha); decorative only.
  final Color? glow;
  final Alignment glowAlignment;

  /// Shows a `primary` outline.
  final bool selected;
  final VoidCallback? onTap;

  /// When set, [onTap] fires only after the double tap timeout.
  final VoidCallback? onDoubleTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final borderRadius = BorderRadius.circular(radius);

    return AnimatedContainer(
      duration: AppMotion.short,
      curve: AppMotion.curve,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: borderRadius,
        boxShadow: context.appShadows.card,
        border: Border.all(
          color: selected ? scheme.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: glow == null
              ? null
              : BoxDecoration(
                  gradient: _GlowGradient(
                    center: glowAlignment,
                    radius: 0.7,
                    colors: [glow!, glow!.withValues(alpha: 0)],
                  ),
                ),
          child: InkWell(
            onTap: onTap,
            onDoubleTap: onDoubleTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

/// [RadialGradient] with [radius] as a fraction of the width instead of the
/// shortest side, so the glow is as wide on low cards as on tall ones.
class _GlowGradient extends RadialGradient {
  const _GlowGradient({
    required Alignment super.center,
    required super.radius,
    required super.colors,
  });

  @override
  Shader createShader(Rect rect, {TextDirection? textDirection}) =>
      ui.Gradient.radial(
        center.resolve(textDirection).withinRect(rect),
        radius * rect.width,
        colors,
      );
}
