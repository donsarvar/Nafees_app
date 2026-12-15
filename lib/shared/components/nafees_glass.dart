import 'dart:ui';

import 'package:flutter/material.dart';

import '../../app/theme/nafees_tokens.dart';

/// Liquid Glass surface matching `.glass`, `.glass-strong`, and `.glass-sheen`
/// from `src/styles.css` and `NAFEES_MASTER_DESIGN_SYSTEM.md` §5.
class NafeesGlassContainer extends StatefulWidget {
  const NafeesGlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 26,
    this.padding,
    this.strong = false,
    this.sheen = false,
    this.onTap,
    this.semanticLabel,
    this.backgroundColorOverride,
    this.blurSigmaOverride,
    this.shadows,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool strong;
  final bool sheen;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final Color? backgroundColorOverride;
  final double? blurSigmaOverride;
  final List<BoxShadow>? shadows;

  @override
  State<NafeesGlassContainer> createState() => _NafeesGlassContainerState();
}

class _NafeesGlassContainerState extends State<NafeesGlassContainer> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final radius = BorderRadius.circular(widget.borderRadius);
    final sigma = widget.blurSigmaOverride ?? (widget.strong ? 16.0 : 20.0);
    final fill =
        widget.backgroundColorOverride ??
        (widget.strong ? colors.glassStrong : colors.glass);

    Widget content = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: widget.shadows ?? colors.glassShadows,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
          child: CustomPaint(
            foregroundPainter: widget.sheen
                ? _GlassSheenPainter(
                    borderRadius: widget.borderRadius,
                    innerTop: colors.glassInnerTop,
                    innerBottom: colors.glassInnerBottom,
                    isDark: colors.isDark,
                  )
                : _GlassEdgePainter(
                    borderRadius: widget.borderRadius,
                    innerTop: colors.glassInnerTop,
                    innerBottom: colors.glassInnerBottom,
                  ),
            child: Container(
              padding: widget.padding,
              decoration: BoxDecoration(
                color: fill,
                borderRadius: radius,
                border: Border.all(color: colors.glassEdge, width: 1),
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );

    if (widget.onTap != null) {
      content = Semantics(
        button: true,
        label: widget.semanticLabel,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _pressed && !disableAnimations ? 0.98 : 1.0,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: content,
          ),
        ),
      );
    }

    return content;
  }
}

class _GlassEdgePainter extends CustomPainter {
  const _GlassEdgePainter({
    required this.borderRadius,
    required this.innerTop,
    required this.innerBottom,
  });

  final double borderRadius;
  final Color innerTop;
  final Color innerBottom;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final topLine = Paint()
      ..color = innerTop
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final bottomLine = Paint()
      ..color = innerBottom
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    canvas.save();
    canvas.clipRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(borderRadius)),
    );
    canvas.drawLine(
      Offset(borderRadius * 0.4, 0.5),
      Offset(size.width - borderRadius * 0.4, 0.5),
      topLine,
    );
    canvas.drawLine(
      Offset(borderRadius * 0.4, size.height - 0.5),
      Offset(size.width - borderRadius * 0.4, size.height - 0.5),
      bottomLine,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GlassEdgePainter oldDelegate) {
    return oldDelegate.borderRadius != borderRadius ||
        oldDelegate.innerTop != innerTop ||
        oldDelegate.innerBottom != innerBottom;
  }
}

class _GlassSheenPainter extends CustomPainter {
  const _GlassSheenPainter({
    required this.borderRadius,
    required this.innerTop,
    required this.innerBottom,
    required this.isDark,
  });

  final double borderRadius;
  final Color innerTop;
  final Color innerBottom;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    canvas.save();
    canvas.clipRRect(rrect);

    // Top-left white highlight sheen
    final topLeftPaint = Paint()
      ..shader = RadialGradient(
        center: Alignment.topLeft,
        radius: 1.1,
        colors: [
          Color.fromRGBO(255, 255, 255, isDark ? 0.10 : 0.35),
          const Color.fromRGBO(255, 255, 255, 0.0),
        ],
        stops: const [0.0, 0.65],
      ).createShader(rect);
    canvas.drawRect(rect, topLeftPaint);

    // Bottom-right rose sheen
    final bottomRightPaint = Paint()
      ..shader = RadialGradient(
        center: Alignment.bottomRight,
        radius: 1.0,
        colors: [
          const Color.fromRGBO(208, 113, 129, 0.16),
          const Color.fromRGBO(208, 113, 129, 0.0),
        ],
        stops: const [0.0, 0.7],
      ).createShader(rect);
    canvas.drawRect(rect, bottomRightPaint);

    // Inner top/bottom hairline
    canvas.drawLine(
      Offset(borderRadius * 0.4, 0.5),
      Offset(size.width - borderRadius * 0.4, 0.5),
      Paint()
        ..color = innerTop
        ..strokeWidth = 1,
    );
    canvas.drawLine(
      Offset(borderRadius * 0.4, size.height - 0.5),
      Offset(size.width - borderRadius * 0.4, size.height - 0.5),
      Paint()
        ..color = innerBottom
        ..strokeWidth = 1,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GlassSheenPainter oldDelegate) {
    return oldDelegate.borderRadius != borderRadius ||
        oldDelegate.innerTop != innerTop ||
        oldDelegate.innerBottom != innerBottom ||
        oldDelegate.isDark != isDark;
  }
}
