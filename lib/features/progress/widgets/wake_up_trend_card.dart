import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';
import '../models/progress_data.dart';

class WakeUpTrendCard extends StatelessWidget {
  const WakeUpTrendCard({
    super.key,
    required this.onTimeRate,
    required this.onTimeDays,
    required this.trackedDays,
    required this.snoozes,
    required this.week,
  });

  final int onTimeRate;
  final int onTimeDays;
  final int trackedDays;
  final int snoozes;
  final List<WeekDay> week;

  // Tweak these to resize the chart
  static const double _barArea = 120;
  static const double _barWidth = 26;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    final snoozeText = snoozes == 0
        ? 'No snoozes'
        : '$snoozes ${snoozes == 1 ? 'snooze' : 'snoozes'}';

    return GlassCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title
          Row(
            children: [
              Icon(Icons.bar_chart_rounded, size: 24, color: scheme.primary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Wake-up trend',
                style: AppTextStyles.cardTitle.copyWith(color: scheme.onSurface),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // headline numbers
          IntrinsicHeight(
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$onTimeRate%',
                      style: AppTextStyles.trendBigValue
                          .copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'On-time rate',
                      style: AppTextStyles.trendCaption
                          .copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
                const SizedBox(width: AppSpacing.lg),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: extra.cardBorder,
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _TrendLine(
                        icon: Icons.check_circle_rounded,
                        text: '$onTimeDays of $trackedDays on time',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _TrendLine(
                        icon: Icons.notifications_active_rounded,
                        text: snoozeText,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // bars
          SizedBox(
            height: _barArea + 60,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Text(
                    'On time',
                    style: AppTextStyles.dayLabel
                        .copyWith(color: scheme.primary.withValues(alpha: 0.8)),
                  ),
                ),
                Positioned(
                  top: 20,
                  left: 0,
                  right: 0,
                  child: CustomPaint(
                    size: const Size(double.infinity, 1),
                    painter: _DashedLinePainter(extra.cardBorder),
                  ),
                ),
                Positioned.fill(
                  top: 20,
                  child: Row(
                    children: [
                      for (final day in week)
                        Expanded(
                          child: _DayBar(
                            day: day,
                            maxHeight: _barArea,
                            width: _barWidth,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendLine extends StatelessWidget {
  const _TrendLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 22, color: scheme.primary),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.trendLine.copyWith(color: scheme.onSurface),
          ),
        ),
      ],
    );
  }
}

class _DayBar extends StatelessWidget {
  const _DayBar({
    required this.day,
    required this.maxHeight,
    required this.width,
  });

  final WeekDay day;
  final double maxHeight;
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    late final double height;
    late final BoxDecoration decoration;

    switch (day.status) {
      case DayStatus.onTime:
        height = maxHeight;
        decoration = BoxDecoration(
          color: scheme.primary,
          borderRadius: BorderRadius.circular(width / 2),
        );
      case DayStatus.late:
        height = maxHeight * 0.55;
        decoration = BoxDecoration(
          color: scheme.primary.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(width / 2),
        );
      case DayStatus.upcoming:
        height = maxHeight * 0.8;
        decoration = BoxDecoration(
          color: extra.arcTrack.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(width / 2),
          border: Border.all(color: extra.arcTrack, width: 1.5),
        );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(width: width, height: height, decoration: decoration),
        const SizedBox(height: 6),
        Text(
          day.label,
          style: AppTextStyles.dayLabel.copyWith(
            color: day.isToday ? scheme.onSurface : scheme.onSurfaceVariant,
            fontWeight: day.isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        // dot under today's label
        Container(
          width: 5,
          height: 5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: day.isToday ? scheme.primary : Colors.transparent,
          ),
        ),
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  _DashedLinePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    const dash = 6.0;
    const gap = 5.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(math.min(x + dash, size.width), 0),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter old) => old.color != color;
}