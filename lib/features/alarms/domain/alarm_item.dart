import 'alarm.dart';

/// Temporary dummy model. Deleted when the list uses real `Alarm`s.
class AlarmItem {
  AlarmItem({
    required this.time,
    required this.period,
    required this.repeatDays,
    required this.mode,
    required this.isEnabled,
  });

  final String time;
  final String period;
  final String repeatDays;
  final AlarmMode mode;
  bool isEnabled;
}