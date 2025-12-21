import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/task.dart';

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
    return Task(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'],
      completed: data['completed'] ?? false,
      priority: data['priority'] ?? 'medium',
      timeEstimateMinutes: data['timeEstimateMinutes'] ?? 0,
      dueDate: data['dueDate']?.toDate(),
      reminder: data['reminder']?.toDate(),
      createdAt: data['createdAt']?.toDate(),
      updatedAt: data['updatedAt']?.toDate(),
      startedAt: data['startedAt']?.toDate(),
      extendedMinutes: data['extendedMinutes'] ?? 0,
    );
  }

  Map<String, dynamic> _taskToMap(Task task) {
    return {
      'title': task.title,
      'description': task.description,
      'completed': task.completed,
      'priority': task.priority,
      'timeEstimateMinutes': task.timeEstimateMinutes,
      'dueDate': task.dueDate,
      'reminder': task.reminder,
      'startedAt': task.startedAt,
      'extendedMinutes': task.extendedMinutes,
    };
  }
}

