import 'package:injectable/injectable.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../domain/entities/draft_plan.dart';
import '../../domain/stores/subscription_store.dart';

@singleton
class AiPlanningService {
  final SubscriptionStore _subscriptionStore;

  AiPlanningService(this._subscriptionStore);

  Future<DraftPlan> createDraftPlan({
    required List<Task> allTasks,
    required int? dayStartTime,
    required int? dayEndTime,
  }) async {
    // TEMPORARY: Commented out for testing draft flow
    // if (!_subscriptionStore.isSubscribed) {
    //   throw Exception('Subscription required for AI planning');
    // }

    final fixedEvents = allTasks.where((t) => t.startTime != null && t.endTime != null).toList();
    final plannedTasks = allTasks.where((t) => t.isPlanned && t.status != TaskStatus.completed).toList();
    final flexibleTasks = allTasks.where((t) => t.isUnplanned && t.status != TaskStatus.completed).toList();

    final startHour = dayStartTime ?? 6;
    final endHour = dayEndTime ?? 22;
    final totalAvailableMinutes = (endHour - startHour) * 60;
    final bufferMinutes = (totalAvailableMinutes * 0.15).round();
    final usableMinutes = totalAvailableMinutes - bufferMinutes;

    final fixedEventsMinutes = fixedEvents.fold<int>(0, (sum, task) {
      if (task.startTime != null && task.endTime != null) {
        return sum + task.endTime!.difference(task.startTime!).inMinutes;
      }
      return sum;
    });

    final plannedTasksMinutes = plannedTasks.fold<int>(0, (sum, task) => sum + (task.estimate ?? 60));

    final availableForNewTasks = usableMinutes - fixedEventsMinutes - plannedTasksMinutes;

    final tasksByBlock = <PlannedBlock, List<PlannedTaskItem>>{
      PlannedBlock.morning: [],
      PlannedBlock.afternoon: [],
      PlannedBlock.evening: [],
    };

    final explanations = <String>[];
    final unplannedTasks = <Task>[];

    flexibleTasks.sort((a, b) {
      final priorityOrder = {'high': 0, 'medium': 1, 'low': 2};
      final aPriority = priorityOrder[a.priority] ?? 1;
      final bPriority = priorityOrder[b.priority] ?? 1;
      if (aPriority != bPriority) return aPriority.compareTo(bPriority);
      
      final aEstimate = a.estimate ?? 60;
      final bEstimate = b.estimate ?? 60;
      return bEstimate.compareTo(aEstimate);
    });

    int totalPlannedMinutes = 0;
    int morningMinutes = 0;
    int afternoonMinutes = 0;
    int eveningMinutes = 0;

    final morningCapacity = ((endHour - startHour) / 3 * 60).round();
    final afternoonCapacity = ((endHour - startHour) / 3 * 60).round();
    final eveningCapacity = ((endHour - startHour) / 3 * 60).round();

    for (final task in flexibleTasks) {
      final taskEstimate = task.estimate ?? 60;
      
      if (totalPlannedMinutes + taskEstimate > availableForNewTasks) {
        unplannedTasks.add(task);
        continue;
      }

      PlannedBlock? selectedBlock;

      if (task.priority == 'high' && morningMinutes + taskEstimate <= morningCapacity) {
        selectedBlock = PlannedBlock.morning;
        morningMinutes += taskEstimate;
      } else if (afternoonMinutes + taskEstimate <= afternoonCapacity) {
        selectedBlock = PlannedBlock.afternoon;
        afternoonMinutes += taskEstimate;
      } else if (eveningMinutes + taskEstimate <= eveningCapacity) {
        selectedBlock = PlannedBlock.evening;
        eveningMinutes += taskEstimate;
      } else if (morningMinutes + taskEstimate <= morningCapacity) {
        selectedBlock = PlannedBlock.morning;
        morningMinutes += taskEstimate;
      } else {
        unplannedTasks.add(task);
        continue;
      }

      final order = tasksByBlock[selectedBlock]!.length;
      tasksByBlock[selectedBlock]!.add(PlannedTaskItem(
        task: task,
        plannedBlock: selectedBlock,
        order: order,
      ));
      totalPlannedMinutes += taskEstimate;
    }

    if (tasksByBlock[PlannedBlock.morning]!.isNotEmpty) {
      explanations.add('Kept ${tasksByBlock[PlannedBlock.morning]!.length} task${tasksByBlock[PlannedBlock.morning]!.length > 1 ? 's' : ''} in the morning — needs focus');
    }

    if (tasksByBlock[PlannedBlock.afternoon]!.isNotEmpty) {
      explanations.add('Moved ${tasksByBlock[PlannedBlock.afternoon]!.length} task${tasksByBlock[PlannedBlock.afternoon]!.length > 1 ? 's' : ''} to afternoon — lighter tasks');
    }

    if (tasksByBlock[PlannedBlock.evening]!.isNotEmpty) {
      explanations.add('Scheduled ${tasksByBlock[PlannedBlock.evening]!.length} task${tasksByBlock[PlannedBlock.evening]!.length > 1 ? 's' : ''} for evening');
    }

    if (unplannedTasks.isNotEmpty) {
      explanations.add('Left ${unplannedTasks.length} task${unplannedTasks.length > 1 ? 's' : ''} unplanned to avoid overload');
    }

    final totalPlannedCount = tasksByBlock.values.fold(0, (sum, tasks) => sum + tasks.length);
    if (explanations.isEmpty && totalPlannedCount > 0) {
      explanations.add('Here\'s a realistic plan for today.');
    }

    return DraftPlan(
      tasksByBlock: tasksByBlock,
      unplannedTasks: unplannedTasks,
      explanations: explanations,
    );
  }

  Future<Map<String, Map<String, dynamic>>> planTasksAi(
    List<Task> tasks,
  ) async {
    if (!_subscriptionStore.isSubscribed) {
      throw Exception('Subscription required for AI planning');
    }
    final unplannedTasks = tasks.where((t) => t.isUnplanned).toList();
    
    if (unplannedTasks.isEmpty) {
      return {};
    }

    final plannedTasks = <String, Map<String, dynamic>>{};
    
    final timeBlocks = [PlannedBlock.morning, PlannedBlock.afternoon, PlannedBlock.evening];
    final defaultEstimates = [60, 90, 45];
    
    for (int i = 0; i < unplannedTasks.length; i++) {
      final task = unplannedTasks[i];
      final blockIndex = i % timeBlocks.length;
      final plannedBlock = timeBlocks[blockIndex];
      
      final estimate = task.estimate ?? defaultEstimates[blockIndex];
      
      plannedTasks[task.id] = {
        'plannedBlock': plannedBlock,
        'estimate': estimate,
        'status': TaskStatus.planned,
      };
    }

    return plannedTasks;
  }

  Future<MultiDayDraftPlan> createDraftPlanForRange({
    required List<Task> allTasks,
    required int? dayStartTime,
    required int? dayEndTime,
    required List<DateTime> dateRange,
  }) async {
    final flexibleTasks = allTasks.where((t) => t.isUnplanned && t.status != TaskStatus.completed).toList();
    
    if (flexibleTasks.isEmpty) {
      return MultiDayDraftPlan(
        plansByDate: {},
        unplannedTasks: [],
        explanations: ['No unplanned tasks to distribute.'],
      );
    }

    final startHour = dayStartTime ?? 6;
    final endHour = dayEndTime ?? 22;
    final totalAvailableMinutes = (endHour - startHour) * 60;
    final bufferMinutes = (totalAvailableMinutes * 0.15).round();
    final usableMinutesPerDay = totalAvailableMinutes - bufferMinutes;

    flexibleTasks.sort((a, b) {
      final priorityOrder = {'high': 0, 'medium': 1, 'low': 2};
      final aPriority = priorityOrder[a.priority] ?? 1;
      final bPriority = priorityOrder[b.priority] ?? 1;
      if (aPriority != bPriority) return aPriority.compareTo(bPriority);
      
      final aEstimate = a.estimate ?? 60;
      final bEstimate = b.estimate ?? 60;
      return bEstimate.compareTo(aEstimate);
    });

    final plansByDate = <DateTime, DraftPlan>{};
    final explanations = <String>[];
    final unplannedTasks = <Task>[];
    
    final tasksPerDay = (flexibleTasks.length / dateRange.length).ceil();
    var taskIndex = 0;
    var totalPlannedMinutes = 0;
    var totalOverbookedMinutes = 0;

    for (final date in dateRange) {
      final dateKey = DateTime(date.year, date.month, date.day);
      final tasksForDay = <Task>[];
      var dayPlannedMinutes = 0;
      
      while (taskIndex < flexibleTasks.length && tasksForDay.length < tasksPerDay * 2) {
        final task = flexibleTasks[taskIndex];
        final taskEstimate = task.estimate ?? 60;
        
        if (dayPlannedMinutes + taskEstimate <= usableMinutesPerDay) {
          tasksForDay.add(task);
          dayPlannedMinutes += taskEstimate;
          totalPlannedMinutes += taskEstimate;
          taskIndex++;
        } else if (tasksForDay.isEmpty) {
          tasksForDay.add(task);
          final overbooked = (dayPlannedMinutes + taskEstimate) - usableMinutesPerDay;
          dayPlannedMinutes += taskEstimate;
          totalPlannedMinutes += taskEstimate;
          totalOverbookedMinutes += overbooked;
          taskIndex++;
          break;
        } else {
          break;
        }
      }

      if (tasksForDay.isEmpty) {
        continue;
      }

      final dayPlan = await _createPlanForDay(
        tasks: tasksForDay,
        dayStartTime: startHour,
        dayEndTime: endHour,
        plannedMinutes: dayPlannedMinutes,
        usableMinutes: usableMinutesPerDay,
      );

      plansByDate[dateKey] = dayPlan;
      
      if (dayPlannedMinutes > usableMinutesPerDay) {
        final overbooked = dayPlannedMinutes - usableMinutesPerDay;
        explanations.add('${_formatDate(date)}: Overbooked by ${_formatMinutes(overbooked)}');
      }
    }

    while (taskIndex < flexibleTasks.length) {
      unplannedTasks.add(flexibleTasks[taskIndex]);
      taskIndex++;
    }

    if (totalOverbookedMinutes > 0) {
      explanations.insert(0, 'Overbooked by ${_formatMinutes(totalOverbookedMinutes)}');
    }

    if (plansByDate.isEmpty) {
      explanations.add('No tasks could be planned for the selected range.');
    } else {
      explanations.insert(0, 'Planned ${totalPlannedMinutes} minutes across ${plansByDate.length} day${plansByDate.length > 1 ? 's' : ''}');
    }

    return MultiDayDraftPlan(
      plansByDate: plansByDate,
      unplannedTasks: unplannedTasks,
      explanations: explanations,
    );
  }

  Future<DraftPlan> _createPlanForDay({
    required List<Task> tasks,
    required int dayStartTime,
    required int dayEndTime,
    required int plannedMinutes,
    required int usableMinutes,
  }) async {
    final tasksByBlock = <PlannedBlock, List<PlannedTaskItem>>{
      PlannedBlock.morning: [],
      PlannedBlock.afternoon: [],
      PlannedBlock.evening: [],
    };

    final morningCapacity = ((dayEndTime - dayStartTime) / 3 * 60).round();
    final afternoonCapacity = ((dayEndTime - dayStartTime) / 3 * 60).round();
    final eveningCapacity = ((dayEndTime - dayStartTime) / 3 * 60).round();

    int morningMinutes = 0;
    int afternoonMinutes = 0;
    int eveningMinutes = 0;

    for (final task in tasks) {
      final taskEstimate = task.estimate ?? 60;
      PlannedBlock? selectedBlock;

      if (task.priority == 'high' && morningMinutes + taskEstimate <= morningCapacity) {
        selectedBlock = PlannedBlock.morning;
        morningMinutes += taskEstimate;
      } else if (afternoonMinutes + taskEstimate <= afternoonCapacity) {
        selectedBlock = PlannedBlock.afternoon;
        afternoonMinutes += taskEstimate;
      } else if (eveningMinutes + taskEstimate <= eveningCapacity) {
        selectedBlock = PlannedBlock.evening;
        eveningMinutes += taskEstimate;
      } else if (morningMinutes + taskEstimate <= morningCapacity) {
        selectedBlock = PlannedBlock.morning;
        morningMinutes += taskEstimate;
      } else {
        selectedBlock = PlannedBlock.afternoon;
        afternoonMinutes += taskEstimate;
      }

      final order = tasksByBlock[selectedBlock]!.length;
      tasksByBlock[selectedBlock]!.add(PlannedTaskItem(
        task: task,
        plannedBlock: selectedBlock,
        order: order,
      ));
    }

    final explanations = <String>[];
    if (tasksByBlock[PlannedBlock.morning]!.isNotEmpty) {
      explanations.add('${tasksByBlock[PlannedBlock.morning]!.length} task${tasksByBlock[PlannedBlock.morning]!.length > 1 ? 's' : ''} in morning');
    }
    if (tasksByBlock[PlannedBlock.afternoon]!.isNotEmpty) {
      explanations.add('${tasksByBlock[PlannedBlock.afternoon]!.length} task${tasksByBlock[PlannedBlock.afternoon]!.length > 1 ? 's' : ''} in afternoon');
    }
    if (tasksByBlock[PlannedBlock.evening]!.isNotEmpty) {
      explanations.add('${tasksByBlock[PlannedBlock.evening]!.length} task${tasksByBlock[PlannedBlock.evening]!.length > 1 ? 's' : ''} in evening');
    }

    return DraftPlan(
      tasksByBlock: tasksByBlock,
      unplannedTasks: [],
      explanations: explanations,
    );
  }

  String _formatDate(DateTime date) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}';
  }

  String _formatMinutes(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    }
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) {
      return '$hours ${hours == 1 ? 'hour' : 'hours'}';
    }
    return '$hours ${hours == 1 ? 'hour' : 'hours'} $mins min';
  }

  bool get canUseAiPlanning => _subscriptionStore.isSubscribed;
}

