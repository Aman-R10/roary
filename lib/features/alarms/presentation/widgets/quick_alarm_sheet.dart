import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Returns the chosen minutes, or null if dismissed.
Future<int?> showQuickAlarmSheet(BuildContext context) {
  final extra = context.appColors;

  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: extra.glassCard,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
    ),
    builder: (_) => const _QuickAlarmSheet(),
  );
}

class _QuickAlarmSheet extends StatefulWidget {
  const _QuickAlarmSheet();

  @override
  State<_QuickAlarmSheet> createState() => _QuickAlarmSheetState();
}

class _QuickAlarmSheetState extends State<_QuickAlarmSheet> {
  static const List<int> _steps = [1, 5, 10, 15, 30, 60];
  static const int _max = 60;

  int _minutes = 0;
  double _volume = 0.8;
  bool _vibrate = true;

  void _add(int m) {
    if (_minutes + m > _max) return;
    HapticFeedback.selectionClick();
    setState(() => _minutes += m);
  }

  void _reset() {
    HapticFeedback.selectionClick();
    setState(() => _minutes = 0);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;
    final hasTime = _minutes > 0;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenH,
          AppSpacing.md,
          AppSpacing.screenH,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // drag handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: extra.cardBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // 1. title row
            SizedBox(
              height: 36,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    'Quick alarm',
                    style: AppTextStyles.cardTitle
                        .copyWith(color: scheme.onSurfaceVariant),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IgnorePointer(
                      ignoring: !hasTime,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 180),
                        opacity: hasTime ? 1 : 0,
                        child: GestureDetector(
                          onTap: _reset,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm - 1,
                            ),
                            decoration: BoxDecoration(
                              color: extra.chipFill,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Reset',
                              style: AppTextStyles.buttonLabel
                                  .copyWith(color: scheme.primary),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. big value
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
              child: Text(
                '+${_minutes}m',
                style: AppTextStyles.quickValue.copyWith(
                  color: hasTime ? scheme.onSurface : extra.textMuted,
                ),
              ),
            ),

            // 3. step buttons
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 2.1,
              children: [
                for (final m in _steps)
                  _StepButton(
                    minutes: m,
                    enabled: _minutes + m <= _max,
                    onTap: () => _add(m),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            // 4. volume row
            Row(
              children: [
                Icon(Icons.volume_up_rounded, size: 26, color: scheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 8,
                      activeTrackColor: scheme.primary,
                      inactiveTrackColor: extra.arcTrack,
                      thumbColor: scheme.primary,
                      overlayShape: SliderComponentShape.noOverlay,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 12,
                      ),
                    ),
                    child: Slider(
                      value: _volume,
                      onChanged: (v) => setState(() => _volume = v),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Container(width: 1, height: 24, color: extra.cardBorder),
                const SizedBox(width: AppSpacing.md),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _vibrate = !_vibrate);
                  },
                  child: Icon(
                    Icons.vibration_rounded,
                    size: 26,
                    color: _vibrate ? scheme.primary : extra.textMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            // 5. save
            GestureDetector(
              onTap: hasTime ? () => Navigator.of(context).pop(_minutes) : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 56,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  color: hasTime ? null : extra.toggleOffTrack,
                  gradient: hasTime
                      ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.lerp(scheme.primary, Colors.white, 0.18)!,
                      scheme.primary,
                    ],
                  )
                      : null,
                  boxShadow: hasTime
                      ? [
                    BoxShadow(
                      color: scheme.primary.withValues(alpha: 0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 5),
                    ),
                  ]
                      : null,
                ),
                child: Text(
                  'Save',
                  style: AppTextStyles.saveLabel.copyWith(
                    color: hasTime ? scheme.onPrimary : extra.textMuted,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.minutes,
    required this.enabled,
    required this.onTap,
  });

  final int minutes;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: enabled ? 1 : 0.35,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: extra.chipFill,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '+${minutes}m',
            style: AppTextStyles.quickButton.copyWith(color: scheme.onSurface),
          ),
        ),
      ),
    );
  }
}