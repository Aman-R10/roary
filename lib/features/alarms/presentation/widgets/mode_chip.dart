import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/alarm.dart';

class ModeChip extends StatelessWidget {
  const ModeChip({
    super.key,
    required this.mode,
    required this.isEnabled,
  });

  final AlarmMode mode;
  final bool isEnabled;

  static IconData _icon(AlarmMode mode) {
    switch (mode) {
      case AlarmMode.math:
        return Icons.extension_rounded;
      case AlarmMode.pushUps:
        return Icons.fitness_center_rounded;
      case AlarmMode.normal:
        return Icons.notifications_rounded;
    }
  }

  static String _label(AlarmMode mode) {
    switch (mode) {
      case AlarmMode.math:
        return 'Math';
      case AlarmMode.pushUps:
        return 'Push-ups';
      case AlarmMode.normal:
        return 'Normal';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    final fill = isEnabled ? extra.chipFill : extra.chipFillDisabled;
    final iconColor = isEnabled ? scheme.primary : extra.textMuted;
    final textColor = isEnabled ? scheme.onSurface : extra.textMuted;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon(mode), size: 18, color: iconColor),
          const SizedBox(width: AppSpacing.xs + 2),
          Text(
            _label(mode),
            style: AppTextStyles.chipLabel.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}