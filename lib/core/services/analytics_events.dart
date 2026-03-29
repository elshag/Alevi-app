class AnalyticsEvents {
  AnalyticsEvents._();

  static const String appOpened = 'app_opened';
  static const String screenOpened = 'screen_opened';
  static const String modalOpened = 'modal_opened';
  static const String dashboardCoachClicked = 'dashboard_coach_clicked';
  static const String dashboardSmartPlanClicked =
      'dashboard_smart_plan_clicked';
  static const String dashboardFocusModeClicked =
      'dashboard_focus_mode_clicked';
  static const String dashboardAddTaskClicked = 'dashboard_add_task_clicked';
  static const String dashboardTaskStartClicked =
      'dashboard_task_start_clicked';
  static const String dashboardTaskCompleteClicked =
      'dashboard_task_complete_clicked';
  static const String taskCreated = 'task_created';
  static const String taskDeleted = 'task_deleted';
  static const String planGenerated = 'plan_generated';
  static const String planFailed = 'plan_failed';
  static const String overloadDetected = 'overload_detected';
  static const String aiChatOpened = 'ai_chat_opened';
  static const String aiMessageSent = 'ai_message_sent';
  static const String subscriptionPaywallViewed = 'subscription_paywall_viewed';
  static const String subscriptionStarted = 'subscription_started';
}

class AnalyticsParams {
  AnalyticsParams._();

  static const String source = 'source';
  static const String startup = 'startup';
  static const String userId = 'user_id';
  static const String screenName = 'screen_name';
  static const String modalName = 'modal_name';
  static const String taskId = 'task_id';
  static const String authState = 'auth_state';
  static const String sourceScreen = 'source_screen';
  static const String planType = 'plan_type';
  static const String reason = 'reason';
  static const String messageLength = 'message_length';
  static const String subscriptionType = 'subscription_type';
}
