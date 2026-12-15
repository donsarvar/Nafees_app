import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/nafees_theme.dart';
import '../../app/theme/nafees_tokens.dart';
import '../../l10n/app_localizations.dart';
import 'nafees_glass.dart';

/// Floating 5-tab Liquid Glass bottom navigation (`Home`, `Discover`, `Learn`,
/// `Couple`, `Profile`). Cycle Center is intentionally NOT a tab per Spec §4.1.
class NafeesBottomNav extends StatelessWidget {
  const NafeesBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;

    final items = [
      (label: l10n.navHome, icon: LucideIcons.home),
      (label: l10n.navDiscover, icon: LucideIcons.compass),
      (label: l10n.navLearn, icon: LucideIcons.bookOpen),
      (label: l10n.navCouple, icon: LucideIcons.users),
      (label: l10n.navProfile, icon: LucideIcons.user),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        NafeesSpacing.bottomNavInsetX,
        0,
        NafeesSpacing.bottomNavInsetX,
        bottomPadding > 12 ? bottomPadding : 12,
      ),
      child: NafeesGlassContainer(
        borderRadius: NafeesRadii.bottomNav,
        padding: const EdgeInsets.all(NafeesSpacing.bottomNavPadding),
        child: Row(
          children: List.generate(items.length, (i) {
            final item = items[i];
            final active = i == currentIndex;
            return Expanded(
              child: Semantics(
                button: true,
                selected: active,
                label: item.label,
                child: InkWell(
                  borderRadius: BorderRadius.circular(NafeesRadii.navItem),
                  onTap: () => onSelect(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    constraints: const BoxConstraints(
                      minHeight: NafeesSpacing.bottomNavItemMinHeight,
                    ),
                    decoration: BoxDecoration(
                      color: active ? colors.blush : Colors.transparent,
                      borderRadius: BorderRadius.circular(NafeesRadii.navItem),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 6,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          size: 20,
                          color: active ? colors.ruby : colors.mutedForeground,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: NafeesTypography.sans(
                            fontSize: 11,
                            fontWeight: active
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: active
                                ? colors.primary
                                : colors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
