import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../alarms/presentation/widgets/alarm_toggle.dart';

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.switchValue,
    this.onSwitchChanged,
    this.onTap,
  });

  final IconData icon;
  final String label;

  /// Muted text before the chevron, e.g. "English"
  final String? value;

  /// Set both of these to show a toggle instead of a chevron
  final bool? switchValue;
  final ValueChanged<bool>? onSwitchChanged;

  final VoidCallback? onTap;

  static const double iconCircle = 44;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;
    final isSwitch = onSwitchChanged != null;

    return InkWell(
      onTap: isSwitch ? () => onSwitchChanged!(!(switchValue ?? false)) : onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Container(
              width: iconCircle,
              height: iconCircle,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: extra.chipFill,
              ),
              child: Icon(icon, size: 22, color: scheme.primary),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.settingsRowLabel
                    .copyWith(color: scheme.onSurface),
              ),
            ),
            if (isSwitch)
              AlarmToggle(
                value: switchValue ?? false,
                onChanged: onSwitchChanged!,
              )
            else ...[
              if (value != null) ...[
                Text(
                  value!,
                  style: AppTextStyles.settingsRowValue
                      .copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
              Icon(
                Icons.chevron_right_rounded,
                size: 24,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ],
        ),
      ),
    );
  }
}