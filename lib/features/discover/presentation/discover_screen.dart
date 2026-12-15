import 'package:flutter/material.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_glass.dart';
import '../../../../shared/components/nafees_typography.dart';
import 'widgets/daily_spin_demo.dart';
import 'widgets/mystery_cups_demo.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final topSafe = MediaQuery.viewPaddingOf(context).top;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        NafeesSpacing.mainHorizontal,
        (topSafe > 16 ? topSafe : 16) + 12,
        NafeesSpacing.mainHorizontal,
        NafeesSpacing.scrollBottomPadding,
      ),
      children: [
        NafeesSectionHeading(
          eyebrow: l10n.navDiscover,
          title: l10n.discoverSectionTitle,
          subtitle: l10n.discoverPageSub,
        ),
        NafeesGlassContainer(
          sheen: true,
          borderRadius: NafeesRadii.insightCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          child: Text(
            l10n.discoverPlaceholderNote,
            style: NafeesTypography.sans(
              fontSize: 13,
              height: 1.55,
              color: colors.mutedForeground,
            ),
          ),
        ),
        const SizedBox(height: 28),
        NafeesSectionHeading(title: l10n.dailySpinTitle),
        NafeesGlassContainer(
          strong: true,
          borderRadius: NafeesRadii.articleCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          child: const DailySpinDemo(),
        ),
        const SizedBox(height: 28),
        NafeesSectionHeading(title: l10n.mysteryCupsTitle),
        NafeesGlassContainer(
          strong: true,
          borderRadius: NafeesRadii.articleCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          child: const MysteryCupsDemo(),
        ),
      ],
    );
  }
}
