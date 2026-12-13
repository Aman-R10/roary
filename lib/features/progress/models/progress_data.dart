enum DayStatus { onTime, late, upcoming }

class WeekDay {
  const WeekDay({
    required this.label,
    required this.status,
    this.isToday = false,
  });

  final String label;
  final DayStatus status;
  final bool isToday;
}

/// Dummy data for now. The Bloc will provide real values later.
class ProgressData {
  const ProgressData({
    required this.currentStreak,
    required this.bestStreak,
    required this.onTimeRate,
    required this.onTimeDays,
    required this.trackedDays,
    required this.snoozes,
    required this.week,
    required this.avgSolve,
    required this.avgWakeUp,
    required this.puzzlesSolved,
  });

  final int currentStreak;
  final int bestStreak;
  final int onTimeRate; // percent
  final int onTimeDays;
  final int trackedDays;
  final int snoozes;
  final List<WeekDay> week;
  final String avgSolve;
  final int puzzlesSolved;
  final String avgWakeUp;

  static const dummy = ProgressData(
    currentStreak: 5,
    bestStreak: 12,
    onTimeRate: 83,
    onTimeDays: 5,
    trackedDays: 6,
    snoozes: 0,
    week: [
      WeekDay(label: 'Mon', status: DayStatus.onTime),
      WeekDay(label: 'Tue', status: DayStatus.onTime),
      WeekDay(label: 'Wed', status: DayStatus.onTime),
      WeekDay(label: 'Thu', status: DayStatus.late),
      WeekDay(label: 'Fri', status: DayStatus.onTime),
      WeekDay(label: 'Sat', status: DayStatus.onTime, isToday: true),
      WeekDay(label: 'Sun', status: DayStatus.upcoming),
    ],
    avgSolve: '12s',
    puzzlesSolved: 24,
    avgWakeUp: '7:12 AM',
  );
}