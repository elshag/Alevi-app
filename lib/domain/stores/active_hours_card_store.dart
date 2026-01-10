import 'package:mobx/mobx.dart';

part 'active_hours_card_store.g.dart';

class ActiveHoursCardStore = _ActiveHoursCardStore with _$ActiveHoursCardStore;

abstract class _ActiveHoursCardStore with Store {
  @observable
  bool showCard = false;

  @observable
  bool isCheckingVisibility = true;

  @observable
  bool shouldRecheck = false;

  @action
  void setShowCard(bool value) {
    showCard = value;
  }

  @action
  void setIsCheckingVisibility(bool value) {
    isCheckingVisibility = value;
  }

  @action
  void setShouldRecheck(bool value) {
    shouldRecheck = value;
  }

  @action
  void updateVisibility({
    required bool hasDismissed,
    required bool hasDayRangeConfigured,
  }) {
    showCard = !hasDismissed && !hasDayRangeConfigured;
    isCheckingVisibility = false;
    
    if (hasDismissed && !hasDayRangeConfigured) {
      shouldRecheck = true;
    } else {
      shouldRecheck = false;
    }
  }

  @action
  void dismiss() {
    showCard = false;
    shouldRecheck = true;
  }

  @action
  void reset() {
    showCard = false;
    isCheckingVisibility = true;
    shouldRecheck = false;
  }
}

