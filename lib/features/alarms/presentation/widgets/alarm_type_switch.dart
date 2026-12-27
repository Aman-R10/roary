import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/glass_card.dart';

class AlarmTypeSwitch extends StatelessWidget {
  const AlarmTypeSwitch({
    super.key,
    required this.isScheduled,
    required this.onChanged,
  });

  final bool isScheduled;
  final ValueChanged<bool> onChanged;

  static const double _height = 52;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GlassCard(
      radius: AppRadius.settingsCard,
      padding: const EdgeInsets.all(5),
      child: SizedBox(
        height: _height,
        child: Stack(
          children: [
            // sliding orange pill
            AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              alignment: isScheduled
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: scheme.primary.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Segment(
                    icon: Icons.event_repeat_rounded,
                    label: 'Scheduled',
                    selected: isScheduled,
                    onTap: () => _select(true),
                  ),
                  _Segment(
                    icon: Icons.event_rounded,
                    label: 'One-time',
                    selected: !isScheduled,
                    onTap: () => _select(false),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _select(bool scheduled) {
    if (scheduled == isScheduled) return;
    HapticFeedback.selectionClick();
    onChanged(scheduled);
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.onPrimary : scheme.onSurface;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.segmentLabel.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
