import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/glass_card.dart';
import 'alarm_toggle.dart';

/// One card holding several rows with dividers.
class AlarmOptionsCard extends StatelessWidget {
  const AlarmOptionsCard({super.key, required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final extra = context.appColors;

    // divider starts at the text, not at the icon
    const dividerIndent =
        AppSpacing.lg + AlarmOptionRow.iconCircle + AppSpacing.md;

    return GlassCard(
      radius: AppRadius.settingsCard,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i != rows.length - 1)
              Divider(
                height: 1,
                thickness: 1,
                indent: dividerIndent,
                endIndent: AppSpacing.lg,
                color: extra.cardBorder.withValues(alpha: 0.6),
              ),
          ],
        ],
      ),
    );
  }
}

class AlarmOptionRow extends StatelessWidget {
  const AlarmOptionRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.body,
    this.footer,
    this.toggleValue,
    this.onToggle,
    this.showChevron = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  /// Shown under the title (for example a slider)
  final Widget? body;

  /// Full-width widget below the row (for example a text field)
  final Widget? footer;

  /// Set both to show a toggle on the right
  final bool? toggleValue;
  final ValueChanged<bool>? onToggle;

  final bool showChevron;
  final VoidCallback? onTap;

  static const double iconCircle = 44;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;
    final isToggle = onToggle != null;

    return Column(
      children: [
        InkWell(
          onTap: isToggle ? () => onToggle!(!(toggleValue ?? false)) : onTap,
          borderRadius: BorderRadius.circular(AppRadius.settingsCard),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.settingsRowLabel
                            .copyWith(color: scheme.onSurface),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.promoSubtitle
                              .copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                      if (body != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        body!,
                      ],
                    ],
                  ),
                ),
                if (isToggle) ...[
                  const SizedBox(width: AppSpacing.md),
                  AlarmToggle(value: toggleValue ?? false, onChanged: onToggle!),
                ] else if (showChevron) ...[
                  const SizedBox(width: AppSpacing.sm),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 24,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ],
            ),
          ),
        ),
        if (footer != null) footer!,
      ],
    );
  }
}

/// Slider with a percentage on the right. Used inside the Volume row.
class VolumeSlider extends StatelessWidget {
  const VolumeSlider({super.key, required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return Row(
      children: [
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              activeTrackColor: scheme.primary,
              inactiveTrackColor: extra.arcTrack,
              thumbColor: scheme.primary,
              overlayShape: SliderComponentShape.noOverlay,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            ),
            child: Slider(value: value, onChanged: onChanged),
          ),
        ),
        SizedBox(
          width: 44,
          child: Text(
            '${(value * 100).round()}%',
            textAlign: TextAlign.right,
            style: AppTextStyles.settingsRowValue
                .copyWith(color: scheme.onSurface),
          ),
        ),
      ],
    );
  }
}