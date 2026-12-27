import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/alarm.dart';

class AlarmRepository {
  AlarmRepository(this._db);

  final AppDatabase _db;

  Stream<List<Alarm>> watchAlarms() {
    final query = _db.select(_db.alarms)
      ..orderBy([
            (t) => OrderingTerm.asc(t.hour),
            (t) => OrderingTerm.asc(t.minute),
      ]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  Future<int> add(Alarm alarm) =>
      _db.into(_db.alarms).insert(_toCompanion(alarm));

  Future<void> update(Alarm alarm) => (_db.update(_db.alarms)
    ..where((t) => t.id.equals(alarm.id!)))
      .write(_toCompanion(alarm));

  Future<void> setEnabled(int id, bool value) => (_db.update(_db.alarms)
    ..where((t) => t.id.equals(id)))
      .write(AlarmsCompanion(isEnabled: Value(value)));

  Future<void> delete(int id) =>
      (_db.delete(_db.alarms)..where((t) => t.id.equals(id))).go();

  // ---- Row <-> Alarm (the only place Drift types are touched) ----

  Alarm _toDomain(AlarmRow r) => Alarm(
    id: r.id,
    hour: r.hour,
    minute: r.minute,
    repeatDays: _maskToDays(r.repeatDays),
    mode: AlarmMode.values[r.mode],
    isEnabled: r.isEnabled,
    soundName: r.soundName,
    volume: r.volume,
    vibration: r.vibration,
    duringMission: r.duringMission,
    snoozeMinutes: r.snoozeMinutes,
    snoozeCount: r.snoozeCount,
    wakeUpCheck: r.wakeUpCheck,
  );

  AlarmsCompanion _toCompanion(Alarm a) => AlarmsCompanion(
    id: a.id == null ? const Value.absent() : Value(a.id!),
    hour: Value(a.hour),
    minute: Value(a.minute),
    repeatDays: Value(_daysToMask(a.repeatDays)),
    mode: Value(a.mode.index),
    isEnabled: Value(a.isEnabled),
    soundName: Value(a.soundName),
    volume: Value(a.volume),
    vibration: Value(a.vibration),
    duringMission: Value(a.duringMission),
    snoozeMinutes: Value(a.snoozeMinutes),
    snoozeCount: Value(a.snoozeCount),
    wakeUpCheck: Value(a.wakeUpCheck),
  );

  int _daysToMask(Set<int> days) =>
      days.fold(0, (mask, d) => mask | (1 << d));

  Set<int> _maskToDays(int mask) =>
      {for (var d = 0; d < 7; d++) if (mask & (1 << d) != 0) d};
}