import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/constants/nafees_assets.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_buttons.dart';
import '../../../../shared/components/nafees_glass.dart';

/// Interactive Mystery Cups demo slicing the 3-cup sprite (`mystery-cups.png`)
/// into three individually tappable cups matching `CupsDemo` in `interactive.tsx`.
class MysteryCupsDemo extends StatefulWidget {
  const MysteryCupsDemo({super.key});

  @override
  State<MysteryCupsDemo> createState() => _MysteryCupsDemoState();
}

class _MysteryCupsDemoState extends State<MysteryCupsDemo> {
  int? _picked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final surprises = [l10n.cupSurprise1, l10n.cupSurprise2, l10n.cupSurprise3];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _picked == null ? l10n.cupsPromptIdle : l10n.cupsPromptRevealed,
          textAlign: TextAlign.center,
          style: NafeesTypography.sans(
            fontSize: 14,
            color: colors.mutedForeground,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: List.generate(3, (index) {
            final isPicked = _picked == index;
            final isDimmed = _picked != null && _picked != index;

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Semantics(
                  button: true,
                  enabled: _picked == null,
                  label: l10n.cupLabel(index + 1),
                  child: GestureDetector(
                    onTap: _picked == null
                        ? () => setState(() => _picked = index)
                        : null,
                    child: AnimatedOpacity(
                      opacity: isDimmed ? 0.4 : 1.0,
                      duration: const Duration(milliseconds: 250),
                      child: SizedBox(
                        height: 144,
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          clipBehavior: Clip.none,
                          children: [
                            if (isPicked)
                              Positioned(
                                bottom: 12,
                                child: TweenAnimationBuilder<double>(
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
                                  child: Icon(
                                    Icons.favorite,
                                    size: 28,
                                    color: colors.ruby,
                                  ),
                                ),
                              ),
                            AnimatedContainer(
                              duration: disableAnimations
                                  ? Duration.zero
                                  : NafeesMotion.cupRevealDuration,
                              curve: Curves.easeOutCubic,
                              transform: isPicked
                                  ? (Matrix4.identity()
                                      ..translateByDouble(0.0, -48.0, 0.0, 1.0)
                                      ..rotateZ(-0.105))
                                  : Matrix4.identity(),
                              transformAlignment: Alignment.center,
                              height: 128,
                              child: _CupSpriteSlice(index: index),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 80),
          child: _picked != null
              ? TweenAnimationBuilder<double>(
                  key: ValueKey(_picked),
                  tween: Tween(begin: disableAnimations ? 1.0 : 0.0, end: 1.0),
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
                  child: NafeesGlassContainer(
                    borderRadius: NafeesRadii.sheetRow,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.sparkles,
                          size: 16,
                          color: colors.gold,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          surprises[_picked!],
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
                  ),
                )
              : const SizedBox.shrink(),
        ),
        if (_picked != null) ...[
          const SizedBox(height: 12),
          NafeesGlassButton(
            expand: true,
            label: l10n.cupsResetDemo,
            onPressed: () => setState(() => _picked = null),
          ),
        ],
      ],
    );
  }
}

class _CupSpriteSlice extends StatelessWidget {
  const _CupSpriteSlice({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final xAlign = switch (index) {
      0 => -1.0,
      1 => 0.0,
      _ => 1.0,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRect(
          child: OverflowBox(
            maxWidth: constraints.maxWidth * 3,
            minWidth: constraints.maxWidth * 3,
            maxHeight: constraints.maxHeight,
            minHeight: constraints.maxHeight,
            alignment: Alignment(xAlign, 0.1),
            child: Image.asset(
              NafeesAssets.mysteryCups,
              width: constraints.maxWidth * 3,
              height: constraints.maxHeight,
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}
