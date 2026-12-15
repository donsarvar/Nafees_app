import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/constants/nafees_assets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_buttons.dart';
import '../../../../shared/components/nafees_progress_bar.dart';
import '../../../../shared/components/nafees_sheet.dart';
import '../../../../shared/components/nafees_typography.dart';
import '../../../discover/presentation/widgets/daily_spin_demo.dart';
import '../../../discover/presentation/widgets/mystery_cups_demo.dart';
import 'language_selector.dart';
import 'theme_selector.dart';

abstract final class HomeSheets {
  static Future<void> showNotifications(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final items = [
      (title: l10n.notifTitle1, desc: l10n.notifDesc1, time: l10n.notifTime1),
      (title: l10n.notifTitle2, desc: l10n.notifDesc2, time: l10n.notifTime2),
      (title: l10n.notifTitle3, desc: l10n.notifDesc3, time: l10n.notifTime3),
    ];

    return showNafeesSheet(
      context: context,
      title: l10n.notificationsLabel,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: items.map((item) {
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.blush.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(NafeesRadii.sheetRow),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colors.card,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(LucideIcons.heart, size: 16, color: colors.ruby),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: NafeesTypography.sans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: colors.foreground,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.desc,
                        style: NafeesTypography.sans(
                          fontSize: 12,
                          color: colors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  item.time,
                  style: NafeesTypography.sans(
                    fontSize: 10,
                    color: colors.mutedForeground,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  static Future<void> showProfile(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;

    return showNafeesSheet(
      context: context,
      title: l10n.profileSheetTitle,
      builder: (_) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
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
                    fontSize: 26,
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
          const SizedBox(height: 20),
          Text(
            l10n.appearanceTitle,
            style: NafeesTypography.sans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 8),
          const ThemeSelector(),
          const SizedBox(height: 16),
          Text(
            l10n.languageTitle,
            style: NafeesTypography.sans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 8),
          const LanguageSelector(),
        ],
      ),
    );
  }

  static Future<void> showSpin(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return showNafeesSheet(
      context: context,
      title: l10n.dailySpinTitle,
      builder: (_) => const DailySpinDemo(),
    );
  }

  static Future<void> showCups(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return showNafeesSheet(
      context: context,
      title: l10n.mysteryCupsTitle,
      builder: (_) => const MysteryCupsDemo(),
    );
  }

  static Future<void> showInsight(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    return showNafeesSheet(
      context: context,
      title: l10n.insightEyebrow,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.insightTitle,
            style: NafeesTypography.display(
              fontSize: 21,
              height: 1.35,
              fontWeight: FontWeight.w600,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.insightSheetBody,
            style: NafeesTypography.sans(
              fontSize: 14,
              height: 1.6,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 20),
          NafeesPrimaryButton(
            expand: true,
            label: l10n.insightSheetAction,
            onPressed: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
  }

  static Future<void> showTonight(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final steps = [
      l10n.tonightStep1,
      l10n.tonightStep2,
      l10n.tonightStep3,
      l10n.tonightStep4,
    ];

    return showNafeesSheet(
      context: context,
      title: l10n.tonightTitle,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(NafeesRadii.sheetRow),
            child: Image.asset(
              NafeesAssets.tonightSilk,
              height: 144,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(steps.length, (i) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.blush.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(NafeesRadii.sheetRow),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: colors.card,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${i + 1}',
                      style: NafeesTypography.display(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: colors.ruby,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      steps[i],
                      style: NafeesTypography.sans(
                        fontSize: 14,
                        color: colors.foreground,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 8),
          NafeesPrimaryButton(
            expand: true,
            label: l10n.tonightBeginAction,
            onPressed: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
  }

  static Future<void> showArticle(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    return showNafeesSheet(
      context: context,
      title: l10n.articleTitle,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(NafeesRadii.sheetRow),
            child: Image.asset(
              NafeesAssets.articleHands,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          NafeesEyebrow(l10n.articleSheetMeta, color: colors.mutedForeground),
          const SizedBox(height: 12),
          Text(
            l10n.articleSheetLead,
            style: NafeesTypography.display(
              fontSize: 20,
              height: 1.35,
              fontWeight: FontWeight.w600,
              color: colors.foreground,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.articleSheetBody,
            style: NafeesTypography.sans(
              fontSize: 14,
              height: 1.6,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          const NafeesProgressBar(value: 42),
          const SizedBox(height: 20),
          NafeesPrimaryButton(
            expand: true,
            label: l10n.articleContinueAction,
            onPressed: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
  }

  static Future<void> showCouple(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    return showNafeesSheet(
      context: context,
      title: l10n.coupleSheetTitle,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Image.asset(
              NafeesAssets.coupleForms,
              width: 160,
              height: 160,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.coupleSheetDesc,
            textAlign: TextAlign.center,
            style: NafeesTypography.sans(
              fontSize: 14,
              height: 1.6,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 20),
          NafeesPrimaryButton(
            expand: true,
            leading: const Icon(LucideIcons.link2, size: 16),
            label: l10n.coupleInviteAction,
            onPressed: () {
              Navigator.of(sheetContext).pop();
              context.go('/couple');
            },
          ),
          const SizedBox(height: 8),
          NafeesGlassButton(
            expand: true,
            label: l10n.coupleLaterAction,
            onPressed: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
  }

  static Future<void> showCycle(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final items = [
      l10n.cycleTrackCycle,
      l10n.cycleTrackMood,
      l10n.cycleTrackEnergy,
      l10n.cycleTrackNotes,
    ];

    return showNafeesSheet(
      context: context,
      title: l10n.cycleTitle,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Image.asset(
              NafeesAssets.cycleCalendar,
              width: 144,
              height: 144,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.cycleSheetDesc,
            textAlign: TextAlign.center,
            style: NafeesTypography.sans(
              fontSize: 14,
              height: 1.6,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 3.1,
            children: items.map((label) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: colors.blush.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(NafeesRadii.sheetRow),
                ),
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.calendarHeart,
                      size: 16,
                      color: colors.ruby,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: NafeesTypography.sans(
                          fontSize: 14,
                          color: colors.foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          NafeesPrimaryButton(
            expand: true,
            label: l10n.cycleSetupAction,
            onPressed: () {
              Navigator.of(sheetContext).pop();
              context.push('/cycle');
            },
          ),
        ],
      ),
    );
  }
}
