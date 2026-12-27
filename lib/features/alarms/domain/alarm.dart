import 'package:equatable/equatable.dart';

/// Order matches the DB values (0 normal, 1 math, 2 push-ups). Don't reorder.
enum AlarmMode { normal, math, pushUps }

class Alarm extends Equatable {
  const Alarm({
    this.id,
    required this.hour,
    required this.minute,
    this.repeatDays = const {},
    this.mode = AlarmMode.normal,
    this.isEnabled = true,
    this.soundName = 'Morning Roar',
    this.volume = 0.7,
    this.vibration = true,
    this.duringMission = true,
    this.snoozeMinutes = 5,
    this.snoozeCount = 3,
    this.wakeUpCheck = false,
  });

  final int? id; // null until saved
  final int hour; // 0-23
  final int minute; // 0-59
  final Set<int> repeatDays; // 0 = Sunday ... 6 = Saturday, empty = one-time
  final AlarmMode mode;
  final bool isEnabled;
  final String soundName;
  final double volume;
  final bool vibration;
  final bool duringMission;
  final int snoozeMinutes;
  final int snoozeCount;
  final bool wakeUpCheck;

  bool get isOneTime => repeatDays.isEmpty;
  bool get isAm => hour < 12;
  int get hour12 => hour % 12 == 0 ? 12 : hour % 12;

  Alarm copyWith({
    int? id,
    int? hour,
    int? minute,
    Set<int>? repeatDays,
    AlarmMode? mode,
    bool? isEnabled,
    String? soundName,
    double? volume,
    bool? vibration,
    bool? duringMission,
    int? snoozeMinutes,
    int? snoozeCount,
    bool? wakeUpCheck,
  }) {
    return Alarm(
      id: id ?? this.id,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      repeatDays: repeatDays ?? this.repeatDays,
      mode: mode ?? this.mode,
      isEnabled: isEnabled ?? this.isEnabled,
      soundName: soundName ?? this.soundName,
      volume: volume ?? this.volume,
      vibration: vibration ?? this.vibration,
      duringMission: duringMission ?? this.duringMission,
      snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
      snoozeCount: snoozeCount ?? this.snoozeCount,
      wakeUpCheck: wakeUpCheck ?? this.wakeUpCheck,
    );
  }

  @override
  List<Object?> get props => [
    id, hour, minute, repeatDays, mode, isEnabled, soundName,
    volume, vibration, duringMission, snoozeMinutes, snoozeCount,
    wakeUpCheck,
  ];
}