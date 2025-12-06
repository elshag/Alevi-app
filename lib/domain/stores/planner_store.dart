import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import '../entities/schedule_item.dart';

part 'planner_store.g.dart';

@singleton
class PlannerStore = _PlannerStore with _$PlannerStore;

abstract class _PlannerStore with Store {
  @observable
  int selectedDate = DateTime.now().day;

  @observable
  ObservableList<SchedulePeriod> schedule = ObservableList<SchedulePeriod>.of([
    SchedulePeriod(
      period: "Morning",
      time: "6:00 AM - 12:00 PM",
      color: "#FCD34D",
      tasks: [
        ScheduleTask(
          title: "Morning workout",
          time: "6:30 AM",
          duration: "30 min",
        ),
        ScheduleTask(
          title: "Review emails",
          time: "9:00 AM",
          duration: "45 min",
        ),
        ScheduleTask(
          title: "Team standup",
          time: "10:00 AM",
          duration: "15 min",
        ),
      ],
    ),
    SchedulePeriod(
      period: "Afternoon",
      time: "12:00 PM - 6:00 PM",
      color: "#FB923C",
      tasks: [
        ScheduleTask(
          title: "Deep work session",
          time: "1:00 PM",
          duration: "2 hours",
        ),
        ScheduleTask(
          title: "Client meeting",
          time: "3:30 PM",
          duration: "1 hour",
        ),
        ScheduleTask(title: "Code review", time: "5:00 PM", duration: "30 min"),
      ],
    ),
    SchedulePeriod(
      period: "Evening",
      time: "6:00 PM - 11:00 PM",
      color: "#818CF8",
      tasks: [
        ScheduleTask(
          title: "Dinner break",
          time: "7:00 PM",
          duration: "1 hour",
        ),
        ScheduleTask(
          title: "Learning time",
          time: "8:30 PM",
          duration: "1 hour",
        ),
      ],
    ),
  ]);

  @action
  void setSelectedDate(int date) {
    selectedDate = date;
  }
}
