import 'package:flutter/material.dart';

/// Canonical NAFEES Design System v1.1 tokens.
///
/// Colors are derived from the canonical OKLCH values in
/// `docs/NAFEES_DESIGN_TOKENS.json` (v1.1) and `src/styles.css`.
/// Light mode is the default; Dark mode is individually tuned.
@immutable
class NafeesColors extends ThemeExtension<NafeesColors> {
  const NafeesColors({
    required this.background,
    required this.foreground,
    required this.card,
    required this.cardForeground,
    required this.popover,
    required this.popoverForeground,
    required this.primary,
    required this.primaryForeground,
    required this.secondary,
    required this.secondaryForeground,
    required this.muted,
    required this.mutedForeground,
    required this.accent,
    required this.accentForeground,
    required this.destructive,
    required this.destructiveForeground,
    required this.border,
    required this.input,
    required this.ring,
    required this.ruby,
    required this.rose,
    required this.plum,
    required this.gold,
    required this.blush,
    required this.ivory,
    required this.glass,
    required this.glassStrong,
    required this.glassEdge,
    required this.stage,
    required this.rubyGradient,
    required this.blushGradient,
    required this.pageGlowTopRight,
    required this.pageGlowLeftMid,
    required this.glassShadowColor,
    required this.glassShadowAmbient,
    required this.ctaShadowColor,
    required this.glassInnerTop,
    required this.glassInnerBottom,
    required this.isDark,
  });

  final Color background;
  final Color foreground;
  final Color card;
  final Color cardForeground;
  final Color popover;
  final Color popoverForeground;
  final Color primary;
  final Color primaryForeground;
  final Color secondary;
  final Color secondaryForeground;
  final Color muted;
  final Color mutedForeground;
  final Color accent;
  final Color accentForeground;
  final Color destructive;
  final Color destructiveForeground;
  final Color border;
  final Color input;
  final Color ring;

  // Brand accents
  final Color ruby;
  final Color rose;
  final Color plum;
  final Color gold;
  final Color blush;
  final Color ivory;

  // Liquid Glass
  final Color glass;
  final Color glassStrong;
  final Color glassEdge;
  final Color stage;

  // Gradients & shadows
  final LinearGradient rubyGradient;
  final LinearGradient blushGradient;
  final Color pageGlowTopRight;
  final Color pageGlowLeftMid;
  final Color glassShadowColor;
  final Color glassShadowAmbient;
  final Color ctaShadowColor;
  final Color glassInnerTop;
  final Color glassInnerBottom;
  final bool isDark;

  /// Light theme tokens (default).
  static const NafeesColors light = NafeesColors(
    background: Color(0xFFF8EFEC),
    foreground: Color(0xFF391522),
    card: Color(0xFFFFFFFF),
    cardForeground: Color(0xFF391522),
    popover: Color(0xFFFEF9F8),
    popoverForeground: Color(0xFF391522),
    primary: Color(0xFF661531),
    primaryForeground: Color(0xFFF8EBE9),
    secondary: Color(0xFFFAE3E4),
    secondaryForeground: Color(0xFF661531),
    muted: Color(0xFFF7E5E4),
    mutedForeground: Color(0xFF786268),
    accent: Color(0xFFFAE3E4),
    accentForeground: Color(0xFF661531),
    destructive: Color(0xFFBC1F4F),
    destructiveForeground: Color(0xFFF8F8F8),
    border: Color(0xFFE8D6D8),
    input: Color(0xFFE8D6D8),
    ring: Color(0xFFB11F4B),
    ruby: Color(0xFFB11F4B),
    rose: Color(0xFFD07181),
    plum: Color(0xFF501F38),
    gold: Color(0xFFD8AA7E),
    blush: Color(0xFFFAE3E4),
    ivory: Color(0xFFF5E8E4),
    glass: Color.fromRGBO(255, 255, 255, 0.72),
    glassStrong: Color.fromRGBO(255, 255, 255, 0.88),
    glassEdge: Color.fromRGBO(255, 255, 255, 0.75),
    stage: Color(0xFFF1CDD0),
    rubyGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      stops: [0.0, 0.6, 1.0],
      colors: [Color(0xFF661531), Color(0xFFB11F4B), Color(0xFFD05A6E)],
    ),
    blushGradient: LinearGradient(
      begin: Alignment(-0.4, -1.0),
      end: Alignment(0.4, 1.0),
      colors: [Color(0xFFFFF8F6), Color(0xFFFDE2E3)],
    ),
    pageGlowTopRight: Color.fromRGBO(254, 218, 221, 0.90),
    pageGlowLeftMid: Color.fromRGBO(255, 233, 221, 0.80),
    glassShadowColor: Color.fromRGBO(102, 21, 49, 0.22),
    glassShadowAmbient: Color.fromRGBO(102, 21, 49, 0.08),
    ctaShadowColor: Color.fromRGBO(177, 31, 75, 0.55),
    glassInnerTop: Color.fromRGBO(255, 255, 255, 0.90),
    glassInnerBottom: Color.fromRGBO(208, 113, 129, 0.08),
    isDark: false,
  );

  /// Dark theme tokens (individually tuned deep plum, not an inversion).
  static const NafeesColors dark = NafeesColors(
    background: Color(0xFF220A17),
    foreground: Color(0xFFF5E8E4),
    card: Color(0xFF371423),
    cardForeground: Color(0xFFF5E8E4),
    popover: Color(0xFF301020),
    popoverForeground: Color(0xFFF5E8E4),
    primary: Color(0xFFF6C2C1),
    primaryForeground: Color(0xFF3E0C20),
    secondary: Color(0xFF431827),
    secondaryForeground: Color(0xFFF5E8E4),
    muted: Color(0xFF391B28),
    mutedForeground: Color(0xFFC0A2A4),
    accent: Color(0xFF4D1928),
    accentForeground: Color(0xFFF5E8E4),
    destructive: Color(0xFFBC1F4F),
    destructiveForeground: Color(0xFFF8F8F8),
    border: Color.fromRGBO(245, 232, 228, 0.12),
    input: Color.fromRGBO(245, 232, 228, 0.15),
    ring: Color(0xFFD07181),
    ruby: Color(0xFFD14A65),
    rose: Color(0xFFE08795),
    plum: Color(0xFF501F38),
    gold: Color(0xFFDFB585),
    blush: Color(0xFF491D2C),
    ivory: Color(0xFFF5E8E4),
    glass: Color.fromRGBO(63, 27, 42, 0.55),
    glassStrong: Color.fromRGBO(58, 22, 37, 0.82),
    glassEdge: Color.fromRGBO(255, 255, 255, 0.12),
    stage: Color(0xFF13040B),
    rubyGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      stops: [0.0, 0.6, 1.0],
      colors: [Color(0xFF861F43), Color(0xFFC6375C), Color(0xFFDE6676)],
    ),
    blushGradient: LinearGradient(
      begin: Alignment(-0.4, -1.0),
      end: Alignment(0.4, 1.0),
      colors: [Color(0xFF3C1928), Color(0xFF501C2B)],
    ),
    pageGlowTopRight: Color.fromRGBO(109, 23, 49, 0.60),
    pageGlowLeftMid: Color.fromRGBO(71, 27, 58, 0.60),
    glassShadowColor: Color.fromRGBO(0, 0, 0, 0.60),
    glassShadowAmbient: Color.fromRGBO(0, 0, 0, 0.30),
    ctaShadowColor: Color.fromRGBO(209, 74, 101, 0.50),
    glassInnerTop: Color.fromRGBO(255, 255, 255, 0.10),
    glassInnerBottom: Color.fromRGBO(209, 74, 101, 0.15),
    isDark: true,
  );

  Color get primaryButtonText => isDark ? foreground : primaryForeground;

  List<BoxShadow> get glassShadows => [
    BoxShadow(
      color: glassShadowColor,
      blurRadius: isDark ? 34 : 30,
      spreadRadius: isDark ? -14 : -12,
      offset: isDark ? const Offset(0, 14) : const Offset(0, 10),
    ),
    BoxShadow(
      color: glassShadowAmbient,
      blurRadius: isDark ? 8 : 6,
      spreadRadius: -2,
      offset: const Offset(0, 2),
    ),
  ];

  List<BoxShadow> get ctaShadows => [
    BoxShadow(
      color: ctaShadowColor,
      blurRadius: 28,
      spreadRadius: -10,
      offset: const Offset(0, 12),
    ),
  ];

  @override
  NafeesColors copyWith({
    Color? background,
    Color? foreground,
    Color? card,
    Color? cardForeground,
    Color? popover,
    Color? popoverForeground,
    Color? primary,
    Color? primaryForeground,
    Color? secondary,
    Color? secondaryForeground,
    Color? muted,
    Color? mutedForeground,
    Color? accent,
    Color? accentForeground,
    Color? destructive,
    Color? destructiveForeground,
    Color? border,
    Color? input,
    Color? ring,
    Color? ruby,
    Color? rose,
    Color? plum,
    Color? gold,
    Color? blush,
    Color? ivory,
    Color? glass,
    Color? glassStrong,
    Color? glassEdge,
    Color? stage,
    LinearGradient? rubyGradient,
    LinearGradient? blushGradient,
    Color? pageGlowTopRight,
    Color? pageGlowLeftMid,
    Color? glassShadowColor,
    Color? glassShadowAmbient,
    Color? ctaShadowColor,
    Color? glassInnerTop,
    Color? glassInnerBottom,
    bool? isDark,
  }) {
    return NafeesColors(
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      card: card ?? this.card,
      cardForeground: cardForeground ?? this.cardForeground,
      popover: popover ?? this.popover,
      popoverForeground: popoverForeground ?? this.popoverForeground,
      primary: primary ?? this.primary,
      primaryForeground: primaryForeground ?? this.primaryForeground,
      secondary: secondary ?? this.secondary,
      secondaryForeground: secondaryForeground ?? this.secondaryForeground,
      muted: muted ?? this.muted,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      accent: accent ?? this.accent,
      accentForeground: accentForeground ?? this.accentForeground,
      destructive: destructive ?? this.destructive,
      destructiveForeground:
          destructiveForeground ?? this.destructiveForeground,
      border: border ?? this.border,
      input: input ?? this.input,
      ring: ring ?? this.ring,
      ruby: ruby ?? this.ruby,
      rose: rose ?? this.rose,
      plum: plum ?? this.plum,
      gold: gold ?? this.gold,
      blush: blush ?? this.blush,
      ivory: ivory ?? this.ivory,
      glass: glass ?? this.glass,
      glassStrong: glassStrong ?? this.glassStrong,
      glassEdge: glassEdge ?? this.glassEdge,
      stage: stage ?? this.stage,
      rubyGradient: rubyGradient ?? this.rubyGradient,
      blushGradient: blushGradient ?? this.blushGradient,
      pageGlowTopRight: pageGlowTopRight ?? this.pageGlowTopRight,
      pageGlowLeftMid: pageGlowLeftMid ?? this.pageGlowLeftMid,
      glassShadowColor: glassShadowColor ?? this.glassShadowColor,
      glassShadowAmbient: glassShadowAmbient ?? this.glassShadowAmbient,
      ctaShadowColor: ctaShadowColor ?? this.ctaShadowColor,
      glassInnerTop: glassInnerTop ?? this.glassInnerTop,
      glassInnerBottom: glassInnerBottom ?? this.glassInnerBottom,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  NafeesColors lerp(ThemeExtension<NafeesColors>? other, double t) {
    if (other is! NafeesColors) return this;
    return NafeesColors(
      background: Color.lerp(background, other.background, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardForeground: Color.lerp(cardForeground, other.cardForeground, t)!,
      popover: Color.lerp(popover, other.popover, t)!,
      popoverForeground: Color.lerp(
        popoverForeground,
        other.popoverForeground,
        t,
      )!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryForeground: Color.lerp(
        primaryForeground,
        other.primaryForeground,
        t,
      )!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryForeground: Color.lerp(
        secondaryForeground,
        other.secondaryForeground,
        t,
      )!,
      muted: Color.lerp(muted, other.muted, t)!,
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentForeground: Color.lerp(
        accentForeground,
        other.accentForeground,
        t,
      )!,
      destructive: Color.lerp(destructive, other.destructive, t)!,
      destructiveForeground: Color.lerp(
        destructiveForeground,
        other.destructiveForeground,
        t,
      )!,
      border: Color.lerp(border, other.border, t)!,
      input: Color.lerp(input, other.input, t)!,
      ring: Color.lerp(ring, other.ring, t)!,
      ruby: Color.lerp(ruby, other.ruby, t)!,
      rose: Color.lerp(rose, other.rose, t)!,
      plum: Color.lerp(plum, other.plum, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      blush: Color.lerp(blush, other.blush, t)!,
      ivory: Color.lerp(ivory, other.ivory, t)!,
      glass: Color.lerp(glass, other.glass, t)!,
      glassStrong: Color.lerp(glassStrong, other.glassStrong, t)!,
      glassEdge: Color.lerp(glassEdge, other.glassEdge, t)!,
      stage: Color.lerp(stage, other.stage, t)!,
      rubyGradient: LinearGradient.lerp(rubyGradient, other.rubyGradient, t)!,
      blushGradient: LinearGradient.lerp(
        blushGradient,
        other.blushGradient,
        t,
      )!,
      pageGlowTopRight: Color.lerp(
        pageGlowTopRight,
        other.pageGlowTopRight,
        t,
      )!,
      pageGlowLeftMid: Color.lerp(pageGlowLeftMid, other.pageGlowLeftMid, t)!,
      glassShadowColor: Color.lerp(
        glassShadowColor,
        other.glassShadowColor,
        t,
      )!,
      glassShadowAmbient: Color.lerp(
        glassShadowAmbient,
        other.glassShadowAmbient,
        t,
      )!,
      ctaShadowColor: Color.lerp(ctaShadowColor, other.ctaShadowColor, t)!,
      glassInnerTop: Color.lerp(glassInnerTop, other.glassInnerTop, t)!,
      glassInnerBottom: Color.lerp(
        glassInnerBottom,
        other.glassInnerBottom,
        t,
      )!,
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

/// Radii, spacing, and motion tokens from NAFEES_DESIGN_TOKENS.json v1.1.
abstract final class NafeesRadii {
  static const double base = 20;
  static const double sm = 16;
  static const double md = 18;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 28;
  static const double xxxl = 32;

  static const double discoveryCard = 24;
  static const double insightCard = 26;
  static const double articleCard = 26;
  static const double progressCard = 26;
  static const double tonightCard = 28;
  static const double coupleCard = 28;
  static const double cycleCard = 28;
  static const double bottomNav = 28;
  static const double sheet = 28;
  static const double sheetRow = 28;
  static const double tonightInnerPanel = 22;
  static const double navItem = 22;
  static const double headerScrolledBottom = 24;
}

abstract final class NafeesSpacing {
  static const double headerHorizontal = 20;
  static const double mainHorizontal = 16;
  static const double sectionGap = 40;
  static const double sectionHeadingBottom = 16;
  static const double discoveryGridGap = 12;
  static const double discoveryCardPadding = 14;
  static const double featureCardPadding = 20;
  static const double cycleCardPadding = 16;
  static const double iconButtonSize = 44;
  static const double buttonMinHeight = 44;
  static const double bottomNavInsetX = 12;
  static const double bottomNavPadding = 6;
  static const double bottomNavItemMinHeight = 56;
  static const double scrollBottomPadding = 128;
  static const double sheetInset = 8;
  static const double sheetPadding = 20;
  static const double sheetPaddingBottom = 24;
}

abstract final class NafeesMotion {
  static const Duration riseDuration = Duration(milliseconds: 700);
  static const Curve riseCurve = Cubic(0.2, 0.7, 0.2, 1.0);
  static const Duration floatDuration = Duration(milliseconds: 6000);
  static const Duration spinDuration = Duration(milliseconds: 2500);
  static const Curve spinCurve = Cubic(0.15, 0.85, 0.25, 1.0);
  static const Duration spinRevealDelay = Duration(milliseconds: 2600);
  static const Duration cupRevealDuration = Duration(milliseconds: 700);
  static const Duration sheetPanelDuration = Duration(milliseconds: 500);
  static const Curve sheetPanelCurve = Cubic(0.2, 0.8, 0.2, 1.0);
  static const Duration sheetBackdropDuration = Duration(milliseconds: 300);
  static const Duration progressFillDuration = Duration(milliseconds: 700);
}

extension NafeesThemeContext on BuildContext {
  NafeesColors get nafeesColors => Theme.of(this).extension<NafeesColors>()!;
}
