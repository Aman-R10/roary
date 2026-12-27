import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_extra_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/glass_card.dart';

class TimeWheel extends StatefulWidget {
  const TimeWheel({
    super.key,
    required this.initialHour,
    required this.initialMinute,
    required this.initialIsAm,
    required this.onChanged,
  });

  final int initialHour; // 1-12
  final int initialMinute; // 0-59
  final bool initialIsAm;
  final void Function(int hour, int minute, bool isAm) onChanged;

  @override
  State<TimeWheel> createState() => _TimeWheelState();
}

class _TimeWheelState extends State<TimeWheel> {
  // Tweak these to resize the picker
  static const double _itemExtent = 42;
  static const double _height = _itemExtent * 5; // five visible rows
  static const double _magnification = 1.35; // how much bigger the center is
  static const double _hourWidth = 70;
  static const double _minuteWidth = 75;
  static const double _periodWidth = 82;

  late int _hour = widget.initialHour;
  late int _minute = widget.initialMinute;
  late bool _isAm = widget.initialIsAm;

  late final _hourCtrl = FixedExtentScrollController(initialItem: _hour - 1);
  late final _minuteCtrl = FixedExtentScrollController(initialItem: _minute);
  late final _periodCtrl =
  FixedExtentScrollController(initialItem: _isAm ? 0 : 1);

  static final _hours = List.generate(12, (i) => '${i + 1}');
  static final _minutes =
  List.generate(60, (i) => i.toString().padLeft(2, '0'));
  static const _periods = ['am', 'pm'];

  void _notify() {
    HapticFeedback.selectionClick();
    widget.onChanged(_hour, _minute, _isAm);
  }

  @override
  void dispose() {
    _hourCtrl.dispose();
    _minuteCtrl.dispose();
    _periodCtrl.dispose();
    super.dispose();
  }

  Widget _wheel({
    required double width,
    required FixedExtentScrollController controller,
    required List<String> labels,
    required String selectedLabel,
    required bool loop,
    required ValueChanged<int> onSelected,
    required double fontSize,
  }) {
    final scheme = Theme.of(context).colorScheme;

    final items = [
      for (final l in labels)
        Center(
          child: Text(
            l,
            style: AppTextStyles.wheelItem.copyWith(
              fontSize: fontSize,
              fontWeight: l == selectedLabel ? FontWeight.w700 : FontWeight.w500,
              color: l == selectedLabel
                  ? scheme.onSurface
                  : scheme.onSurfaceVariant,
            ),
          ),
        ),
    ];

    return SizedBox(
      width: width,
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: _itemExtent,
        diameterRatio: 2.2,
        perspective: 0.003,
        useMagnifier: true,
        magnification: _magnification,
        overAndUnderCenterOpacity: 0.45,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: (i) => onSelected(i % labels.length),
        childDelegate: loop
            ? ListWheelChildLoopingListDelegate(children: items)
            : ListWheelChildListDelegate(children: items),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GlassCard(
      radius: AppRadius.settingsCard,
      child: SizedBox(
        height: _height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // slim highlight pill behind the selected row
            Container(
              height: _itemExtent,
              margin: const EdgeInsets.symmetric(horizontal: 28),
              decoration: BoxDecoration(
                color: extra.chipFill.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            // wheels, grouped in the center
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _wheel(
                  width: _hourWidth,
                  controller: _hourCtrl,
                  labels: _hours,
                  selectedLabel: '$_hour',
                  loop: true,
                  onSelected: (i) {
                    setState(() => _hour = i + 1);
                    _notify();
                  },
                  fontSize: 22,
                ),
                Center(
                  child: Text(
                    ':',
                    style: AppTextStyles.wheelItem.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                _wheel(
                  width: _minuteWidth,
                  controller: _minuteCtrl,
                  labels: _minutes,
                  selectedLabel: _minute.toString().padLeft(2, '0'),
                  loop: true,
                  onSelected: (i) {
                    setState(() => _minute = i);
                    _notify();
                  },
                  fontSize: 22,
                ),
                _wheel(
                  width: _periodWidth,
                  controller: _periodCtrl,
                  labels: _periods,
                  selectedLabel: _isAm ? 'am' : 'pm',
                  loop: false,
                  onSelected: (i) {
                    setState(() => _isAm = i == 0);
                    _notify();
                  },
                  fontSize: 18,
                ),
              ],
            ),

            // sun / moon, switches with AM / PM
            Positioned(
              top: 16,
              right: 20,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                ),
                child: Icon(
                  _isAm ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                  key: ValueKey(_isAm),
                  size: 26,
                  color: Color(0xFFFB8C00),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}