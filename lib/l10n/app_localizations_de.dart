// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Alevi';

  @override
  String get home => 'Startseite';

  @override
  String get planner => 'Planer';

  @override
  String get coach => 'Coach';

  @override
  String get profile => 'Profil';

  @override
  String get login => 'Anmelden';

  @override
  String get welcomeBack => 'Willkommen zurück';

  @override
  String get welcome => 'Willkommen!';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get signUp => 'Registrieren';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get fullName => 'Vollständiger Name';

  @override
  String get dontHaveAccount => 'Noch kein Konto? ';

  @override
  String get alreadyHaveAccount => 'Bereits ein Konto? ';

  @override
  String get rememberPassword => 'Passwort merken? ';

  @override
  String get backToLogin => 'Zurück zur Anmeldung';

  @override
  String get sendResetLink => 'Zurücksetzen-Link senden';

  @override
  String get emailSent => 'E-Mail gesendet';

  @override
  String emailSentMessage(String email) {
    return 'Wir haben einen Link zum Zurücksetzen des Passworts an $email gesendet';
  }

  @override
  String get enterEmailReset =>
      'Geben Sie Ihre E-Mail-Adresse ein und wir senden Ihnen einen Link zum Zurücksetzen Ihres Passworts.';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein';

  @override
  String get loginToAccessProfile =>
      'Melden Sie sich an, um auf Ihr Profil zuzugreifen und Ihr Konto zu verwalten';

  @override
  String get createAccountAction => 'Konto erstellen';

  @override
  String get newTask => 'Neue Aufgabe';

  @override
  String get taskTitle => 'Aufgabentitel';

  @override
  String get taskTitleRequired => 'Aufgabentitel *';

  @override
  String get whatNeedsToBeDone => 'Was muss erledigt werden?';

  @override
  String get description => 'Beschreibung';

  @override
  String get addDetails => 'Details hinzufügen...';

  @override
  String get timeEstimate => 'Zeitschätzung (Minuten)';

  @override
  String get timeEstimateExample => 'z.B. 30, 60, 120';

  @override
  String get priority => 'Priorität';

  @override
  String get quickOptions => 'Schnelloptionen';

  @override
  String get setDueDate => 'Fälligkeitsdatum festlegen';

  @override
  String get today => 'Heute';

  @override
  String get setReminder => 'Erinnerung festlegen';

  @override
  String get none => 'Keine';

  @override
  String get createTask => 'Aufgabe erstellen';

  @override
  String get focusMode => 'Fokusmodus';

  @override
  String get smartPlan => 'Intelligenter Plan';

  @override
  String get quickActions => 'Schnellaktionen';

  @override
  String get yourTasks => 'Laufend';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get totalTasks => 'Gesamtaufgaben';

  @override
  String get tasksStory => 'Aufgabenverlauf';

  @override
  String get viewCompletedTasks => 'Abgeschlossene Aufgaben anzeigen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get managePreferences => 'Einstellungen verwalten';

  @override
  String get settingsComingSoon => 'Einstellungen kommen bald!';

  @override
  String get languages => 'Sprachen';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get manageNotifications => 'Benachrichtigungseinstellungen verwalten';

  @override
  String get logout => 'Abmelden';

  @override
  String get signOut => 'Von Ihrem Konto abmelden';

  @override
  String get logoutConfirm => 'Möchten Sie sich wirklich abmelden?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get pleaseLoginToAccessCoach =>
      'Bitte melden Sie sich an, um auf den Coach zuzugreifen';

  @override
  String get loginToChatWithCoach =>
      'Melden Sie sich an, um mit Ihrem KI-Coach zu chatten';

  @override
  String get loginToSendMessages =>
      'Melden Sie sich an, um Nachrichten zu senden';

  @override
  String get pleaseLoginToAccessPlanner =>
      'Bitte melden Sie sich an, um auf den Planer zuzugreifen';

  @override
  String get loginToViewSchedule =>
      'Melden Sie sich an, um Ihren Zeitplan anzuzeigen und zu optimieren';

  @override
  String get loginRequired => 'Anmeldung erforderlich';

  @override
  String get focusIntention => 'Fokusabsicht';

  @override
  String get setIntention => 'Absicht festlegen';

  @override
  String get whatDoYouWantToAchieve =>
      'Was möchten Sie in diesen 25 Minuten erreichen?';

  @override
  String get examples => 'Beispiele';

  @override
  String get exampleIntention1 => 'Einführung fertig schreiben';

  @override
  String get exampleIntention2 => '3 Kapitel durchgehen';

  @override
  String get exampleIntention3 => 'Design-Mockup fertigstellen';

  @override
  String get startFocus => 'Fokus starten';

  @override
  String get focusReflection => 'Fokusreflexion';

  @override
  String get reflection => 'Reflexion';

  @override
  String get takeMomentToReflect =>
      'Nehmen Sie sich einen Moment Zeit, um über Ihre Fokussitzung nachzudenken';

  @override
  String get yourIntention => 'Ihre Absicht';

  @override
  String get howDidItGo => 'Wie ist es gelaufen?';

  @override
  String get reflectionQuestion =>
      'Haben Sie Ihre Absicht erreicht, oder gab es etwas, das im Weg stand? Teilen Sie Ihre Gedanken und Reflexionen.';

  @override
  String get shareYourThoughts => 'Teilen Sie Ihre Gedanken...';

  @override
  String get skip => 'Überspringen';

  @override
  String get complete => 'Abgeschlossen';

  @override
  String get timeAboutToExpire =>
      '⏰ Ihre Zeit läuft gleich ab! Noch 10 Sekunden...';

  @override
  String get focusFor25Minutes =>
      'Konzentrieren Sie sich 25 Minuten lang, dann machen Sie eine 5-minütige Pause';

  @override
  String focusFor(int minutes) {
    return 'Konzentrieren Sie sich $minutes Minuten lang';
  }

  @override
  String get welcomeToAlevi => 'Willkommen bei Alevi';

  @override
  String get welcomeDescription =>
      'Ihr persönlicher Produktivitätsbegleiter, der Ihnen hilft, fokussiert, organisiert zu bleiben und Ihre Ziele zu erreichen.';

  @override
  String get focusAchieve => 'Fokus & Erfolg';

  @override
  String get focusAchieveDescription =>
      'Verwenden Sie unseren Fokustimer, um Ablenkungen zu eliminieren und Ihre wichtigsten Aufgaben mit tiefer Konzentration zu erledigen.';

  @override
  String get planYourSuccess => 'Planen Sie Ihren Erfolg';

  @override
  String get planYourSuccessDescription =>
      'Organisieren Sie Ihre Aufgaben, planen Sie Ihren Tag und erhalten Sie KI-gestützte Einblicke, um Ihre Produktivität zu maximieren.';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get next => 'Weiter';

  @override
  String get completeSomeTasks =>
      'Erledigen Sie einige Aufgaben, um sie hier zu sehen';

  @override
  String get stopGuessing =>
      'Hören Sie auf zu raten\nwas als Nächstes zu tun ist';

  @override
  String get letAiPlanYourDay =>
      'Lassen Sie die KI Ihren Tag in Sekunden planen';

  @override
  String get whatYoullGet => 'Was Sie erhalten';

  @override
  String get aiPlanning => 'KI-Planung';

  @override
  String get aiPlanningDescription => 'Ihr Tag in Sekunden geplant';

  @override
  String get clearPriorities => 'Klare Prioritäten';

  @override
  String get clearPrioritiesDescription =>
      'Wissen Sie genau, was als Nächstes zu tun ist';

  @override
  String get lessStress => 'Weniger Stress';

  @override
  String get lessStressDescription => 'Mehr Fortschritt, weniger Burnout';

  @override
  String get trackProgress => 'Fortschritt verfolgen';

  @override
  String get trackProgressDescription =>
      'Sehen Sie, wie sich Ihr Fokus wöchentlich verbessert';

  @override
  String get endWithClarity => 'Mit Klarheit enden';

  @override
  String get endWithClarityDescription =>
      'Kein Schuldgefühl mehr am Ende des Tages';

  @override
  String get seeItInAction => 'In Aktion sehen';

  @override
  String get chooseYourPlan => 'Wählen Sie Ihren Plan';

  @override
  String get monthly => 'Monatlich';

  @override
  String get annual => 'Jährlich';

  @override
  String get save50 => '50% sparen';

  @override
  String get sevenDayFreeTrial => '7-tägige kostenlose Testversion';

  @override
  String get cancelAnytime => 'Jederzeit kündbar • Keine Verpflichtung';

  @override
  String get user => 'Benutzer';

  @override
  String get focusTime => 'Fokuszeit';

  @override
  String get focusImprovement => 'Fokusverbesserung';

  @override
  String get completeProjectProposal => 'Projektvorschlag abschließen';

  @override
  String get basedOnSchedule =>
      'Basierend auf Ihrem Zeitplan konzentrieren Sie sich in den nächsten 25 Minuten auf \"Projektvorschlag abschließen\". Es ist Ihre Aufgabe mit höchster Priorität.';

  @override
  String get noPlannedTasksYet =>
      'Noch keine geplanten Aufgaben. Gehen Sie zum Planer, um Ihren Tag zu organisieren!';

  @override
  String get morning => 'Morgen';

  @override
  String get afternoon => 'Nachmittag';

  @override
  String get evening => 'Abend';

  @override
  String get dropTaskHere => 'Aufgabe hier ablegen';

  @override
  String get dragTasksHere => 'Aufgaben hierher ziehen';

  @override
  String get unplannedTasks => 'Ungeplante Aufgaben';

  @override
  String get min => 'Min';

  @override
  String get aiInsight => 'KI-Einblick';

  @override
  String get aiInsightMessage =>
      'Ihre produktivsten Stunden sind zwischen 13-15 Uhr. Ich habe Ihre Tiefenarbeits-Session für diese Zeit geplant.';

  @override
  String get timeEstimateOptional => 'Optional - z.B. 30, 60, 120';

  @override
  String get pleaseLoginToAddTasks =>
      'Bitte melden Sie sich an, um Aufgaben hinzuzufügen und auf alle Funktionen zuzugreifen.';

  @override
  String get signInToSeeYourTasks =>
      'Melden Sie sich an, um Ihre Aufgaben und Ihren Fortschritt zu sehen.';

  @override
  String get loginToCreateTask =>
      'Melden Sie sich an, um Aufgaben zu erstellen';

  @override
  String get whatYouGetAfterLogin =>
      'Nach der Anmeldung erhalten Sie: Ihre Aufgaben, Planer, Fortschrittsverfolgung und mehr.';

  @override
  String get askMeAnything => 'Fragen Sie mich alles...';

  @override
  String get relaxFor5Minutes =>
      'Entspannen Sie sich 5 Minuten lang, dann zurück an die Arbeit';

  @override
  String get selectDuration => 'Select duration';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return 'Sie haben $count ungeplante Aufgabe$plural';
  }

  @override
  String get aleviCanHelpPlan =>
      'Alevi kann Ihnen helfen, Ihren Tag zu planen — oder Sie können es manuell tun.';

  @override
  String get aiPlanMyDay => 'KI plant meinen Tag';

  @override
  String get planManually => 'Manuell planen';

  @override
  String plannedTasksSuccessfully(int count) {
    return '$count Aufgabe(n) erfolgreich geplant!';
  }

  @override
  String failedToPlanTasks(String error) {
    return 'Aufgaben konnten nicht geplant werden: $error';
  }

  @override
  String get dragTasksToTimeBlocks =>
      'Ziehen Sie Aufgaben in Zeitblöcke, um manuell zu planen';

  @override
  String get aiSmartPlanner => 'KI Intelligenter Planer';

  @override
  String get yourDay => 'Ihr Tag';

  @override
  String get optimize => 'Optimieren';

  @override
  String get aiCoachGreeting =>
      'Hallo! Ich bin Ihr KI-Produktivitätscoach. Wie kann ich Ihnen heute helfen, Ihre Ziele zu erreichen?';

  @override
  String get feelingOverwhelmed =>
      'Ich fühle mich von meinen Aufgaben überfordert';

  @override
  String get aiCoachResponse =>
      'Ich verstehe. Lassen Sie uns die Dinge gemeinsam aufschlüsseln. Was ist die wichtigste Aufgabe, die Sie heute erledigen müssen?';

  @override
  String get aiCoachGenericResponse =>
      'Das ist eine großartige Frage! Lassen Sie mich Ihnen dabei helfen...';

  @override
  String get stayFocused => 'Bleiben Sie fokussiert';

  @override
  String get takeABreak => 'Pause machen';

  @override
  String get priorityLow => 'Niedrig';

  @override
  String get priorityMedium => 'Mittel';

  @override
  String get priorityHigh => 'Hoch';

  @override
  String get statusTodo => 'Zu erledigen';

  @override
  String get statusPlanned => 'Geplant';

  @override
  String get statusInProgress => 'In Bearbeitung';

  @override
  String get statusCompleted => 'Abgeschlossen';

  @override
  String get statusPartial => 'Teilweise';

  @override
  String get todaysProgress => 'Heutiger Fortschritt';

  @override
  String tasksCompleted(int completed, int total) {
    return '$completed von $total Aufgaben abgeschlossen';
  }

  @override
  String get aiConversation => 'KI-Unterhaltung';

  @override
  String get whatShouldIDoNow => 'Was soll ich jetzt tun?';

  @override
  String get afterBreakMessage =>
      'Danach machen Sie eine 5-minütige Pause, dann gehen Sie \"E-Mails überprüfen\" an - es ist schnell und gibt Ihnen Schwung.';

  @override
  String get intentionHint =>
      'z.B. Einführung fertig schreiben, 3 Kapitel durchgehen, Design-Mockup fertigstellen...';

  @override
  String get exampleIntentionText =>
      'Einführung fertig schreiben\n3 Kapitel durchgehen\nDesign-Mockup fertigstellen';

  @override
  String get focus => 'Fokus';

  @override
  String get breakMode => 'Pause';

  @override
  String get aiCoach => 'KI-Coach';

  @override
  String get online => 'Online';

  @override
  String get forgotPasswordTitle => 'Passwort vergessen';

  @override
  String get noCompletedTasksYet => 'Noch keine abgeschlossenen Aufgaben';

  @override
  String get noDate => 'Kein Datum';

  @override
  String get yesterday => 'Gestern';

  @override
  String get weeklyReport => 'Wochenbericht';

  @override
  String get tasksDone => 'Abgeschlossen';

  @override
  String get progress => 'Fortschritt';

  @override
  String get whatsNext => 'Was kommt als Nächstes?';

  @override
  String get next25Min => 'Nächste 25 Min';

  @override
  String get afterBreak => 'Nach der Pause';

  @override
  String get high => 'Hoch';

  @override
  String get medium => 'Mittel';

  @override
  String get low => 'Niedrig';

  @override
  String get minimumEstimationRequired => 'Mindestschätzung beträgt 10 Minuten';

  @override
  String get estimateRequired => 'Schätzung erforderlich';

  @override
  String get estimateRequiredMessage =>
      'Sie müssen diese Aufgabe schätzen, bevor Sie sie starten';

  @override
  String get selectEstimate => 'Schätzung auswählen';

  @override
  String get customEstimate => 'Benutzerdefiniert';

  @override
  String get minutes => 'Minuten';

  @override
  String get hours => 'Stunden';

  @override
  String get setEstimate => 'Schätzung festlegen';

  @override
  String get dayRange => 'Tagesbereich';

  @override
  String get setYourDayRange => 'Tagesbereich festlegen';

  @override
  String get dayRangeDescription =>
      'Konfigurieren Sie, wann Ihr Arbeitstag beginnt und endet, und Ihre tägliche Schätzung';

  @override
  String get dayStartTime => 'Tagesstartzeit';

  @override
  String get dayEndTime => 'Tagesendzeit';

  @override
  String get dailyEstimate => 'Tägliche Schätzung';

  @override
  String get dailyEstimateDescription =>
      'Wie viele Minuten schätzen Sie täglich zu arbeiten?';

  @override
  String get editDayRange => 'Tagesbereich bearbeiten';

  @override
  String get saveDayRange => 'Tagesbereich speichern';

  @override
  String get dayRangeSaved => 'Tagesbereich erfolgreich gespeichert';

  @override
  String dayRangeSavedWithTasksMoved(int count) {
    return 'Tagesbereich gespeichert. $count Aufgabe(n) wurden auf den nächsten Tag verschoben, da sie außerhalb Ihrer neuen aktiven Stunden lagen.';
  }

  @override
  String get dayRangeNotSet => 'Nicht festgelegt';

  @override
  String get activeHoursCardTitle =>
      'Möchten Sie, dass Alevi Ihren Tag besser versteht?';

  @override
  String get activeHoursCardMessage =>
      'Stellen Sie Ihre aktiven Stunden ein (dauert 10 Sekunden).';

  @override
  String get setActiveHours => 'Aktive Stunden festlegen';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get pleaseSelectDateAndTime =>
      'Bitte wählen Sie sowohl Datum als auch Uhrzeit';

  @override
  String get reminderMustBeInFuture =>
      'Erinnerung muss für ein zukünftiges Datum und eine zukünftige Uhrzeit festgelegt werden';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get reminderEnabled => 'Erinnerung aktiviert';

  @override
  String get noReminder => 'Keine Erinnerung';

  @override
  String get selectDate => 'Datum auswählen';

  @override
  String get selectTime => 'Uhrzeit auswählen';

  @override
  String get selectADateRange => 'Datumsbereich auswählen';

  @override
  String selected(String start, String end) {
    return 'Ausgewählt: $start → $end';
  }

  @override
  String get planSelectedDays => 'Ausgewählte Tage planen';

  @override
  String get previewPlan => 'Plan anzeigen';

  @override
  String get applyPlan => 'Plan anwenden';

  @override
  String get clearSelection => 'Auswahl löschen';

  @override
  String overbookedBy(String time) {
    return 'Überbucht um $time';
  }

  @override
  String get moveLeftoversToNextDay =>
      'Überreste auf den nächsten Tag verschieben?';

  @override
  String days(int count) {
    return '$count Tage';
  }

  @override
  String get appTagline => 'Ihr KI-Produktivitätsbegleiter';

  @override
  String get signInToContinue =>
      'Melden Sie sich an, um Ihre Reise fortzusetzen';

  @override
  String get continueWithGoogle => 'Mit Google fortfahren';

  @override
  String get secureAuthentication => 'Sichere Authentifizierung';

  @override
  String get termsAndPrivacy =>
      'Durch Fortfahren stimmen Sie den Alevi-Nutzungsbedingungen und der Datenschutzrichtlinie zu.';

  @override
  String get unfinishedTasks => 'Unfinished Tasks';

  @override
  String get unfinishedTasksFromPreviousDays =>
      'You have tasks from previous days that weren\'t completed. Choose an action for each task.';

  @override
  String get done => 'Done';

  @override
  String get restart => 'Restart';

  @override
  String get addToTodaysPlan => 'Add to today\'s plan';

  @override
  String get markComplete => 'Mark complete';

  @override
  String failedToCreateNewPlan(String error) {
    return 'Fehler beim Erstellen eines neuen Plans: $error';
  }

  @override
  String failedToCreatePlan(String error) {
    return 'Fehler beim Erstellen des Plans: $error';
  }

  @override
  String get noTasksToPlan => 'Keine Aufgaben zum Planen';

  @override
  String get createTasksFirstMessage =>
      'Erstellen Sie zuerst einige Aufgaben, dann kann die KI Ihnen bei der Tagesplanung helfen';

  @override
  String get unscheduledTasks => 'Nicht geplante Aufgaben';

  @override
  String get tapToExpand => 'Zum Erweitern tippen';

  @override
  String get noEstimate => 'Keine Schätzung';

  @override
  String get schedule => 'Planen';

  @override
  String get addTask => '+ Aufgabe hinzufügen';

  @override
  String get failedToSaveDayRange => 'Fehler beim Speichern des Tagesbereichs';

  @override
  String get editManually => 'Manuell bearbeiten';

  @override
  String get tryAnother => 'Anderen versuchen';

  @override
  String get notPlanned => 'Nicht geplant';

  @override
  String get unplanned => 'Ungeplant';

  @override
  String get youCanNowFocus =>
      'Sie können sich jetzt auf das Wesentliche konzentrieren';

  @override
  String tasksAcrossDays(int count, int days, String plural) {
    return '$count Aufgaben über $days Tag$plural';
  }
}
