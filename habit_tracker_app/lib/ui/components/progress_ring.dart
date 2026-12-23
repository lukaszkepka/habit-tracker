import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// One arc of a ring: [value] 0..1 drawn in [color].
class RingValue {
  const RingValue(this.value, this.color);

  final double value;
  final Color color;
}

/// Ring(s) with rounded stroke caps on a `surfaceContainerHighest` track.
/// Several [rings] are drawn concentrically, outermost first, [gap] apart.
/// Values animate from their previous value unless motion is reduced.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.rings,
    required this.size,
    required this.strokeWidth,
    this.gap = 6,
    this.showTrack = true,
    this.child,
  });

  /// Single ring.
  ProgressRing.single({
    super.key,
    required double value,
    required Color color,
    required this.size,
    required this.strokeWidth,
    this.showTrack = true,
    this.child,
  }) : rings = [RingValue(value, color)],
       gap = 0;

  final List<RingValue> rings;
  final double size;
  final double strokeWidth;
  final double gap;
  final bool showTrack;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final track = Theme.of(context).colorScheme.surfaceContainerHighest;
    final targets = [for (final r in rings) r.value.clamp(0.0, 1.0)];

    return SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<List<double>>(
        tween: _ListTween(end: targets),
        duration: AppMotion.reduced(context) ? Duration.zero : AppMotion.medium,
        curve: AppMotion.curve,
        builder: (context, values, child) => CustomPaint(
          painter: _RingPainter(
            values: values,
            colors: [for (final r in rings) r.color],
            track: showTrack ? track : null,
            strokeWidth: strokeWidth,
            gap: gap,
          ),
          child: child,
        ),
        child: child == null ? null : Center(child: child),
      ),
    );
  }
}

class _ListTween extends Tween<List<double>> {
  _ListTween({required List<double> end}) : super(begin: end, end: end);

  @override
  List<double> lerp(double t) {
    final b = begin!;
    final e = end!;
    return [
      for (var i = 0; i < e.length; i++)
        (i < b.length ? b[i] : 0) + (e[i] - (i < b.length ? b[i] : 0)) * t,
    ];
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.values,
    required this.colors,
    required this.track,
    required this.strokeWidth,
    required this.gap,
  });

  final List<double> values;
  final List<Color> colors;
  final Color? track;
  final double strokeWidth;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (var i = 0; i < colors.length; i++) {
      final radius =
          size.shortestSide / 2 - strokeWidth / 2 - i * (strokeWidth + gap);
      if (radius <= 0) break;
      final rect = Rect.fromCircle(center: center, radius: radius);
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      if (track != null) {
        canvas.drawCircle(center, radius, paint..color = track!);
      }
      final value = i < values.length ? values[i] : 0.0;
      if (value > 0) {
        canvas.drawArc(
          rect,
          -math.pi / 2,
          2 * math.pi * value,
          false,
          paint..color = colors[i],
        );
      }
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.values != values ||
      old.colors != colors ||
      old.track != track ||
      old.strokeWidth != strokeWidth ||
      old.gap != gap;
}
