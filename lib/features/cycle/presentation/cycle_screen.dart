import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/constants/nafees_assets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_buttons.dart';
import '../../../../shared/components/nafees_glass.dart';
import '../../../../shared/components/nafees_page_backdrop.dart';
import '../../../../shared/components/nafees_typography.dart';

/// Standalone Cycle Center route (opened from Home or Profile, never a nav tab).
class CycleScreen extends StatelessWidget {
  const CycleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final topSafe = MediaQuery.viewPaddingOf(context).top;

    final trackables = [
      l10n.cycleTrackCycle,
      l10n.cycleTrackMood,
      l10n.cycleTrackEnergy,
      l10n.cycleTrackNotes,
    ];

    return Scaffold(
      backgroundColor: colors.background,
      body: NafeesPageBackdrop(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            NafeesSpacing.mainHorizontal,
            (topSafe > 16 ? topSafe : 16) + 8,
            NafeesSpacing.mainHorizontal,
            32,
          ),
          children: [
            Row(
              children: [
                NafeesGlassIconButton(
                  semanticLabel: l10n.closeLabel,
                  onPressed: () => context.pop(),
                  icon: const Icon(LucideIcons.x, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NafeesEyebrow(
                        l10n.privateBadge,
                        color: colors.mutedForeground,
                      ),
                      Text(
                        l10n.cycleTitle,
                        style: NafeesTypography.display(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
              decoration: BoxDecoration(
                gradient: colors.blushGradient,
                borderRadius: BorderRadius.circular(NafeesRadii.cycleCard),
                border: Border.all(color: colors.border),
              ),
              child: Column(
                children: [
                  Image.asset(
                    NafeesAssets.cycleCalendar,
                    width: 144,
                    height: 144,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.cyclePageSub,
                    textAlign: TextAlign.center,
                    style: NafeesTypography.sans(
                      fontSize: 13.5,
                      height: 1.55,
                      color: colors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.6,
              children: trackables.map((item) {
                return NafeesGlassContainer(
                  strong: true,
                  borderRadius: NafeesRadii.discoveryCard,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.calendarHeart,
                        size: 18,
                        color: colors.ruby,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item,
                          style: NafeesTypography.sans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            NafeesGlassContainer(
              strong: true,
              borderRadius: NafeesRadii.insightCard,
              padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.lock, size: 18, color: colors.ruby),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.cycleDisclaimer,
                      style: NafeesTypography.sans(
                        fontSize: 12.5,
                        height: 1.55,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
