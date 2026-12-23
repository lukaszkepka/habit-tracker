import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_tokens.dart';

/// Loading placeholder: [count] card-shaped skeletons with a gentle
/// shimmer (static when motion is reduced).
class SkeletonList extends StatefulWidget {
  const SkeletonList({super.key, this.count = 4, this.itemHeight = 72});

  final int count;
  final double itemHeight;

  @override
  State<SkeletonList> createState() => _SkeletonListState();
}

class _SkeletonListState extends State<SkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduced(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      label: context.l10n.loading,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.l),
        itemCount: widget.count,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.m),
        itemBuilder: (context, _) => AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Container(
            height: widget.itemHeight,
            decoration: BoxDecoration(
              color: Color.lerp(
                scheme.surfaceContainerLow,
                scheme.surfaceContainer,
                _controller.value,
              ),
              borderRadius: BorderRadius.circular(AppRadius.m),
            ),
          ),
        ),
      ),
    );
  }
}
