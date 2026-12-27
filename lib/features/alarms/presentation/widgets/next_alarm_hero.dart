import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../shared/widgets/glass_card.dart';
import 'arc_countdown.dart';
import 'mascot_illustration.dart';

class NextAlarmHero extends StatelessWidget {
  const NextAlarmHero({
    super.key,
    this.hours = 9,
    this.minutes = 18,
    this.progress = 0.62,
    this.nextLabel = 'Tomorrow, 7:00 AM',
    this.modeLabel = 'Math',
  });

  final int hours;
  final int minutes;
  final double progress;
  final String nextLabel;
  final String modeLabel;

  // Tweak these to fit your lion image
  static const double _lionWidth = 170;
  static const double _lionHeight = 150;
  static const double _overlap = 22; // how far the paws sink into the card

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH,
            _lionHeight - _overlap,
            AppSpacing.screenH,
            0,
          ),
          child: GlassCard(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: ArcCountdown(
              hours: hours,
              minutes: minutes,
              progress: progress,
              nextLabel: nextLabel,
              modeLabel: modeLabel,
            ),
          ),
        ),
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: MascotIllustration(
              width: _lionWidth,
              height: _lionHeight,
            ),
          ),
        ),
      ],
    );
  }
}