import 'package:flutter/material.dart';

import '../../app/theme/nafees_theme.dart';
import '../../app/theme/nafees_tokens.dart';
import 'nafees_glass.dart';

/// 44x44 circular glass icon button (`GlassIconButton` primitive).
class NafeesGlassIconButton extends StatefulWidget {
  const NafeesGlassIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.showDot = false,
  });

  final Widget icon;
  final VoidCallback onPressed;
  final String semanticLabel;
  final bool showDot;

  @override
  State<NafeesGlassIconButton> createState() => _NafeesGlassIconButtonState();
}

class _NafeesGlassIconButtonState extends State<NafeesGlassIconButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _pressed && !disableAnimations ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOut,
          child: SizedBox(
            width: NafeesSpacing.iconButtonSize,
            height: NafeesSpacing.iconButtonSize,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                NafeesGlassContainer(
                  borderRadius: 999,
                  child: Center(
                    child: IconTheme(
                      data: IconThemeData(color: colors.primary, size: 18),
                      child: widget.icon,
                    ),
                  ),
                ),
                if (widget.showDot)
                  Positioned(
                    top: 10,
                    right: 11,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: colors.ruby,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.background, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Primary ruby-gradient CTA pill button (`PrimaryButton` primitive).
class NafeesPrimaryButton extends StatefulWidget {
  const NafeesPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.expand = false,
    this.horizontalPadding = 20,
    this.leadingLeftPadding,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Widget? trailing;
  final bool expand;
  final double horizontalPadding;
  final double? leadingLeftPadding;

  @override
  State<NafeesPrimaryButton> createState() => _NafeesPrimaryButtonState();
}

class _NafeesPrimaryButtonState extends State<NafeesPrimaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final enabled = widget.onPressed != null;

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTap: widget.onPressed,
        child: AnimatedOpacity(
          opacity: enabled ? 1.0 : 0.7,
          duration: const Duration(milliseconds: 150),
          child: AnimatedScale(
            scale: _pressed && !disableAnimations ? 0.98 : 1.0,
            duration: const Duration(milliseconds: 110),
            curve: Curves.easeOut,
            child: Container(
              width: widget.expand ? double.infinity : null,
              constraints: const BoxConstraints(
                minHeight: NafeesSpacing.buttonMinHeight,
              ),
              padding: EdgeInsets.only(
                left: widget.leadingLeftPadding ?? widget.horizontalPadding,
                right: widget.horizontalPadding,
                top: 6,
                bottom: 6,
              ),
              decoration: BoxDecoration(
                gradient: colors.rubyGradient,
                borderRadius: BorderRadius.circular(999),
                boxShadow: colors.ctaShadows,
              ),
              child: Row(
                mainAxisSize: widget.expand
                    ? MainAxisSize.max
                    : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.leading != null) ...[
                    IconTheme(
                      data: IconThemeData(
                        color: colors.primaryButtonText,
                        size: 16,
                      ),
                      child: widget.leading!,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      widget.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: NafeesTypography.sans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colors.primaryButtonText,
                      ),
                    ),
                  ),
                  if (widget.trailing != null) ...[
                    const SizedBox(width: 8),
                    IconTheme(
                      data: IconThemeData(
                        color: colors.primaryButtonText,
                        size: 16,
                      ),
                      child: widget.trailing!,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Secondary strong-glass pill button (`GlassButton` primitive).
class NafeesGlassButton extends StatelessWidget {
  const NafeesGlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.expand = false,
  });

  final String label;
  final VoidCallback onPressed;
  final Widget? leading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    return SizedBox(
      width: expand ? double.infinity : null,
      child: NafeesGlassContainer(
        strong: true,
        borderRadius: 999,
        semanticLabel: label,
        onTap: onPressed,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 24),
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leading != null) ...[
                IconTheme(
                  data: IconThemeData(color: colors.primary, size: 16),
                  child: leading!,
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: NafeesTypography.sans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
