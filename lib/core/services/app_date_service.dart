import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class AppDateService {
  static const String _lastAppOpenDateKey = 'last_app_open_date';

  Future<DateTime?> getLastAppOpenDate() async {
    final prefs = await SharedPreferences.getInstance();
    final dateString = prefs.getString(_lastAppOpenDateKey);
    if (dateString == null) return null;
    return DateTime.parse(dateString);
  }

  Future<void> updateLastAppOpenDate(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastAppOpenDateKey, date.toIso8601String());
  }

  bool isNewDay(DateTime currentDate, DateTime? lastDate) {
    if (lastDate == null) return true;
    return _isSameDay(currentDate, lastDate) == false;
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return _isSameDay(now, date);
  }

  bool isBeforeToday(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(date.year, date.month, date.day);
    return taskDate.isBefore(today);
  }
}
