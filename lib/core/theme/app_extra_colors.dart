import 'package:flutter/material.dart';

import 'app_colors.dart';

@immutable
class AppExtraColors extends ThemeExtension<AppExtraColors> {
  const AppExtraColors({
    required this.chipFill,
    required this.chipFillDisabled,
    required this.arcTrack,
    required this.toggleOffTrack,
    required this.glassCard,
    required this.alarmTile,
    required this.navPill,
    required this.navInactive,
    required this.textMuted,
    required this.flame,
    required this.cardBorder,
  });

  final Color chipFill;
  final Color chipFillDisabled;
  final Color arcTrack;
  final Color toggleOffTrack;
  final Color glassCard;
  final Color alarmTile;
  final Color navPill;
  final Color navInactive;
  final Color textMuted;
  final Color flame;
  final Color cardBorder;

  static const light = AppExtraColors(
    chipFill: AppColors.lightChipFill,
    chipFillDisabled: AppColors.lightChipFillDisabled,
    arcTrack: AppColors.lightArcTrack,
    toggleOffTrack: AppColors.lightToggleOffTrack,
    glassCard: AppColors.lightGlassCard,
    alarmTile: AppColors.lightAlarmTile,
    navPill: AppColors.lightNavPill,
    navInactive: AppColors.lightNavInactive,
    textMuted: AppColors.lightTextMuted,
    flame: AppColors.flameOrange,
    cardBorder: AppColors.lightCardBorder,
  );

  static const dark = AppExtraColors(
    chipFill: AppColors.darkChipFill,
    chipFillDisabled: AppColors.darkChipFillDisabled,
    arcTrack: AppColors.darkArcTrack,
    toggleOffTrack: AppColors.darkToggleOffTrack,
    glassCard: AppColors.darkGlassCard,
    alarmTile: AppColors.darkAlarmTile,
    navPill: AppColors.darkNavPill,
    navInactive: AppColors.darkNavInactive,
    textMuted: AppColors.darkTextMuted,
    flame: AppColors.flameOrange,
    cardBorder: AppColors.darkCardBorder,
  );

  @override
  AppExtraColors copyWith({
    Color? chipFill,
    Color? chipFillDisabled,
    Color? arcTrack,
    Color? toggleOffTrack,
    Color? glassCard,
    Color? alarmTile,
    Color? navPill,
    Color? navInactive,
    Color? textMuted,
    Color? flame,
    Color? cardBorder,
  }) {
    return AppExtraColors(
      chipFill: chipFill ?? this.chipFill,
      chipFillDisabled: chipFillDisabled ?? this.chipFillDisabled,
      arcTrack: arcTrack ?? this.arcTrack,
      toggleOffTrack: toggleOffTrack ?? this.toggleOffTrack,
      glassCard: glassCard ?? this.glassCard,
      alarmTile: alarmTile ?? this.alarmTile,
      navPill: navPill ?? this.navPill,
      navInactive: navInactive ?? this.navInactive,
      textMuted: textMuted ?? this.textMuted,
      flame: flame ?? this.flame,
      cardBorder: cardBorder ?? this.cardBorder,
    );
  }

  @override
  AppExtraColors lerp(ThemeExtension<AppExtraColors>? other, double t) {
    if (other is! AppExtraColors) return this;
    return AppExtraColors(
      chipFill: Color.lerp(chipFill, other.chipFill, t)!,
      chipFillDisabled:
      Color.lerp(chipFillDisabled, other.chipFillDisabled, t)!,
      arcTrack: Color.lerp(arcTrack, other.arcTrack, t)!,
      toggleOffTrack: Color.lerp(toggleOffTrack, other.toggleOffTrack, t)!,
      glassCard: Color.lerp(glassCard, other.glassCard, t)!,
      alarmTile: Color.lerp(alarmTile, other.alarmTile, t)!,
      navPill: Color.lerp(navPill, other.navPill, t)!,
      navInactive: Color.lerp(navInactive, other.navInactive, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      flame: Color.lerp(flame, other.flame, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  /// Custom app colors: `context.appColors.chipFill`
  AppExtraColors get appColors => Theme.of(this).extension<AppExtraColors>()!;
}