import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import '../entities/message.dart';
import 'package:intl/intl.dart';
import '../../l10n/app_localizations.dart';

part 'coach_store.g.dart';

@singleton
class CoachStore = _CoachStore with _$CoachStore;

abstract class _CoachStore with Store {
  @observable
  ObservableList<Message> messages = ObservableList<Message>.of([]);

  AppLocalizations? _l10n;

  @action
  void initializeMessages(AppLocalizations l10n) {
    _l10n = l10n;
    messages = ObservableList<Message>.of([
      Message(
        id: 1,
        type: "ai",
        text: l10n.aiCoachGreeting,
        time: "9:00 AM",
      ),
      Message(
        id: 2,
        type: "user",
        text: l10n.feelingOverwhelmed,
        time: "9:02 AM",
      ),
      Message(
        id: 3,
        type: "ai",
        text: l10n.aiCoachResponse,
        time: "9:02 AM",
      ),
    ]);
  }

  void updateLocalization(AppLocalizations l10n) {
    _l10n = l10n;
  }

  @action
  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    final now = DateTime.now();
    final timeStr = DateFormat('h:mm a').format(now);

    messages.add(
      Message(id: messages.length + 1, type: "user", text: text, time: timeStr),
    );

    final responseText = _l10n?.aiCoachGenericResponse;

    if (responseText != null) {
      Future.delayed(const Duration(seconds: 1), () {
        messages.add(
          Message(
            id: messages.length + 2,
            type: "ai",
            text: responseText,
            time: DateFormat('h:mm a').format(DateTime.now()),
          ),
        );
      });
    }
  }
}
