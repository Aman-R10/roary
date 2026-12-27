import 'package:flutter/material.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../../../settings/widgets/settings_row.dart';

class AlarmExtrasCard extends StatelessWidget {
  const AlarmExtrasCard({
    super.key,
    required this.soundName,
    required this.vibration,
    required this.onSoundTap,
    required this.onVibrationChanged,
  });

  final String soundName;
  final bool vibration;
  final VoidCallback onSoundTap;
  final ValueChanged<bool> onVibrationChanged;

  @override
  Widget build(BuildContext context) {
    final extra = context.appColors;

    // divider starts at the label, not at the icon
    const dividerIndent =
        AppSpacing.lg + SettingsRow.iconCircle + AppSpacing.md;

    Widget divider() => Divider(
      height: 1,
      thickness: 1,
      indent: dividerIndent,
      endIndent: AppSpacing.lg,
      color: extra.cardBorder.withValues(alpha: 0.6),
    );

    return GlassCard(
      radius: AppRadius.settingsCard,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        children: [
          SettingsRow(
            icon: Icons.music_note_rounded,
            label: 'Sound',
            value: soundName,
            onTap: onSoundTap,
          ),
          divider(),
          SettingsRow(
            icon: Icons.vibration_rounded,
            label: 'Vibration',
            switchValue: vibration,
            onSwitchChanged: onVibrationChanged,
          ),
        ],
      ),
    );
  }
}
