import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';

@singleton
class TaskFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference _tasksCollection(String userId) {
    return _firestore.collection('users').doc(userId).collection('tasks');
  }

  Stream<List<Task>> getTasksStream(String userId) {
    return _tasksCollection(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => _documentToTask(doc))
            .toList());
  }

  Future<List<Task>> getTasks(String userId) async {
    final snapshot = await _tasksCollection(userId)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => _documentToTask(doc)).toList();
  }

  Future<Task> createTask(String userId, Task task) async {
    final taskData = _taskToMap(task);
    taskData['createdAt'] = FieldValue.serverTimestamp();
    taskData['updatedAt'] = FieldValue.serverTimestamp();

    final docRef = await _tasksCollection(userId).add(taskData);
    return task.copyWith(id: docRef.id);
  }

  Future<void> updateTask(String userId, Task task) async {
    final taskData = _taskToMap(task);
    taskData['updatedAt'] = FieldValue.serverTimestamp();
    await _tasksCollection(userId).doc(task.id).update(taskData);
  }

  Future<void> deleteTask(String userId, String taskId) async {
    await _tasksCollection(userId).doc(taskId).delete();
  }

  Task _documentToTask(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    
    // Handle status conversion (backward compatible)
    TaskStatus status;
    if (data['status'] != null) {
      status = Task.statusFromJson(data['status']);
    } else if (data['completed'] == true) {
      status = TaskStatus.completed;
    } else {
      status = TaskStatus.todo;
    }
    
    final estimate = data['estimate'] ?? data['timeEstimateMinutes'];
    
    // Handle plannedBlock conversion
    PlannedBlock? plannedBlock;
    if (data['plannedBlock'] != null) {
      plannedBlock = Task.plannedBlockFromJson(data['plannedBlock']);
    }
    
    return Task(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'],
      status: status,
      priority: data['priority'] ?? 'medium',
      estimate: estimate != null ? (estimate is int ? estimate : estimate.toInt()) : null,
      plannedBlock: plannedBlock,
      startTime: data['startTime']?.toDate(),
      endTime: data['endTime']?.toDate(),
      dueDate: data['dueDate']?.toDate(),
      reminder: data['reminder']?.toDate(),
      createdAt: data['createdAt']?.toDate(),
      updatedAt: data['updatedAt']?.toDate(),
      startedAt: data['startedAt']?.toDate(),
      plannedForDate: data['plannedForDate'] != null
          ? (data['plannedForDate'] is Timestamp
              ? (data['plannedForDate'] as Timestamp).toDate()
              : data['plannedForDate'] as DateTime?)
          : null,
      extendedMinutes: data['extendedMinutes'] ?? 0,
    );
  }

  Map<String, dynamic> _taskToMap(Task task) {
    return {
      'title': task.title,
      'description': task.description,
      'status': Task.statusToJson(task.status),
      'priority': task.priority,
      'estimate': task.estimate,
      'plannedBlock': Task.plannedBlockToJson(task.plannedBlock),
      'startTime': task.startTime,
      'endTime': task.endTime,
      'dueDate': task.dueDate,
      'reminder': task.reminder,
      'startedAt': task.startedAt,
      'plannedForDate': task.plannedForDate != null
          ? Timestamp.fromDate(task.plannedForDate!)
          : null,
      'extendedMinutes': task.extendedMinutes,
    };
  }
}

