import 'package:injectable/injectable.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../domain/stores/subscription_store.dart';

@singleton
class AiPlanningService {
  final SubscriptionStore _subscriptionStore;

  AiPlanningService(this._subscriptionStore);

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
    final defaultEstimates = [60, 90, 45]; // Default estimates in minutes
    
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

  bool get canUseAiPlanning => _subscriptionStore.isSubscribed;
}

