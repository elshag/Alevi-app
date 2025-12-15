import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';

part 'subscription_store.g.dart';

@singleton
class SubscriptionStore = _SubscriptionStore with _$SubscriptionStore;

abstract class _SubscriptionStore with Store {
  @observable
  bool isSubscribed = false;

  @observable
  String? subscriptionType;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  int focusSessionsCount = 0;

  @observable
  bool hasSeenPaywall = false;

  @action
  Future<void> checkSubscriptionStatus() async {
    isLoading = true;
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      isSubscribed = false;
    } catch (e) {
      errorMessage = 'Failed to check subscription status';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> purchaseSubscription(String type) async {
    isLoading = true;
    errorMessage = null;
    try {
      await Future.delayed(const Duration(milliseconds: 1000));
      subscriptionType = type;
      isSubscribed = true;
      hasSeenPaywall = true;
    } catch (e) {
      errorMessage = 'Failed to purchase subscription';
    } finally {
      isLoading = false;
    }
  }

  @action
  void incrementFocusSessions() {
    focusSessionsCount++;
  }

  @action
  void markPaywallSeen() {
    hasSeenPaywall = true;
  }

  @action
  bool shouldShowPaywall({
    required bool hasClickedWhatsNext,
    required bool hasTriedAiPlanner,
    required bool hasSeenWeeklyReport,
  }) {
    if (hasSeenPaywall || isSubscribed) {
      return false;
    }

    return hasClickedWhatsNext ||
        hasTriedAiPlanner ||
        hasSeenWeeklyReport ||
        focusSessionsCount >= 3;
  }
}

