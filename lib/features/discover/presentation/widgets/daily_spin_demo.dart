import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/constants/nafees_assets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_buttons.dart';
import '../../../../shared/components/nafees_typography.dart';

/// Interactive Daily Spin wheel demo (prototype reference for Discover).
/// Note: Uses local demo ideas until backend `/api/v1/discover/spin` is connected.
class DailySpinDemo extends StatefulWidget {
  const DailySpinDemo({super.key});

  @override
  State<DailySpinDemo> createState() => _DailySpinDemoState();
}

class _DailySpinDemoState extends State<DailySpinDemo>
    with SingleTickerProviderStateMixin {
  final Random _random = Random();
  double _turns = 0;
  bool _spinning = false;
  int? _ideaIndex;
  Timer? _revealTimer;

  @override
  void dispose() {
    _revealTimer?.cancel();
    super.dispose();
  }

  void _spin(bool disableAnimations) {
    if (_spinning) return;
    _revealTimer?.cancel();

    final nextIndex = _random.nextInt(6);
    if (disableAnimations) {
      setState(() {
        _ideaIndex = nextIndex;
        _spinning = false;
      });
      return;
    }

    setState(() {
      _ideaIndex = null;
      _spinning = true;
      _turns = _turns + 4.0 + _random.nextDouble();
    });

    _revealTimer = Timer(NafeesMotion.spinRevealDelay, () {
      if (!mounted) return;
      setState(() {
        _ideaIndex = nextIndex;
        _spinning = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final ideas = [
      l10n.spinIdea1,
      l10n.spinIdea2,
      l10n.spinIdea3,
      l10n.spinIdea4,
      l10n.spinIdea5,
      l10n.spinIdea6,
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),
        SizedBox(
          width: 240,
          height: 240,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 192,
                height: 192,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colors.ruby.withValues(alpha: 0.24),
                      blurRadius: 48,
                      spreadRadius: 8,
                    ),
                  ],
                ),
              ),
              AnimatedRotation(
                turns: _turns,
                duration: disableAnimations
                    ? Duration.zero
                    : NafeesMotion.spinDuration,
                curve: NafeesMotion.spinCurve,
                child: Image.asset(
                  NafeesAssets.spinWheel,
                  fit: BoxFit.contain,
                  width: 240,
                  height: 240,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 80),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: _ideaIndex != null
                ? TweenAnimationBuilder<double>(
                    key: ValueKey(_ideaIndex),
                    tween: Tween(
                      begin: disableAnimations ? 1.0 : 0.0,
                      end: 1.0,
                    ),
                    duration: disableAnimations
                        ? Duration.zero
                        : NafeesMotion.riseDuration,
                    curve: NafeesMotion.riseCurve,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, (1 - value) * 14),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        NafeesEyebrow(l10n.spinResultEyebrow),
                        const SizedBox(height: 4),
                        Text(
                          ideas[_ideaIndex!],
                          textAlign: TextAlign.center,
                          style: NafeesTypography.display(
                            fontSize: 20,
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                            color: colors.foreground,
                          ),
                        ),
                      ],
                    ),
                  )
                : Center(
                    child: Text(
                      _spinning ? l10n.spinPromptSpinning : l10n.spinPromptIdle,
                      textAlign: TextAlign.center,
                      style: NafeesTypography.sans(
                        fontSize: 14,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 12),
        NafeesPrimaryButton(
          expand: true,
          label: _ideaIndex != null
              ? l10n.spinActionAgain
              : l10n.spinActionStart,
          leading: const Icon(LucideIcons.rotateCw, size: 16),
          onPressed: _spinning ? null : () => _spin(disableAnimations),
        ),
      ],
    );
  }
}
