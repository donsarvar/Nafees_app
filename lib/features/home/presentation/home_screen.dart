import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/constants/nafees_assets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_buttons.dart';
import '../../../../shared/components/nafees_glass.dart';
import '../../../../shared/components/nafees_progress_bar.dart';
import '../../../../shared/components/nafees_typography.dart';
import 'widgets/discovery_card.dart';
import 'widgets/home_sheets.dart';
import 'widgets/theme_selector.dart';
import 'widgets/weekly_journey_card.dart';

/// NAFEES Home Screen implementing the 10-section visual reference from
/// `src/routes/index.tsx` and `NAFEES_MASTER_DESIGN_SYSTEM.md` §12.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final bool _ownsScrollController;
  late final AnimationController _floatController;
  bool _scrolled = false;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _ownsScrollController = widget.scrollController == null;
    _scrollController = widget.scrollController ?? ScrollController();
    _scrollController.addListener(_handleScroll);

    _floatController = AnimationController(
      vsync: this,
      duration: NafeesMotion.floatDuration,
    )..repeat(reverse: true);
  }

  void _handleScroll() {
    final next = _scrollController.hasClients && _scrollController.offset > 12;
    if (next != _scrolled) {
      setState(() => _scrolled = next);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    if (_ownsScrollController) {
      _scrollController.dispose();
    }
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final topSafe = MediaQuery.viewPaddingOf(context).top;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Stack(
      children: [
        // Scrollable 10-section body
        CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            // Reserve space behind sticky header
            SliverToBoxAdapter(
              child: SizedBox(height: (topSafe > 16 ? topSafe : 16) + 56),
            ),

            // 02 HERO
            SliverToBoxAdapter(
              child: _HeroSection(l10n: l10n, colors: colors),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: NafeesSpacing.mainHorizontal,
              ),
              sliver: SliverList.list(
                children: [
                  // 03 TODAY'S INSIGHT
                  _TodayInsightCard(
                    l10n: l10n,
                    colors: colors,
                    onTap: () => HomeSheets.showInsight(context),
                  ),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 04 DAILY DISCOVERY
                  NafeesSectionHeading(
                    title: l10n.discoverSectionTitle,
                    subtitle: l10n.discoverSectionSub,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: DiscoveryCard(
                          title: l10n.dailySpinTitle,
                          description: l10n.dailySpinDesc,
                          cta: l10n.dailySpinCta,
                          onTap: () => HomeSheets.showSpin(context),
                          artwork: _FloatingArtwork(
                            controller: _floatController,
                            disabled: disableAnimations,
                            child: Image.asset(
                              NafeesAssets.spinWheel,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: NafeesSpacing.discoveryGridGap),
                      Expanded(
                        child: DiscoveryCard(
                          title: l10n.mysteryCupsTitle,
                          description: l10n.mysteryCupsDesc,
                          cta: l10n.mysteryCupsCta,
                          onTap: () => HomeSheets.showCups(context),
                          artwork: Transform.scale(
                            scale: 1.15,
                            child: Image.asset(
                              NafeesAssets.mysteryCups,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 05 TONIGHT'S EXPERIENCE
                  NafeesSectionHeading(
                    eyebrow: l10n.tonightSectionEyebrow,
                    title: l10n.tonightSectionTitle,
                  ),
                  _TonightExperienceCard(
                    l10n: l10n,
                    colors: colors,
                    onTap: () => HomeSheets.showTonight(context),
                  ),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 06 CONTINUE LEARNING
                  NafeesSectionHeading(
                    title: l10n.learnSectionTitle,
                    subtitle: l10n.learnSectionSub,
                    action: TextButton(
                      onPressed: () => context.go('/learn'),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(44, 44),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.seeAllAction,
                            style: NafeesTypography.sans(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colors.ruby,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            LucideIcons.arrowRight,
                            size: 16,
                            color: colors.ruby,
                          ),
                        ],
                      ),
                    ),
                  ),
                  _ContinueLearningCard(
                    l10n: l10n,
                    colors: colors,
                    saved: _saved,
                    onToggleBookmark: () => setState(() => _saved = !_saved),
                    onOpenArticle: () => HomeSheets.showArticle(context),
                  ),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 07 COUPLE
                  _CoupleCard(
                    l10n: l10n,
                    colors: colors,
                    floatController: _floatController,
                    disableAnimations: disableAnimations,
                    onTap: () => HomeSheets.showCouple(context),
                  ),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 08 CYCLE CENTER
                  NafeesSectionHeading(title: l10n.wellnessSectionTitle),
                  _CycleCenterCard(
                    l10n: l10n,
                    colors: colors,
                    onTap: () => HomeSheets.showCycle(context),
                  ),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 09 PROGRESS
                  NafeesSectionHeading(
                    title: l10n.journeySectionTitle,
                    subtitle: l10n.journeySectionSub,
                  ),
                  const WeeklyJourneyCard(),
                  const SizedBox(height: NafeesSpacing.sectionGap),

                  // 10 APPEARANCE & FOOTER TAGLINE
                  NafeesSectionHeading(title: l10n.appearanceTitle),
                  const ThemeSelector(),
                  const SizedBox(height: 24),
                  Text(
                    l10n.philosophyTagline,
                    textAlign: TextAlign.center,
                    style: NafeesTypography.sans(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 3.4,
                      color: colors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: NafeesSpacing.scrollBottomPadding),
                ],
              ),
            ),
          ],
        ),

        // 01 STICKY HEADER
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _StickyHeader(
            scrolled: _scrolled,
            topSafe: topSafe,
            l10n: l10n,
            colors: colors,
            onNotifications: () => HomeSheets.showNotifications(context),
            onProfile: () => HomeSheets.showProfile(context),
          ),
        ),
      ],
    );
  }
}

class _StickyHeader extends StatelessWidget {
  const _StickyHeader({
    required this.scrolled,
    required this.topSafe,
    required this.l10n,
    required this.colors,
    required this.onNotifications,
    required this.onProfile,
  });

  final bool scrolled;
  final double topSafe;
  final AppLocalizations l10n;
  final NafeesColors colors;
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final topPad = topSafe > 16 ? topSafe : 16.0;
    final row = Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.appTitle,
                style: NafeesTypography.display(
                  fontSize: 30,
                  height: 1.0,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.brandTagline,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: NafeesTypography.sans(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 3.06,
                  color: colors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        NafeesGlassIconButton(
          semanticLabel: l10n.notificationsLabel,
          showDot: true,
          onPressed: onNotifications,
          icon: const Icon(LucideIcons.bell, size: 18),
        ),
        const SizedBox(width: 8),
        NafeesGlassIconButton(
          semanticLabel: l10n.profileLabel,
          onPressed: onProfile,
          icon: const Icon(LucideIcons.user, size: 18),
        ),
      ],
    );

    if (!scrolled) {
      return Padding(
        padding: EdgeInsets.fromLTRB(
          NafeesSpacing.headerHorizontal,
          topPad,
          NafeesSpacing.headerHorizontal,
          12,
        ),
        child: row,
      );
    }

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        bottom: Radius.circular(NafeesRadii.headerScrolledBottom),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.fromLTRB(
            NafeesSpacing.headerHorizontal,
            topPad,
            NafeesSpacing.headerHorizontal,
            12,
          ),
          decoration: BoxDecoration(
            color: colors.glass,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(NafeesRadii.headerScrolledBottom),
            ),
            border: Border(
              left: BorderSide(color: colors.glassEdge),
              right: BorderSide(color: colors.glassEdge),
              bottom: BorderSide(color: colors.glassEdge),
            ),
            boxShadow: colors.glassShadows,
          ),
          child: row,
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.l10n, required this.colors});

  final AppLocalizations l10n;
  final NafeesColors colors;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final headlineSize = w < 380 ? 40.0 : 46.0;

        return ClipRect(
          child: Stack(
            children: [
              // Right-shifted silk + ruby sphere artwork filling hero bounds
              Positioned.fill(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned(
                      top: 0,
                      bottom: 0,
                      right: -w * 0.30,
                      width: w * 0.95,
                      child: Opacity(
                        opacity: colors.isDark ? 0.80 : 1.0,
                        child: Image.asset(
                          NafeesAssets.heroSilk,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Horizontal fade matching --gradient-hero-fade
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          stops: const [0.0, 0.25, 0.50, 0.80],
                          colors: [
                            colors.background,
                            colors.background,
                            colors.background.withValues(alpha: 0.60),
                            colors.background.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                    // 96px bottom fade to page background
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 96,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              colors.background,
                              colors.background.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Non-positioned foreground text determines hero height (>= 460)
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 460),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: w * 0.80),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: NafeesSpacing.headerHorizontal,
                        vertical: 28,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          NafeesEyebrow(l10n.heroEyebrow),
                          const SizedBox(height: 12),
                          Text.rich(
                            TextSpan(
                              style: NafeesTypography.display(
                                fontSize: headlineSize,
                                height: 0.98,
                                fontWeight: FontWeight.w600,
                                color: colors.primary,
                              ),
                              children: [
                                TextSpan(text: l10n.heroHeadlineLead),
                                TextSpan(
                                  text: l10n.heroHeadlineEmphasis,
                                  style: NafeesTypography.display(
                                    fontSize: headlineSize,
                                    height: 0.98,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FontStyle.italic,
                                    color: colors.ruby,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.heroBody,
                            style: NafeesTypography.sans(
                              fontSize: 13.5,
                              height: 1.62,
                              color: colors.mutedForeground,
                            ),
                          ),
                          const SizedBox(height: 24),
                          NafeesPrimaryButton(
                            label: l10n.heroCta,
                            leadingLeftPadding: 6,
                            leading: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: colors.primaryButtonText.withValues(
                                  alpha: 0.20,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                LucideIcons.sparkles,
                                size: 16,
                                color: colors.primaryButtonText,
                              ),
                            ),
                            onPressed: () => HomeSheets.showTonight(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TodayInsightCard extends StatelessWidget {
  const _TodayInsightCard({
    required this.l10n,
    required this.colors,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final NafeesColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return NafeesGlassContainer(
      sheen: true,
      borderRadius: NafeesRadii.insightCard,
      padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
      semanticLabel: l10n.insightEyebrow,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: colors.blush,
                  shape: BoxShape.circle,
                ),
                child: Icon(LucideIcons.sparkles, size: 14, color: colors.ruby),
              ),
              const SizedBox(width: 8),
              Expanded(child: NafeesEyebrow(l10n.insightEyebrow)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.insightTitle,
            style: NafeesTypography.display(
              fontSize: 25,
              height: 1.25,
              fontWeight: FontWeight.w600,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.insightBody,
            style: NafeesTypography.sans(
              fontSize: 13,
              height: 1.6,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.insightCta,
                style: NafeesTypography.sans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colors.ruby,
                ),
              ),
              const SizedBox(width: 6),
              Icon(LucideIcons.arrowRight, size: 16, color: colors.ruby),
            ],
          ),
        ],
      ),
    );
  }
}

class _TonightExperienceCard extends StatelessWidget {
  const _TonightExperienceCard({
    required this.l10n,
    required this.colors,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final NafeesColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: l10n.tonightTitle,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(NafeesRadii.tonightCard),
            boxShadow: colors.ctaShadows,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(NafeesRadii.tonightCard),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(NafeesAssets.tonightSilk, fit: BoxFit.cover),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        colors.plum,
                        colors.plum.withValues(alpha: 0.50),
                        colors.plum.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      NafeesRadii.tonightInnerPanel,
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colors.plum.withValues(alpha: 0.30),
                          borderRadius: BorderRadius.circular(
                            NafeesRadii.tonightInnerPanel,
                          ),
                          border: Border.all(color: colors.glassEdge),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            NafeesEyebrow(l10n.tonightMeta, color: colors.gold),
                            const SizedBox(height: 4),
                            Text(
                              l10n.tonightTitle,
                              style: NafeesTypography.display(
                                fontSize: 26,
                                height: 1.2,
                                fontWeight: FontWeight.w600,
                                color: colors.ivory,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.tonightDesc,
                              style: NafeesTypography.sans(
                                fontSize: 12.5,
                                height: 1.5,
                                color: colors.ivory.withValues(alpha: 0.80),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              constraints: const BoxConstraints(minHeight: 40),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: colors.ivory,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      l10n.tonightCta,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: NafeesTypography.sans(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: colors.isDark
                                            ? colors.plum
                                            : colors.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Icon(
                                    LucideIcons.arrowRight,
                                    size: 16,
                                    color: colors.isDark
                                        ? colors.plum
                                        : colors.primary,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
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

class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard({
    required this.l10n,
    required this.colors,
    required this.saved,
    required this.onToggleBookmark,
    required this.onOpenArticle,
  });

  final AppLocalizations l10n;
  final NafeesColors colors;
  final bool saved;
  final VoidCallback onToggleBookmark;
  final VoidCallback onOpenArticle;

  @override
  Widget build(BuildContext context) {
    return NafeesGlassContainer(
      strong: true,
      borderRadius: NafeesRadii.articleCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: onOpenArticle,
            child: SizedBox(
              height: 176,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(NafeesAssets.articleHands, fit: BoxFit.cover),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: NafeesGlassContainer(
                      borderRadius: 999,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      child: Text(
                        l10n.inProgressBadge,
                        style: NafeesTypography.sans(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.8,
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: onOpenArticle,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            NafeesEyebrow(
                              l10n.articleCategory,
                              color: colors.mutedForeground,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l10n.articleTitle,
                              style: NafeesTypography.display(
                                fontSize: 24,
                                height: 1.2,
                                fontWeight: FontWeight.w600,
                                color: colors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    NafeesGlassIconButton(
                      semanticLabel: saved
                          ? l10n.bookmarkRemoveLabel
                          : l10n.bookmarkAddLabel,
                      onPressed: onToggleBookmark,
                      icon: Icon(
                        saved ? Icons.bookmark : LucideIcons.bookmark,
                        size: 16,
                        color: saved ? colors.ruby : colors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.articleDesc,
                  style: NafeesTypography.sans(
                    fontSize: 13,
                    height: 1.6,
                    color: colors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      LucideIcons.clock,
                      size: 14,
                      color: colors.mutedForeground,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.articleReadTime,
                      style: NafeesTypography.sans(
                        fontSize: 12,
                        color: colors.mutedForeground,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(child: NafeesProgressBar(value: 42)),
                    const SizedBox(width: 12),
                    Text(
                      '42%',
                      style: NafeesTypography.sans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CoupleCard extends StatelessWidget {
  const _CoupleCard({
    required this.l10n,
    required this.colors,
    required this.floatController,
    required this.disableAnimations,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final NafeesColors colors;
  final AnimationController floatController;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return NafeesGlassContainer(
      sheen: true,
      borderRadius: NafeesRadii.coupleCard,
      padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
      semanticLabel: l10n.coupleTitle,
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NafeesEyebrow(l10n.coupleEyebrow),
                const SizedBox(height: 6),
                Text(
                  l10n.coupleTitle,
                  style: NafeesTypography.display(
                    fontSize: 27,
                    height: 1.05,
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.coupleDesc,
                  style: NafeesTypography.sans(
                    fontSize: 12.5,
                    height: 1.55,
                    color: colors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.blush,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.link2, size: 12, color: colors.primary),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.coupleStatusDisconnected,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: NafeesTypography.sans(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                NafeesPrimaryButton(label: l10n.coupleCta, onPressed: onTap),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 120,
            height: 160,
            child: _FloatingArtwork(
              controller: floatController,
              disabled: disableAnimations,
              child: Image.asset(NafeesAssets.coupleForms, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}

class _CycleCenterCard extends StatelessWidget {
  const _CycleCenterCard({
    required this.l10n,
    required this.colors,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final NafeesColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: l10n.cycleTitle,
      child: InkWell(
        borderRadius: BorderRadius.circular(NafeesRadii.cycleCard),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(NafeesSpacing.cycleCardPadding),
          decoration: BoxDecoration(
            gradient: colors.blushGradient,
            borderRadius: BorderRadius.circular(NafeesRadii.cycleCard),
            border: Border.all(color: colors.border),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 110,
                height: 112,
                child: Image.asset(
                  NafeesAssets.cycleCalendar,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          LucideIcons.lock,
                          size: 12,
                          color: colors.mutedForeground,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: NafeesEyebrow(
                            l10n.privateBadge,
                            color: colors.mutedForeground,
                            letterSpacing: 2.1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.cycleTitle,
                      style: NafeesTypography.display(
                        fontSize: 25,
                        height: 1.2,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.cycleDesc,
                      style: NafeesTypography.sans(
                        fontSize: 12.5,
                        height: 1.55,
                        color: colors.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.cycleCta,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: NafeesTypography.sans(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colors.ruby,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          LucideIcons.arrowRight,
                          size: 16,
                          color: colors.ruby,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloatingArtwork extends StatelessWidget {
  const _FloatingArtwork({
    required this.controller,
    required this.disabled,
    required this.child,
  });

  final AnimationController controller;
  final bool disabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (disabled) return child;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(controller.value);
        return Transform.translate(offset: Offset(0, -6.0 * t), child: child);
      },
      child: child,
    );
  }
}
