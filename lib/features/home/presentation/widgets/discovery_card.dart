import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../shared/components/nafees_glass.dart';

/// Home Screen 2-column discovery card (`DiscoveryCard` in `index.tsx`).
class DiscoveryCard extends StatelessWidget {
  const DiscoveryCard({
    super.key,
    required this.title,
    required this.description,
    required this.cta,
    required this.artwork,
    required this.onTap,
  });

  final String title;
  final String description;
  final String cta;
  final Widget artwork;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    return NafeesGlassContainer(
      sheen: true,
      borderRadius: NafeesRadii.discoveryCard,
      padding: const EdgeInsets.all(NafeesSpacing.discoveryCardPadding),
      semanticLabel: title,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 128, width: double.infinity, child: artwork),
          const SizedBox(height: 4),
          Text(
            title,
            style: NafeesTypography.display(
              fontSize: 22,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            description,
            style: NafeesTypography.sans(
              fontSize: 12,
              height: 1.35,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    cta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: NafeesTypography.sans(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: colors.ruby,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Icon(LucideIcons.arrowRight, size: 14, color: colors.ruby),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
