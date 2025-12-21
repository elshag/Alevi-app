import 'package:injectable/injectable.dart';
import '../../data/datasources/focus_firestore_service.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/entities/focus_session.dart';

@singleton
class FocusStatisticsService {
  final FocusFirestoreService _focusFirestoreService;
  final AuthStore _authStore;

  FocusStatisticsService(this._focusFirestoreService, this._authStore);

  Future<Map<String, dynamic>> getUserStatistics() async {
    if (!_authStore.isAuthenticated) {
      return _getEmptyStatistics();
    }

    final userId = _authStore.auth?.user.id;
    if (userId == null) {
      return _getEmptyStatistics();
    }

    return await _focusFirestoreService.getUserFocusStatistics(userId);
  }

  Stream<List<FocusSession>> getFocusSessionsStream() {
    if (!_authStore.isAuthenticated) {
      return Stream.value([]);
    }

    final userId = _authStore.auth?.user.id;
    if (userId == null) {
      return Stream.value([]);
    }

    return _focusFirestoreService.getFocusSessionsStream(userId);
  }

  Future<List<FocusSession>> getFocusSessions() async {
    if (!_authStore.isAuthenticated) {
      return [];
    }

    final userId = _authStore.auth?.user.id;
    if (userId == null) {
      return [];
    }

    return await _focusFirestoreService.getFocusSessions(userId);
  }

  Future<List<FocusSession>> getFocusSessionsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    if (!_authStore.isAuthenticated) {
      return [];
    }

    final userId = _authStore.auth?.user.id;
    if (userId == null) {
      return [];
    }

    return await _focusFirestoreService.getFocusSessionsByDateRange(
      userId,
      startDate,
      endDate,
    );
  }

  Map<String, dynamic> _getEmptyStatistics() {
    return {
      'totalSessions': 0,
      'totalMinutes': 0,
      'sessionsWithReflection': 0,
      'todaySessions': 0,
      'weekSessions': 0,
      'monthSessions': 0,
      'averageMinutesPerSession': 0.0,
    };
  }
}

