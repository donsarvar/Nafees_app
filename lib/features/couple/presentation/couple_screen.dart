import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/constants/nafees_assets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_buttons.dart';
import '../../../../shared/components/nafees_glass.dart';
import '../../../../shared/components/nafees_typography.dart';
import '../../home/presentation/widgets/home_sheets.dart';

class CoupleScreen extends StatelessWidget {
  const CoupleScreen({super.key});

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
          eyebrow: l10n.coupleEyebrow,
          title: l10n.coupleTitle,
          subtitle: l10n.couplePageSub,
        ),
        NafeesGlassContainer(
          sheen: true,
          borderRadius: NafeesRadii.coupleCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          child: Column(
            children: [
              Image.asset(
                NafeesAssets.coupleForms,
                width: 150,
                height: 150,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colors.blush,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.link2, size: 14, color: colors.primary),
                    const SizedBox(width: 6),
                    Text(
                      l10n.coupleStatusDisconnected,
                      style: NafeesTypography.sans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.coupleSheetDesc,
                textAlign: TextAlign.center,
                style: NafeesTypography.sans(
                  fontSize: 13.5,
                  height: 1.55,
                  color: colors.mutedForeground,
                ),
              ),
              const SizedBox(height: 20),
              NafeesPrimaryButton(
                expand: true,
                leading: const Icon(LucideIcons.link2, size: 16),
                label: l10n.coupleInviteAction,
                onPressed: () => HomeSheets.showCouple(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        NafeesGlassContainer(
          strong: true,
          borderRadius: NafeesRadii.insightCard,
          padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.shieldCheck, size: 20, color: colors.ruby),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.coupleConsentRuleTitle,
                      style: NafeesTypography.sans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.coupleConsentRuleBody,
                      style: NafeesTypography.sans(
                        fontSize: 12.5,
                        height: 1.5,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
