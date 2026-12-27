import 'package:flutter/material.dart';

import '../../../../shared/widgets/cloud_background.dart';
import '../../domain/alarm_item.dart';
import '../widgets/alarm_card.dart';
import '../widgets/alarm_header.dart';
import '../widgets/alarm_section_header.dart';
import '../widgets/next_alarm_hero.dart';
import '../../domain/alarm.dart';

class AlarmsPage extends StatefulWidget {
  const AlarmsPage({super.key});

  @override
  State<AlarmsPage> createState() => _AlarmsPageState();
}

class _AlarmsPageState extends State<AlarmsPage> {
  final List<AlarmItem> _alarms = [
    AlarmItem(
      time: '7:00',
      period: 'AM',
      repeatDays: 'Mon – Fri',
      mode: AlarmMode.math,
      isEnabled: true,
    ),
    AlarmItem(
      time: '8:00',
      period: 'AM',
      repeatDays: 'Mon – Fri',
      mode: AlarmMode.pushUps,
      isEnabled: true,
    ),
    AlarmItem(
      time: '9:30',
      period: 'AM',
      repeatDays: 'Sat, Sun',
      mode: AlarmMode.normal,
      isEnabled: false,
    ),
  ];

  void _toggleAlarm(int index, bool value) {
    setState(() {
      _alarms[index].isEnabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    // With extendBody on the parent, this includes the floating nav's height.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: Stack(
        children: [
          const Positioned(top: 0, left: 0, right: 0, child: CloudBackground()),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: AlarmHeader()),
                const SliverToBoxAdapter(child: NextAlarmHero()),
                const SliverToBoxAdapter(child: AlarmSectionHeader()),
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final alarm = _alarms[index];
                    return AlarmCard(
                      alarm: alarm,
                      onToggle: (value) => _toggleAlarm(index, value),
                    );
                  }, childCount: _alarms.length),
                ),
                SliverToBoxAdapter(child: SizedBox(height: bottomInset + 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
