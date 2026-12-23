import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

/// Integer that counts up (or down) from its previous value; instant when
/// motion is reduced.
class AnimatedCount extends StatelessWidget {
  const AnimatedCount({
    super.key,
    required this.value,
    this.suffix = '',
    this.style,
  });

  final int value;

  /// Static text after the number, e.g. "/7".
  final String suffix;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: value.toDouble(), end: value.toDouble()),
      duration: AppMotion.reduced(context) ? Duration.zero : AppMotion.countUp,
      curve: AppMotion.curve,
      builder: (context, v, _) => Text(
        '${v.round()}$suffix',
        style: style,
        semanticsLabel: '$value$suffix',
      ),
    );
  }
}
