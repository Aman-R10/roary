import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ArcCountdown extends StatelessWidget {
  const ArcCountdown({
    super.key,
    required this.hours,
    required this.minutes,
    required this.progress,
    required this.nextLabel,
    required this.modeLabel,
  });

  final int hours;
  final int minutes;

  /// 0.0 to 1.0, how far along the arc the sun sits
  final double progress;

  /// e.g. "Tomorrow, 7:00 AM"
  final String nextLabel;

  /// e.g. "Math"
  final String modeLabel;

  static const double _aspect = 2.2;
  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final size = Size(w, w / _aspect);
        final geo = _ArcGeometry.from(size);

        // moon / bell sit centered under the arc's two feet
        final footInset = math.max(
          0.0,
          geo.center.dx - geo.radius - _iconSize / 2,
        );

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size.width,
              height: size.height,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _ArcPainter(
                        progress: progress.clamp(0.0, 1.0),
                        trackColor: extra.arcTrack,
                        startColor: scheme.primary,
                        endColor: Color.lerp(
                          scheme.primary,
                          scheme.secondary,
                          0.5,
                        )!,
                        sunColor: scheme.secondary,
                        faceColor: scheme.onSurface,
                        ringColor: extra.glassCard,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 8,
                    child: _CountdownText(hours: hours, minutes: minutes),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: footInset),
              child: Row(
                children: [
                  Icon(
                    Icons.nightlight_round,
                    size: _iconSize,
                    color: extra.textMuted,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: _NextPill(label: '$nextLabel • $modeLabel'),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Icon(
                    Icons.notifications_rounded,
                    size: _iconSize,
                    color: scheme.primary.withValues(alpha: 0.55),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CountdownText extends StatelessWidget {
  const _CountdownText({required this.hours, required this.minutes});

  final int hours;
  final int minutes;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Rings in',
          style: AppTextStyles.countdownCaption.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '$hours',
              style: AppTextStyles.countdownNumber.copyWith(
                color: scheme.onSurface,
              ),
            ),
            Text(
              'h',
              style: AppTextStyles.countdownUnit.copyWith(
                color: scheme.primary,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$minutes',
              style: AppTextStyles.countdownNumber.copyWith(
                color: scheme.onSurface,
              ),
            ),
            Text(
              'm',
              style: AppTextStyles.countdownUnit.copyWith(
                color: scheme.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _NextPill extends StatelessWidget {
  const _NextPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm - 1,
      ),
      decoration: BoxDecoration(
        color: extra.chipFill,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.notifications_rounded, size: 16, color: scheme.primary),
          const SizedBox(width: AppSpacing.xs + 2),
          Text(
            label,
            maxLines: 1,
            style: AppTextStyles.heroPill.copyWith(color: scheme.onSurface),
          ),
        ],
      ),
    );
  }
}

/// Shared by the painter and the bottom row so they always line up.
class _ArcGeometry {
  const _ArcGeometry(this.center, this.radius);

  final Offset center;
  final double radius;

  static const double stroke = 16;
  static const double pad = 10;

  factory _ArcGeometry.from(Size size) {
    final cx = size.width / 2;
    final cy = size.height - stroke / 2 - 4;
    final radius = math.min(
      size.width / 2 - pad - stroke / 2,
      cy - pad - stroke / 2,
    );
    return _ArcGeometry(Offset(cx, cy), radius);
  }
}

class _ArcPainter extends CustomPainter {
  _ArcPainter({
    required this.progress,
    required this.trackColor,
    required this.startColor,
    required this.endColor,
    required this.sunColor,
    required this.faceColor,
    required this.ringColor,
  });

  final double progress;
  final Color trackColor;
  final Color startColor;
  final Color endColor;
  final Color sunColor;
  final Color faceColor;
  final Color ringColor;

  @override
  void paint(Canvas canvas, Size size) {
    final geo = _ArcGeometry.from(size);
    final rect = Rect.fromCircle(center: geo.center, radius: geo.radius);

    // faded track (full half circle)
    canvas.drawArc(
      rect,
      math.pi,
      math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _ArcGeometry.stroke
        ..strokeCap = StrokeCap.round
        ..color = trackColor,
    );

    // progress
    canvas.drawArc(
      rect,
      math.pi,
      math.pi * progress,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _ArcGeometry.stroke
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(colors: [startColor, endColor])
            .createShader(rect),
    );

    // sun at the end of the progress
    final angle = math.pi + math.pi * progress;
    final sunCenter = Offset(
      geo.center.dx + geo.radius * math.cos(angle),
      geo.center.dy + geo.radius * math.sin(angle),
    );
    _drawSun(canvas, sunCenter);
  }

  void _drawSun(Canvas canvas, Offset c) {
    const r = 15.0;

    // soft glow
    canvas.drawCircle(
      c,
      r + 6,
      Paint()
        ..color = sunColor.withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    // rays
    final rayPaint = Paint()
      ..color = sunColor
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 12; i++) {
      final a = i * math.pi / 6;
      final dir = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(c + dir * (r + 5), c + dir * (r + 10), rayPaint);
    }

    // outline: thin card-colored ring, reads as a gap (delete these 2 lines
    // to remove the outline)
    canvas.drawCircle(c, r + 2.5, Paint()..color = ringColor);

    // body
    canvas.drawCircle(c, r, Paint()..color = sunColor);

    // face
    final face = Paint()
      ..color = faceColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final dx in [-5.5, 5.5]) {
      canvas.drawArc(
        Rect.fromCenter(center: c + Offset(dx, -2), width: 5.5, height: 4.5),
        math.pi,
        math.pi,
        false,
        face,
      );
    }
    canvas.drawArc(
      Rect.fromCenter(center: c + const Offset(0, 3), width: 9, height: 7),
      0,
      math.pi,
      false,
      face,
    );
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) =>
      old.progress != progress ||
      old.trackColor != trackColor ||
      old.startColor != startColor ||
      old.endColor != endColor ||
      old.sunColor != sunColor ||
      old.faceColor != faceColor ||
      old.ringColor != ringColor;
}
