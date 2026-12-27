import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'streak_badge.dart';

class AlarmHeader extends StatelessWidget {
  const AlarmHeader({super.key, this.streakDays = 5});

  final int streakDays;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenH,
        AppSpacing.lg,
        AppSpacing.screenH,
        AppSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            // room for the paw so it doesn't clip
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Text(
                  'Roary',
                  style: AppTextStyles.logo.copyWith(color: scheme.onSurface),
                ),
                Positioned(
                  top: -8,
                  right: -14,
                  child: Transform.rotate(
                    angle: 0.35,
                    child: Icon(
                      Icons.pets_rounded,
                      size: 18,
                      color: scheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          StreakBadge(days: streakDays),
        ],
      ),
    );
  }
}