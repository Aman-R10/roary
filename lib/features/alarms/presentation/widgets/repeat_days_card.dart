import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/glass_card.dart';

/// Days are numbered 0 = Sunday ... 6 = Saturday.
class RepeatDaysCard extends StatelessWidget {
  const RepeatDaysCard({
    super.key,
    required this.selectedDays,
    required this.onChanged,
  });

  final Set<int> selectedDays;
  final ValueChanged<Set<int>> onChanged;

  static const _letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  static const _names = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  static const Set<int> _weekdays = {1, 2, 3, 4, 5};
  static const Set<int> _everyDay = {0, 1, 2, 3, 4, 5, 6};

  String get _summary {
    if (selectedDays.isEmpty) return 'Pick at least one day';
    if (setEquals(selectedDays, _everyDay)) return 'Every day';
    if (setEquals(selectedDays, _weekdays)) return 'Weekdays';
    if (setEquals(selectedDays, {0, 6})) return 'Weekends';
    final sorted = selectedDays.toList()..sort();
    return sorted.map((d) => _names[d]).join(', ');
  }

  void _toggle(int day) {
    HapticFeedback.selectionClick();
    final next = {...selectedDays};
    next.contains(day) ? next.remove(day) : next.add(day);
    onChanged(next);
  }

  void _preset(Set<int> days) {
    HapticFeedback.selectionClick();
    onChanged({...days});
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GlassCard(
      radius: AppRadius.settingsCard,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: extra.chipFill,
                ),
                child: Icon(
                  Icons.calendar_month_rounded,
                  size: 22,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Repeat on',
                      style: AppTextStyles.settingsRowLabel
                          .copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _summary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.promoSubtitle
                          .copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // day chips
          Row(
            children: [
              for (var d = 0; d < 7; d++)
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 40),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: _DayChip(
                          letter: _letters[d],
                          selected: selectedDays.contains(d),
                          onTap: () => _toggle(d),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // shortcuts
          Row(
            children: [
              _PresetPill(
                label: 'Weekdays',
                active: setEquals(selectedDays, _weekdays),
                onTap: () => _preset(_weekdays),
              ),
              const SizedBox(width: AppSpacing.sm),
              _PresetPill(
                label: 'Every day',
                active: setEquals(selectedDays, _everyDay),
                onTap: () => _preset(_everyDay),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({
    required this.letter,
    required this.selected,
    required this.onTap,
  });

  final String letter;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected ? scheme.primary : Colors.transparent,
          border: Border.all(
            color: selected ? scheme.primary : extra.cardBorder,
            width: 1.2,
          ),
        ),
        child: Text(
          letter,
          style: AppTextStyles.dayChip.copyWith(
            color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _PresetPill extends StatelessWidget {
  const _PresetPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm - 1,
        ),
        decoration: BoxDecoration(
          color: active ? extra.chipFill : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? scheme.primary.withValues(alpha: 0.5) : extra.cardBorder,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.buttonLabel.copyWith(
            color: active ? scheme.primary : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}