import 'package:injectable/injectable.dart';
import 'app_navigator.dart';
import '../../domain/stores/subscription_store.dart';
import '../../presentation/navigation/app_router.dart';

@singleton
class PaywallService {
  PaywallService(this._subscriptionStore, this._appNavigator);

  final SubscriptionStore _subscriptionStore;
  final AppNavigator _appNavigator;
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
      _appNavigator.push(const PaywallRoute());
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
    _appNavigator.push(const PaywallRoute());
  }
}
