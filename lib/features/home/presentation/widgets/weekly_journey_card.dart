import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_glass.dart';

/// "Your journey" progress card with two stat rings and 7-day capsule bars.
class WeeklyJourneyCard extends StatelessWidget {
  const WeeklyJourneyCard({
    super.key,
    this.articlesExplored = 7,
    this.articlesPercent = 58,
    this.experiencesDiscovered = 3,
    this.experiencesPercent = 30,
    this.weeklyValues = const [40, 70, 25, 0, 85, 55, 15],
  });

  final int articlesExplored;
  final int articlesPercent;
  final int experiencesDiscovered;
  final int experiencesPercent;
  final List<int> weeklyValues;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nafeesColors;
    final letters = l10n.weekdayLetters;

    return NafeesGlassContainer(
      strong: true,
      borderRadius: NafeesRadii.progressCard,
      padding: const EdgeInsets.all(NafeesSpacing.featureCardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _StatRing(
                  label: l10n.statArticlesLabel,
                  value: '$articlesExplored',
                  percent: articlesPercent,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _StatRing(
                  label: l10n.statExperiencesLabel,
                  value: '$experiencesDiscovered',
                  percent: experiencesPercent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Divider(height: 1, thickness: 1, color: colors.border),
          const SizedBox(height: 16),
          Text(
            l10n.thisWeekLabel,
            style: NafeesTypography.sans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.mutedForeground,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (index) {
              final value = index < weeklyValues.length
                  ? weeklyValues[index]
                  : 0;
              final letter = index < letters.length ? letters[index] : '';
              final fillFraction = value > 0 ? math.max(value, 8) / 100.0 : 0.0;

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: index == 6 ? 0 : 8),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          height: 56,
                          width: double.infinity,
                          color: colors.blush,
                          alignment: Alignment.bottomCenter,
                          child: fillFraction > 0
                              ? FractionallySizedBox(
                                  heightFactor: fillFraction,
                                  widthFactor: 1.0,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: colors.rubyGradient,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        letter,
                        style: NafeesTypography.sans(
                          fontSize: 10,
                          color: colors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _StatRing extends StatelessWidget {
  const _StatRing({
    required this.label,
    required this.value,
    required this.percent,
  });

  final String label;
  final String value;
  final int percent;

  @override
  Widget build(BuildContext context) {
    final colors = context.nafeesColors;
    return Row(
      children: [
        SizedBox(
          width: 56,
          height: 56,
          child: CustomPaint(
            painter: _RingPainter(
              progress: (percent / 100).clamp(0.0, 1.0),
              trackColor: colors.blush,
              fillColor: colors.ruby,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: NafeesTypography.display(
                  fontSize: 30,
                  height: 1.0,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: NafeesTypography.sans(
                  fontSize: 11,
                  height: 1.25,
                  color: colors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.trackColor,
    required this.fillColor,
  });

  final double progress;
  final Color trackColor;
  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - 4;
    const strokeWidth = 4.2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.fillColor != fillColor;
  }
}
