import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AlarmSectionHeader extends StatelessWidget {
  const AlarmSectionHeader({super.key, this.onMenuTap});

  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenH + AppSpacing.xs,
        AppSpacing.xl,
        AppSpacing.screenH,
        AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Alarms',
            style: AppTextStyles.sectionTitle.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.85),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onMenuTap,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: extra.chipFill.withValues(alpha: 0.6),
              ),
              child: Icon(
                Icons.more_horiz_rounded,
                size: 22,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}