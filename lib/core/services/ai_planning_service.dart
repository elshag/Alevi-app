import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../domain/entities/draft_plan.dart';
import '../../domain/entities/ai_chat_message.dart';
import '../../domain/stores/subscription_store.dart';
import 'ai_service.dart';

@singleton
class AiPlanningService {
  final SubscriptionStore _subscriptionStore;
  final AiService _aiService;

  AiPlanningService(this._subscriptionStore, this._aiService);

  Future<DraftPlan> createDraftPlan({
    required List<Task> allTasks,
    required int? dayStartTime,
    required int? dayEndTime,
  }) async {
    // Use AI-powered planning if subscribed, otherwise use simple algorithm
    if (_subscriptionStore.isSubscribed) {
      try {
        return await _createDraftPlanWithAi(allTasks, dayStartTime, dayEndTime);
      } catch (e) {
        debugPrint('AI planning failed, falling back to simple algorithm: $e');
        // Fall through to simple algorithm
      }
    }

    // Simple algorithm fallback
    return _createDraftPlanSimple(allTasks, dayStartTime, dayEndTime);
  }

  Future<DraftPlan> _createDraftPlanWithAi(
    List<Task> allTasks,
    int? dayStartTime,
    int? dayEndTime,
  ) async {
    final flexibleTasks = allTasks
        .where((t) => t.isUnplanned && t.status != TaskStatus.completed)
        .toList();

    if (flexibleTasks.isEmpty) {
      return DraftPlan(
        tasksByBlock: {
          PlannedBlock.morning: [],
          PlannedBlock.afternoon: [],
          PlannedBlock.evening: [],
        },
        unplannedTasks: [],
        explanations: ['All tasks are already planned!'],
      );
    }

    final startHour = dayStartTime ?? 6;
    final endHour = dayEndTime ?? 22;

    // Build task context for AI
    final taskDescriptions = flexibleTasks
        .asMap()
        .entries
        .map((entry) {
          final task = entry.value;
          return '${entry.key + 1}. ${task.title} (Priority: ${task.priority}, Estimate: ${task.estimate ?? 60} min)';
        })
        .join('\n');

    final prompt =
        '''
You are a productivity planning assistant. Create an optimal daily schedule.

Available time: ${startHour}:00 - ${endHour}:00
Time blocks:
- Morning (6 AM - 12 PM): Best for high-priority, focused work
- Afternoon (12 PM - 6 PM): Good for medium-priority tasks  
- Evening (6 PM - 11 PM): Lighter tasks, wrap-up work

Tasks to plan:
$taskDescriptions

Consider:
- High priority tasks → morning (peak focus)
- Task estimates and realistic time
- Energy levels throughout day
- Balance across time blocks
- Don't overbook

Respond in JSON:
{
  "tasks": [
    {"index": 0, "plannedBlock": "morning|afternoon|evening"}
  ],
  "explanations": ["explanation 1", "explanation 2"]
}

Return only valid JSON.
''';

    try {
      final response = await _aiService.chatCompletion(
        messages: [AiChatMessage.user(prompt)],
        systemPrompt:
            'You are a productivity planning assistant. Always respond with valid JSON only.',
        temperature: 0.5,
        maxTokens: 1000,
      );

      // Parse AI response
      final tasksByBlock = <PlannedBlock, List<PlannedTaskItem>>{
        PlannedBlock.morning: [],
        PlannedBlock.afternoon: [],
        PlannedBlock.evening: [],
      };
      final explanations = <String>[];
      final unplannedTasks = <Task>[];

      // Extract task planning from JSON
      final taskMatches = RegExp(r'\{"index"[^}]+\}').allMatches(response);
      final plannedIndices = <int>{};

      for (final match in taskMatches) {
        final taskJson = match.group(0)!;
        final indexMatch = RegExp(r'"index"\s*:\s*(\d+)').firstMatch(taskJson);
        final blockMatch = RegExp(
          r'"plannedBlock"\s*:\s*"([^"]+)"',
        ).firstMatch(taskJson);

        if (indexMatch != null) {
          final index = int.tryParse(indexMatch.group(1)!);
          if (index != null && index < flexibleTasks.length) {
            plannedIndices.add(index);
            final task = flexibleTasks[index];
            final blockStr = blockMatch?.group(1)?.toLowerCase() ?? 'afternoon';
            final plannedBlock = _parsePlannedBlock(blockStr);

            tasksByBlock[plannedBlock]!.add(
              PlannedTaskItem(
                task: task,
                plannedBlock: plannedBlock,
                order: tasksByBlock[plannedBlock]!.length,
              ),
            );
          }
        }
      }

      // Add unplanned tasks
      for (int i = 0; i < flexibleTasks.length; i++) {
        if (!plannedIndices.contains(i)) {
          unplannedTasks.add(flexibleTasks[i]);
        }
      }

      // Extract explanations
      final explanationMatch = RegExp(
        r'"explanations"\s*:\s*\[([^\]]+)\]',
      ).firstMatch(response);
      if (explanationMatch != null) {
        final explanationsStr = explanationMatch.group(1)!;
        final explanationItems = RegExp(
          r'"([^"]+)"',
        ).allMatches(explanationsStr);
        for (final match in explanationItems) {
          explanations.add(match.group(1)!);
        }
      }

      // Default explanations if none from AI
      if (explanations.isEmpty) {
        if (tasksByBlock[PlannedBlock.morning]!.isNotEmpty) {
          explanations.add(
            'Scheduled ${tasksByBlock[PlannedBlock.morning]!.length} high-priority task${tasksByBlock[PlannedBlock.morning]!.length > 1 ? 's' : ''} in the morning for peak focus',
          );
        }
        if (tasksByBlock[PlannedBlock.afternoon]!.isNotEmpty) {
          explanations.add(
            'Planned ${tasksByBlock[PlannedBlock.afternoon]!.length} task${tasksByBlock[PlannedBlock.afternoon]!.length > 1 ? 's' : ''} for the afternoon',
          );
        }
        if (tasksByBlock[PlannedBlock.evening]!.isNotEmpty) {
          explanations.add(
            'Scheduled ${tasksByBlock[PlannedBlock.evening]!.length} lighter task${tasksByBlock[PlannedBlock.evening]!.length > 1 ? 's' : ''} for the evening',
          );
        }
        if (unplannedTasks.isNotEmpty) {
          explanations.add(
            'Left ${unplannedTasks.length} task${unplannedTasks.length > 1 ? 's' : ''} unplanned to avoid overload',
          );
        }
      }

      return DraftPlan(
        tasksByBlock: tasksByBlock,
        unplannedTasks: unplannedTasks,
        explanations: explanations.isEmpty
            ? ['AI-generated plan for your day']
            : explanations,
      );
    } catch (e) {
      debugPrint('Error in AI draft plan creation: $e');
      rethrow;
    }
  }

  DraftPlan _createDraftPlanSimple(
    List<Task> allTasks,
    int? dayStartTime,
    int? dayEndTime,
  ) {
    final fixedEvents = allTasks
        .where((t) => t.startTime != null && t.endTime != null)
        .toList();
    final plannedTasks = allTasks
        .where((t) => t.isPlanned && t.status != TaskStatus.completed)
        .toList();
    final flexibleTasks = allTasks
        .where((t) => t.isUnplanned && t.status != TaskStatus.completed)
        .toList();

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

    final plannedTasksMinutes = plannedTasks.fold<int>(
      0,
      (sum, task) => sum + (task.estimate ?? 60),
    );

    final availableForNewTasks =
        usableMinutes - fixedEventsMinutes - plannedTasksMinutes;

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

      if (task.priority == 'high' &&
          morningMinutes + taskEstimate <= morningCapacity) {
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
      tasksByBlock[selectedBlock]!.add(
        PlannedTaskItem(task: task, plannedBlock: selectedBlock, order: order),
      );
      totalPlannedMinutes += taskEstimate;
    }

    if (tasksByBlock[PlannedBlock.morning]!.isNotEmpty) {
      explanations.add(
        'Kept ${tasksByBlock[PlannedBlock.morning]!.length} task${tasksByBlock[PlannedBlock.morning]!.length > 1 ? 's' : ''} in the morning — needs focus',
      );
    }

    if (tasksByBlock[PlannedBlock.afternoon]!.isNotEmpty) {
      explanations.add(
        'Moved ${tasksByBlock[PlannedBlock.afternoon]!.length} task${tasksByBlock[PlannedBlock.afternoon]!.length > 1 ? 's' : ''} to afternoon — lighter tasks',
      );
    }

    if (tasksByBlock[PlannedBlock.evening]!.isNotEmpty) {
      explanations.add(
        'Scheduled ${tasksByBlock[PlannedBlock.evening]!.length} task${tasksByBlock[PlannedBlock.evening]!.length > 1 ? 's' : ''} for evening',
      );
    }

    if (unplannedTasks.isNotEmpty) {
      explanations.add(
        'Left ${unplannedTasks.length} task${unplannedTasks.length > 1 ? 's' : ''} unplanned to avoid overload',
      );
    }

    final totalPlannedCount = tasksByBlock.values.fold(
      0,
      (sum, tasks) => sum + tasks.length,
    );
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

    try {
      // Use AI to intelligently plan tasks
      return await _planTasksWithAi(unplannedTasks);
    } catch (e) {
      // Fallback to simple planning if AI fails
      return _planTasksSimple(unplannedTasks);
    }
  }

  Future<Map<String, Map<String, dynamic>>> _planTasksWithAi(
    List<Task> unplannedTasks,
  ) async {
    // Build task context for AI
    final taskDescriptions = unplannedTasks
        .asMap()
        .entries
        .map((entry) {
          final task = entry.value;
          return '${entry.key + 1}. ${task.title} (Priority: ${task.priority}, Estimate: ${task.estimate ?? 60} min)';
        })
        .join('\n');

    final prompt =
        '''
You are a productivity planning assistant. Plan these unplanned tasks across three time blocks: morning (6 AM - 12 PM), afternoon (12 PM - 6 PM), and evening (6 PM - 11 PM).

Tasks to plan:
$taskDescriptions

Consider:
- High priority tasks should be scheduled in the morning when focus is highest
- Task estimates and realistic time allocation
- Energy levels throughout the day
- Balance tasks across time blocks

Respond in JSON format:
{
  "tasks": [
    {
      "index": 0,
      "plannedBlock": "morning|afternoon|evening",
      "estimate": number (minutes),
      "reasoning": "brief explanation"
    }
  ]
}

Return only valid JSON, no additional text.
''';

    final response = await _aiService.chatCompletion(
      messages: [AiChatMessage.user(prompt)],
      systemPrompt:
          'You are a productivity planning assistant. Always respond with valid JSON only.',
      temperature: 0.5, // More deterministic for planning
      maxTokens: 1000,
    );

    // Parse AI response
    final plannedTasks = <String, Map<String, dynamic>>{};

    try {
      // Simple JSON parsing (in production, use proper JSON parser)
      final jsonMatch = RegExp(r'\{[^}]+\}').firstMatch(response);
      if (jsonMatch != null) {
        // Extract task planning from response
        final taskMatches = RegExp(r'\{"index"[^}]+\}').allMatches(response);
        for (final match in taskMatches) {
          final taskJson = match.group(0)!;
          final indexMatch = RegExp(
            r'"index"\s*:\s*(\d+)',
          ).firstMatch(taskJson);
          final blockMatch = RegExp(
            r'"plannedBlock"\s*:\s*"([^"]+)"',
          ).firstMatch(taskJson);
          final estimateMatch = RegExp(
            r'"estimate"\s*:\s*(\d+)',
          ).firstMatch(taskJson);

          if (indexMatch != null) {
            final index = int.tryParse(indexMatch.group(1)!);
            if (index != null && index < unplannedTasks.length) {
              final task = unplannedTasks[index];
              final blockStr =
                  blockMatch?.group(1)?.toLowerCase() ?? 'afternoon';
              final plannedBlock = _parsePlannedBlock(blockStr);
              final estimate = estimateMatch != null
                  ? int.tryParse(estimateMatch.group(1)!)
                  : task.estimate ?? 60;

              plannedTasks[task.id] = {
                'plannedBlock': plannedBlock,
                'estimate': estimate,
                'status': TaskStatus.planned,
              };
            }
          }
        }
      }
    } catch (e) {
      // If parsing fails, fall back to simple planning
      return _planTasksSimple(unplannedTasks);
    }

    // If AI didn't plan all tasks, use simple planning for the rest
    if (plannedTasks.length < unplannedTasks.length) {
      final unplannedIds = unplannedTasks
          .where((t) => !plannedTasks.containsKey(t.id))
          .toList();
      final simplePlanned = _planTasksSimple(unplannedIds);
      plannedTasks.addAll(simplePlanned);
    }

    return plannedTasks;
  }

  Map<String, Map<String, dynamic>> _planTasksSimple(List<Task> tasks) {
    final plannedTasks = <String, Map<String, dynamic>>{};
    final timeBlocks = [
      PlannedBlock.morning,
      PlannedBlock.afternoon,
      PlannedBlock.evening,
    ];
    final defaultEstimates = [60, 90, 45];

    for (int i = 0; i < tasks.length; i++) {
      final task = tasks[i];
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

  PlannedBlock _parsePlannedBlock(String blockStr) {
    final lower = blockStr.toLowerCase();
    if (lower.contains('morning')) return PlannedBlock.morning;
    if (lower.contains('evening')) return PlannedBlock.evening;
    return PlannedBlock.afternoon;
  }

  Future<MultiDayDraftPlan> createDraftPlanForRange({
    required List<Task> allTasks,
    required int? dayStartTime,
    required int? dayEndTime,
    required List<DateTime> dateRange,
  }) async {
    final flexibleTasks = allTasks
        .where((t) => t.isUnplanned && t.status != TaskStatus.completed)
        .toList();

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

      while (taskIndex < flexibleTasks.length &&
          tasksForDay.length < tasksPerDay * 2) {
        final task = flexibleTasks[taskIndex];
        final taskEstimate = task.estimate ?? 60;

        if (dayPlannedMinutes + taskEstimate <= usableMinutesPerDay) {
          tasksForDay.add(task);
          dayPlannedMinutes += taskEstimate;
          totalPlannedMinutes += taskEstimate;
          taskIndex++;
        } else if (tasksForDay.isEmpty) {
          tasksForDay.add(task);
          final overbooked =
              (dayPlannedMinutes + taskEstimate) - usableMinutesPerDay;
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
        explanations.add(
          '${_formatDate(date)}: Overbooked by ${_formatMinutes(overbooked)}',
        );
      }
    }

    while (taskIndex < flexibleTasks.length) {
      unplannedTasks.add(flexibleTasks[taskIndex]);
      taskIndex++;
    }

    if (totalOverbookedMinutes > 0) {
      explanations.insert(
        0,
        'Overbooked by ${_formatMinutes(totalOverbookedMinutes)}',
      );
    }

    if (plansByDate.isEmpty) {
      explanations.add('No tasks could be planned for the selected range.');
    } else {
      explanations.insert(
        0,
        'Planned ${totalPlannedMinutes} minutes across ${plansByDate.length} day${plansByDate.length > 1 ? 's' : ''}',
      );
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

      if (task.priority == 'high' &&
          morningMinutes + taskEstimate <= morningCapacity) {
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
      tasksByBlock[selectedBlock]!.add(
        PlannedTaskItem(task: task, plannedBlock: selectedBlock, order: order),
      );
    }

    final explanations = <String>[];
    if (tasksByBlock[PlannedBlock.morning]!.isNotEmpty) {
      explanations.add(
        '${tasksByBlock[PlannedBlock.morning]!.length} task${tasksByBlock[PlannedBlock.morning]!.length > 1 ? 's' : ''} in morning',
      );
    }
    if (tasksByBlock[PlannedBlock.afternoon]!.isNotEmpty) {
      explanations.add(
        '${tasksByBlock[PlannedBlock.afternoon]!.length} task${tasksByBlock[PlannedBlock.afternoon]!.length > 1 ? 's' : ''} in afternoon',
      );
    }
    if (tasksByBlock[PlannedBlock.evening]!.isNotEmpty) {
      explanations.add(
        '${tasksByBlock[PlannedBlock.evening]!.length} task${tasksByBlock[PlannedBlock.evening]!.length > 1 ? 's' : ''} in evening',
      );
    }

    return DraftPlan(
      tasksByBlock: tasksByBlock,
      unplannedTasks: [],
      explanations: explanations,
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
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
