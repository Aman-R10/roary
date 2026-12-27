import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/alarm_item.dart';
import '../../domain/alarm.dart';
import 'alarm_toggle.dart';
import 'mode_chip.dart';

class AlarmCard extends StatelessWidget {
  const AlarmCard({
    super.key,
    required this.alarm,
    required this.onToggle,
  });

  final AlarmItem alarm;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    final timeColor = alarm.isEnabled ? scheme.onSurface : extra.textMuted;
    final daysColor =
    alarm.isEnabled ? scheme.onSurfaceVariant : extra.textMuted;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenH,
        vertical: AppSpacing.sm - 1,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: extra.alarmTile,
        borderRadius: BorderRadius.circular(AppRadius.tile),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      alarm.time,
                      style: AppTextStyles.alarmTime.copyWith(color: timeColor),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      alarm.period,
                      style: AppTextStyles.alarmMeridiem
                          .copyWith(color: timeColor),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  alarm.repeatDays,
                  style: AppTextStyles.alarmDays.copyWith(color: daysColor),
                ),
              ],
            ),
          ),
          ModeChip(mode: alarm.mode, isEnabled: alarm.isEnabled),
          const SizedBox(width: AppSpacing.md),
          AlarmToggle(value: alarm.isEnabled, onChanged: onToggle),
        ],
      ),
    );
  }
}