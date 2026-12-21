import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/time_wheel.dart';
import '../widgets/alarm_type_switch.dart';
import '../widgets/repeat_days_card.dart';
import '../widgets/mission_card.dart';
import '../widgets/alarm_extras_card.dart';

class AddAlarmPage extends StatefulWidget {
  const AddAlarmPage({super.key});

  /// Slides up from the bottom.
  static Route<void> route() {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (context, animation, secondaryAnimation) =>
          const AddAlarmPage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }

  @override
  State<AddAlarmPage> createState() => _AddAlarmPageState();
}

class _AddAlarmPageState extends State<AddAlarmPage> {
  // Dummy form state. The Bloc takes over later.
  int _hour = 7;
  int _minute = 0;
  bool _isAm = true;
  bool _isScheduled = true;
  Set<int> _days = {1, 2, 3, 4, 5}; // Mon to Fri
  bool _vibration = true;

  void _soundSoon() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Sound picker coming soon!')));
  }

  void _missionSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mission screen coming soon!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            // 1. header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.md,
                AppSpacing.screenH,
                AppSpacing.lg,
              ),
              child: SizedBox(
                height: 44,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: extra.glassCard,
                            boxShadow: [
                              BoxShadow(
                                color: scheme.primary.withValues(alpha: 0.12),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            size: 24,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      'Add Alarm',
                      style: AppTextStyles.sectionTitle.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH,
                ),
                child: Column(
                  children: [
                    // 2. time wheel
                    TimeWheel(
                      initialHour: _hour,
                      initialMinute: _minute,
                      initialIsAm: _isAm,
                      onChanged: (h, m, am) {
                        _hour = h;
                        _minute = m;
                        _isAm = am;
                      },
                    ),

                    const SizedBox(height: AppSpacing.lg),
                    AlarmTypeSwitch(
                      isScheduled: _isScheduled,
                      onChanged: (v) => setState(() => _isScheduled = v),
                    ),

                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                      alignment: Alignment.topCenter,
                      child: _isScheduled
                          ? Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.lg,
                              ),
                              child: RepeatDaysCard(
                                selectedDays: _days,
                                onChanged: (d) => setState(() => _days = d),
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    MissionCard(onTap: _missionSoon),
                    const SizedBox(height: AppSpacing.lg),
                    AlarmExtrasCard(
                      soundName: 'Morning Birds',
                      vibration: _vibration,
                      onSoundTap: _soundSoon,
                      onVibrationChanged: (v) => setState(() => _vibration = v),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                  ],
                ),
              ),
            ),

            // 4. pinned save button
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.md,
                AppSpacing.screenH,
                AppSpacing.lg,
              ),
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(), // TODO: return alarm
                child: Container(
                  height: 56,
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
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
                        blurRadius: 16,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Text(
                    'Save Alarm',
                    style: AppTextStyles.saveLabel.copyWith(
                      color: scheme.onPrimary,
                    ),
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
