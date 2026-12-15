import 'package:flutter/material.dart';

import '../../app/theme/nafees_theme.dart';
import '../../app/theme/nafees_tokens.dart';

/// Uppercase editorial eyebrow (`Eyebrow` primitive).
class NafeesEyebrow extends StatelessWidget {
  const NafeesEyebrow(
    this.text, {
    super.key,
    this.color,
    this.letterSpacing = 2.3,
  });

  final String text;
  final Color? color;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    // In dark mode on dark surfaces, ruby (#D14A65) is slightly low for 10.5px;
    // callers can pass colors.primary or colors.gold where higher contrast is needed.
    return Text(
      text.toUpperCase(),
      style: NafeesTypography.sans(
        fontSize: 10.5,
        fontWeight: FontWeight.w600,
        letterSpacing: letterSpacing,
        color: color ?? colors.ruby,
      ),
    );
  }
}

/// Section header with optional eyebrow, Cormorant display title, subtitle,
/// and right-aligned action (`SectionHeading` primitive).
class NafeesSectionHeading extends StatelessWidget {
  const NafeesSectionHeading({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.action,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    return Padding(
      padding: const EdgeInsets.only(
        bottom: NafeesSpacing.sectionHeadingBottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (eyebrow != null) ...[
                  NafeesEyebrow(eyebrow!),
                  const SizedBox(height: 4),
                ],
                Text(
                  title,
                  style: NafeesTypography.display(
                    fontSize: 28,
                    height: 1.05,
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: NafeesTypography.sans(
                      fontSize: 13,
                      color: colors.mutedForeground,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (action != null) ...[const SizedBox(width: 12), action!],
        ],
      ),
    );
  }
}
