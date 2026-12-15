import 'package:flutter/material.dart';

import '../../app/theme/nafees_tokens.dart';

/// 6px rounded progress bar with blush track and ruby-gradient fill (`ProgressBar`).
class NafeesProgressBar extends StatelessWidget {
  const NafeesProgressBar({super.key, required this.value});

  /// Percentage from 0 to 100.
  final double value;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final fraction = (value / 100).clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 6,
        width: double.infinity,
        color: colors.blush,
        child: Align(
          alignment: Alignment.centerLeft,
          child: AnimatedFractionallySizedBox(
            duration: disableAnimations
                ? Duration.zero
                : NafeesMotion.progressFillDuration,
            curve: Curves.easeOutCubic,
            widthFactor: fraction,
            heightFactor: 1.0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: colors.rubyGradient,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
