import 'package:flutter/material.dart';

import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class _NavItemData {
  const _NavItemData(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onAddTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAddTap;

  static const List<_NavItemData> _items = [
    _NavItemData(Icons.alarm_outlined, Icons.alarm_rounded, 'Alarms'),
    _NavItemData(Icons.bar_chart_outlined, Icons.bar_chart_rounded, 'Progress'),
    _NavItemData(
      Icons.workspace_premium_outlined,
      Icons.workspace_premium_rounded,
      'Badges',
    ),
    _NavItemData(Icons.settings_outlined, Icons.settings_rounded, 'Settings'),
  ];

  static const double _pillHeight = 64;
  static const double _plusSize = 58;
  static const double _plusRing = 4;
  static const double _plusTotal = _plusSize + _plusRing * 2;

  // The "+" is centered on the pill's top edge, so it rises this far above it.
  static const double _rise = _plusTotal / 2;

  @override
  Widget build(BuildContext context) {
    final extra = context.appColors;
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        // Tall enough to contain the whole "+" so its top half is tappable.
        child: SizedBox(
          height: _pillHeight + _rise,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // the pill
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: _pillHeight,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: extra.navPill,
                    borderRadius: BorderRadius.circular(AppRadius.navPill),
                    border: Border.all(color: extra.cardBorder, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: scheme.primary.withValues(alpha: 0.16),
                        blurRadius: 22,
                        offset: const Offset(0, 4),
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      _tab(0),
                      _tab(1),
                      const SizedBox(width: _plusTotal + 4), // gap for "+"
                      _tab(2),
                      _tab(3),
                    ],
                  ),
                ),
              ),

              // the center "+"
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: _PlusButton(
                    size: _plusSize,
                    ring: _plusRing,
                    onTap: onAddTap,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(int index) {
    return Expanded(
      child: _NavItem(
        data: _items[index],
        isSelected: index == currentIndex,
        onTap: () => onTap(index),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  final _NavItemData data;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    final color = isSelected ? scheme.primary : extra.navInactive;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSelected ? data.selectedIcon : data.icon,
            size: 23,
            color: color,
          ),
          const SizedBox(height: 3),
          Text(
            data.label,
            maxLines: 1,
            style: AppTextStyles.navLabel.copyWith(
              color: color,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlusButton extends StatelessWidget {
  const _PlusButton({
    required this.size,
    required this.ring,
    required this.onTap,
  });

  final double size;
  final double ring;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(ring),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: extra.navPill, // cream ring
        ),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(scheme.primary, Colors.white, 0.18)!,
                scheme.primary,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: scheme.primary.withValues(alpha: 0.4),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Icon(
            Icons.add_rounded,
            size: 32,
            color: scheme.onPrimary,
          ),
        ),
      ),
    );
  }
}