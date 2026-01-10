import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class ActiveHoursService {
  static const String _activeHoursCardDismissedKeyPrefix = 'active_hours_card_dismissed_';
  static const String _activeHoursCardDismissedTimestampKeyPrefix = 'active_hours_card_dismissed_timestamp_';

  String _getDismissedKey(String? userId) {
    return '$_activeHoursCardDismissedKeyPrefix${userId ?? 'anonymous'}';
  }

  String _getDismissedTimestampKey(String? userId) {
    return '$_activeHoursCardDismissedTimestampKeyPrefix${userId ?? 'anonymous'}';
  }

  Future<void> resetActiveHoursCardDismissalForUser(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_getDismissedKey(userId));
    await prefs.remove(_getDismissedTimestampKey(userId));
  }

    Future<bool> hasDismissedActiveHoursCard(String? userId) async {
    if (userId == null) return false;
    
    final prefs = await SharedPreferences.getInstance();
    final dismissed = prefs.getBool(_getDismissedKey(userId)) ?? false;
    
    if (!dismissed) return false;
    
    final dismissedTimestamp = prefs.getInt(_getDismissedTimestampKey(userId));
    if (dismissedTimestamp == null) {
      await prefs.remove(_getDismissedKey(userId));
      return false;
    }
    
    final now = DateTime.now().millisecondsSinceEpoch;
    final oneMinuteInMs = 60 * 1000;
    final timePassed = now - dismissedTimestamp;
    
    if (timePassed >= oneMinuteInMs) {
      await prefs.remove(_getDismissedKey(userId));
      await prefs.remove(_getDismissedTimestampKey(userId));
      return false;
    }
    
    return true;
  }

  Future<void> dismissActiveHoursCard(String? userId) async {
    if (userId == null) return;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_getDismissedKey(userId), true);
    await prefs.setInt(_getDismissedTimestampKey(userId), DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> resetActiveHoursCardDismissal(String? userId) async {
    if (userId == null) return;
    await resetActiveHoursCardDismissalForUser(userId);
  }
}

