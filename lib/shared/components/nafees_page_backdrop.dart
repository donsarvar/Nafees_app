import 'package:flutter/material.dart';

import '../../app/theme/nafees_tokens.dart';

/// Ambient radial multi-glow page backdrop (`bg-page` in `styles.css`).
class NafeesPageBackdrop extends StatelessWidget {
  const NafeesPageBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;

    return ColoredBox(
      color: colors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Top-right warm rose glow
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(1.0, -1.0),
                  radius: 1.3,
                  colors: [
                    colors.pageGlowTopRight,
                    colors.pageGlowTopRight.withValues(alpha: 0),
                  ],
                  stops: const [0.0, 0.65],
                ),
              ),
            ),
          ),
          // Left-mid soft peach/plum glow
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-1.0, -0.15),
                  radius: 1.05,
                  colors: [
                    colors.pageGlowLeftMid,
                    colors.pageGlowLeftMid.withValues(alpha: 0),
                  ],
                  stops: const [0.0, 0.65],
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
