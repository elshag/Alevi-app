import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/focus_session.dart';

@singleton
class FocusFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference _focusSessionsCollection(String userId) {
    return _firestore.collection('users').doc(userId).collection('focusSessions');
  }

  Stream<List<FocusSession>> getFocusSessionsStream(String userId) {
    return _focusSessionsCollection(userId)
        .orderBy('completedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => _documentToFocusSession(doc))
            .toList());
  }

  Future<List<FocusSession>> getFocusSessions(String userId) async {
    final snapshot = await _focusSessionsCollection(userId)
        .orderBy('completedAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => _documentToFocusSession(doc)).toList();
  }

  Future<List<FocusSession>> getFocusSessionsByDateRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final snapshot = await _focusSessionsCollection(userId)
        .where('completedAt', isGreaterThanOrEqualTo: startDate)
        .where('completedAt', isLessThanOrEqualTo: endDate)
        .orderBy('completedAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => _documentToFocusSession(doc)).toList();
  }

  Future<FocusSession> createFocusSession(String userId, FocusSession session) async {
    final sessionData = _focusSessionToMap(session);
    sessionData['createdAt'] = FieldValue.serverTimestamp();
    sessionData['completedAt'] = FieldValue.serverTimestamp();

    final docRef = await _focusSessionsCollection(userId).add(sessionData);
    return session.copyWith(id: docRef.id);
  }

  Future<void> updateFocusSession(String userId, FocusSession session) async {
    final sessionData = _focusSessionToMap(session);
    await _focusSessionsCollection(userId).doc(session.id).update(sessionData);
  }

  Future<Map<String, dynamic>> getUserFocusStatistics(String userId) async {
    final sessions = await getFocusSessions(userId);
    
    final totalSessions = sessions.length;
    final totalMinutes = sessions.fold<int>(
      0,
      (sum, session) => sum + (session.durationSeconds ~/ 60),
    );
    final sessionsWithReflection = sessions.where((s) => s.reflection != null && s.reflection!.isNotEmpty).length;
    
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todaySessions = sessions.where((s) => 
      s.completedAt != null && s.completedAt!.isAfter(todayStart)
    ).length;

    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekStartDate = DateTime(weekStart.year, weekStart.month, weekStart.day);
    final weekSessions = sessions.where((s) => 
      s.completedAt != null && s.completedAt!.isAfter(weekStartDate)
    ).length;

    final monthStart = DateTime(now.year, now.month, 1);
    final monthSessions = sessions.where((s) => 
      s.completedAt != null && s.completedAt!.isAfter(monthStart)
    ).length;

    return {
      'totalSessions': totalSessions,
      'totalMinutes': totalMinutes,
      'sessionsWithReflection': sessionsWithReflection,
      'todaySessions': todaySessions,
      'weekSessions': weekSessions,
      'monthSessions': monthSessions,
      'averageMinutesPerSession': totalSessions > 0 ? totalMinutes / totalSessions : 0.0,
    };
  }

  FocusSession _documentToFocusSession(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FocusSession(
      id: doc.id,
      intention: data['intention'] ?? '',
      reflection: data['reflection'],
      durationSeconds: data['durationSeconds'] ?? 0,
      completedAt: (data['completedAt'] as Timestamp?)?.toDate(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> _focusSessionToMap(FocusSession session) {
    return {
      'intention': session.intention,
      'reflection': session.reflection,
      'durationSeconds': session.durationSeconds,
      'completedAt': session.completedAt,
    };
  }
}

