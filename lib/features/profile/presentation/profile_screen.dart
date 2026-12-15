import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_glass.dart';
import '../../../../shared/components/nafees_typography.dart';
import '../../home/presentation/widgets/language_selector.dart';
import '../../home/presentation/widgets/theme_selector.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
          eyebrow: l10n.navProfile,
          title: l10n.profileSheetTitle,
          subtitle: l10n.profilePageSub,
        ),
        NafeesGlassContainer(
          sheen: true,
          borderRadius: NafeesRadii.insightCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: colors.rubyGradient,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  l10n.demoUserName.isNotEmpty
                      ? l10n.demoUserName[0].toUpperCase()
                      : 'N',
                  style: NafeesTypography.display(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: colors.primaryButtonText,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.demoUserName,
                      style: NafeesTypography.display(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.demoUserSubtitle,
                      style: NafeesTypography.sans(
                        fontSize: 12,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        NafeesSectionHeading(title: l10n.appearanceTitle),
        const ThemeSelector(),
        const SizedBox(height: 28),
        NafeesSectionHeading(title: l10n.languageTitle),
        const LanguageSelector(),
        const SizedBox(height: 28),
        NafeesGlassContainer(
          strong: true,
          borderRadius: NafeesRadii.cycleCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          onTap: () => context.push('/cycle'),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colors.blush,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  LucideIcons.calendarHeart,
                  size: 20,
                  color: colors.ruby,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NafeesEyebrow(
                      l10n.privateBadge,
                      color: colors.mutedForeground,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.cycleTitle,
                      style: NafeesTypography.display(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(LucideIcons.chevronRight, color: colors.ruby),
            ],
          ),
        ),
      ],
    );
  }
}
