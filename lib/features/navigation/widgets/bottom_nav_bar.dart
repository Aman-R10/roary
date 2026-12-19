import 'package:flutter/material.dart';

import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'add_menu_button.dart';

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
    required this.addOptions,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AddMenuOption> addOptions;

  static const List<_NavItemData> _items = [
    _NavItemData(Icons.alarm_outlined, Icons.alarm_rounded, 'Alarms'),
    _NavItemData(Icons.bar_chart_outlined, Icons.bar_chart_rounded, 'Progress'),
    _NavItemData(Icons.settings_outlined, Icons.settings_rounded, 'Settings'),
  ];

  static const double _height = 64;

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
        child: SizedBox(
          height: _height,
          child: Row(
            children: [
              // the pill with the 3 tabs
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: extra.navPill,
                    borderRadius: BorderRadius.circular(AppRadius.navPill),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8D5A2B).withValues(alpha: 0.14),
                        blurRadius: 28,
                        offset: const Offset(0, 10),
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      for (var i = 0; i < _items.length; i++)
                        Expanded(
                          child: _NavItem(
                            data: _items[i],
                            isSelected: i == currentIndex,
                            onTap: () => onTap(i),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              AddMenuButton(size: _height, options: addOptions),
            ],
          ),
        ),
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
            size: 24,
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