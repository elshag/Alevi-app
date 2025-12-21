import 'package:injectable/injectable.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../domain/stores/subscription_store.dart';

@singleton
class PaywallService {
  final NavigationService _navigationService;
  final SubscriptionStore _subscriptionStore;

  PaywallService(this._navigationService, this._subscriptionStore);

  Future<void> showPaywallIfNeeded({
    bool hasClickedWhatsNext = false,
    bool hasTriedAiPlanner = false,
    bool hasSeenWeeklyReport = false,
  }) async {
    if (_subscriptionStore.isSubscribed) {
      return;
    }

    final shouldShow = _subscriptionStore.shouldShowPaywall(
      hasClickedWhatsNext: hasClickedWhatsNext,
      hasTriedAiPlanner: hasTriedAiPlanner,
      hasSeenWeeklyReport: hasSeenWeeklyReport,
    );

    if (shouldShow) {
      _subscriptionStore.markPaywallSeen();
      _navigationService.push(AppRoutes.paywall);
    }
  }

  void onWhatsNextClicked() {
    showPaywallIfNeeded(hasClickedWhatsNext: true);
  }

  void onAiPlannerTried() {
    showPaywallIfNeeded(hasTriedAiPlanner: true);
  }

  void onWeeklyReportViewed() {
    showPaywallIfNeeded(hasSeenWeeklyReport: true);
  }

  void onFocusSessionCompleted() {
    _subscriptionStore.incrementFocusSessions();
    showPaywallIfNeeded();
  }

  void showPaywall() {
    _navigationService.push(AppRoutes.paywall);
  }
}

