import 'package:drift/drift.dart';

/// One row per alarm. Generates a row class named AlarmRow.
@DataClassName('AlarmRow')
class Alarms extends Table {
  IntColumn get id => integer().autoIncrement()();

  // time, stored in 24-hour form
  IntColumn get hour => integer()(); // 0-23
  IntColumn get minute => integer()(); // 0-59

  /// Bitmask of repeat days, bit 0 = Sunday ... bit 6 = Saturday.
  /// 0 means a one-time alarm.
  IntColumn get repeatDays => integer().withDefault(const Constant(0))();

  /// 0 = normal, 1 = math, 2 = push-ups
  IntColumn get mode => integer().withDefault(const Constant(0))();

  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();

  // options from the Add Alarm screen
  TextColumn get soundName =>
      text().withDefault(const Constant('Morning Roar'))();
  RealColumn get volume => real().withDefault(const Constant(0.7))();
  BoolColumn get vibration => boolean().withDefault(const Constant(true))();
  BoolColumn get duringMission =>
      boolean().withDefault(const Constant(true))();
  IntColumn get snoozeMinutes => integer().withDefault(const Constant(5))();
  IntColumn get snoozeCount => integer().withDefault(const Constant(3))();
  BoolColumn get wakeUpCheck =>
      boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}