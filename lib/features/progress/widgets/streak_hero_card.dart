import 'package:flutter/material.dart';

import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../alarms/presentation/widgets/mascot_illustration.dart';

class StreakHeroCard extends StatelessWidget {
  const StreakHeroCard({
    super.key,
    required this.currentStreak,
    required this.bestStreak,
  });

  final int currentStreak;
  final int bestStreak;

  // Tweak these to fit the lion
  static const double _lionWidth = 190;
  static const double _lionHeight = 200;
  static const double _lionTop = -34; // negative = rises above the card
  static const double _lionRight = -8; // negative = overlaps the card's edge

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.xl),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(extra.glassCard, scheme.primary, 0.22)!,
                Color.lerp(extra.glassCard, scheme.secondary, 0.25)!,
              ],
            ),
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: extra.cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: scheme.primary.withValues(alpha: 0.16),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StreakRow(
                      leading: _IconBadge(
                        child: Icon(
                          Icons.local_fire_department_rounded,
                          size: 30,
                          color: extra.flame,
                        ),
                      ),
                      label: 'Current streak',
                      value: '$currentStreak days',
                      valueStyle: AppTextStyles.streakCardValue,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.md,
                      ),
                      child: Divider(
                        height: 1,
                        thickness: 1,
                        color: extra.cardBorder,
                      ),
                    ),
                    _StreakRow(
                      leading: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.emoji_events_rounded,
                          size: 36,
                          color: scheme.secondary,
                        ),
                      ),
                      label: 'Best streak',
                      value: '$bestStreak days',
                      valueStyle: AppTextStyles.streakCardBestValue,
                    ),
                  ],
                ),
              ),
              // keeps the text clear of the lion
              const SizedBox(width: _lionWidth - 70),
            ],
          ),
        ),

        // TODO(asset): replace with the waving lion image when ready.
        const Positioned(
          right: _lionRight,
          top: _lionTop,
          child: MascotIllustration(
            width: _lionWidth,
            height: _lionHeight,
          ),
        ),

        // TODO(asset): add the soft cloud image at the card's bottom-right,
        // placed above the card but under the lion.
      ],
    );
  }
}

class _StreakRow extends StatelessWidget {
  const _StreakRow({
    required this.leading,
    required this.label,
    required this.value,
    required this.valueStyle,
  });

  final Widget leading;
  final String label;
  final String value;
  final TextStyle valueStyle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        leading,
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.streakCardLabel
                    .copyWith(color: scheme.onSurface),
              ),
              Text(
                value,
                maxLines: 1,
                style: valueStyle.copyWith(color: scheme.onSurface),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final extra = context.appColors;
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: extra.glassCard,
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.18),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }
}