import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_glass.dart';
import '../../../../shared/components/nafees_typography.dart';
import '../../home/presentation/widgets/home_sheets.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final topSafe = MediaQuery.viewPaddingOf(context).top;

    final categories = [
      l10n.learnCatPreparation,
      l10n.learnCatForeplay,
      l10n.learnCatPositions,
      l10n.learnCatOrgasm,
      l10n.learnCatAnatomy,
      l10n.learnCatSexualHealth,
      l10n.learnCatCommunication,
      l10n.learnCatMyths,
    ];

    return ListView(
      padding: EdgeInsets.fromLTRB(
        NafeesSpacing.mainHorizontal,
        (topSafe > 16 ? topSafe : 16) + 12,
        NafeesSpacing.mainHorizontal,
        NafeesSpacing.scrollBottomPadding,
      ),
      children: [
        NafeesSectionHeading(
          eyebrow: l10n.navLearn,
          title: l10n.learnSectionTitle,
          subtitle: l10n.learnPageSub,
        ),
        NafeesGlassContainer(
          sheen: true,
          borderRadius: NafeesRadii.articleCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          onTap: () => HomeSheets.showArticle(context),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NafeesEyebrow(l10n.inProgressBadge),
                    const SizedBox(height: 6),
                    Text(
                      l10n.articleTitle,
                      style: NafeesTypography.display(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.articleReadTime,
                      style: NafeesTypography.sans(
                        fontSize: 12,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(LucideIcons.chevronRight, color: colors.ruby),
            ],
          ),
        ),
        const SizedBox(height: 28),
        NafeesSectionHeading(title: l10n.learnCategoriesHeading),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.55,
          ),
          itemBuilder: (context, index) {
            return NafeesGlassContainer(
              strong: true,
              borderRadius: NafeesRadii.discoveryCard,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(LucideIcons.bookOpen, size: 18, color: colors.ruby),
                  Text(
                    categories[index],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: NafeesTypography.display(
                      fontSize: 19,
                      height: 1.15,
                      fontWeight: FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
