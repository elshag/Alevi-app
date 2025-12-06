class ScheduleTask {
  final String title;
  final String time;
  final String duration;

  ScheduleTask({
    required this.title,
    required this.time,
    required this.duration,
  });
}

class SchedulePeriod {
  final String period; // 'Morning', 'Afternoon', 'Evening'
  final String time;
  final String color;
  final List<ScheduleTask> tasks;

  SchedulePeriod({
    required this.period,
    required this.time,
    required this.color,
    required this.tasks,
  });
}

