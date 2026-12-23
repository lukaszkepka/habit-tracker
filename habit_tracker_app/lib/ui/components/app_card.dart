import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Floating card: `surfaceContainerLow`, radius `m`, soft shadow, no border,
/// optional corner glow. Tappable when [onTap] is set.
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
                  gradient: RadialGradient(
                    center: glowAlignment,
                    radius: 0.7,
                    colors: [glow!, glow!.withValues(alpha: 0)],
                  ),
                ),
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
