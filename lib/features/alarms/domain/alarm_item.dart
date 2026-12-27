enum AlarmMode { math, pushUps, normal }

class AlarmItem {
  AlarmItem({
    required this.time,
    required this.period,
    required this.repeatDays,
    required this.mode,
    required this.isEnabled,
  });

  final String time; // "7:00"
  final String period; // "AM"
  final String repeatDays; // "Mon – Fri"
  final AlarmMode mode;
  bool isEnabled;
}