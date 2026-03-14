// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Alevi';

  @override
  String get home => 'ホーム';

  @override
  String get planner => 'プランナー';

  @override
  String get coach => 'コーチ';

  @override
  String get profile => 'プロフィール';

  @override
  String get login => 'ログイン';

  @override
  String get welcomeBack => 'おかえりなさい';

  @override
  String get welcome => 'ようこそ！';

  @override
  String get createAccount => 'アカウント作成';

  @override
  String get signUp => '登録';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get email => 'メールアドレス';

  @override
  String get password => 'パスワード';

  @override
  String get confirmPassword => 'パスワード確認';

  @override
  String get fullName => '氏名';

  @override
  String get dontHaveAccount => 'アカウントをお持ちでない場合 ';

  @override
  String get alreadyHaveAccount => 'すでにアカウントをお持ちの場合 ';

  @override
  String get rememberPassword => 'パスワードを覚えていますか？ ';

  @override
  String get backToLogin => 'ログインに戻る';

  @override
  String get sendResetLink => 'リセットリンクを送信';

  @override
  String get emailSent => 'メール送信済み';

  @override
  String emailSentMessage(String email) {
    return 'パスワードリセットリンクを $email に送信しました';
  }

  @override
  String get enterEmailReset => 'メールアドレスを入力すると、パスワードリセットリンクをお送りします。';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get loginToAccessProfile => 'ログインしてプロフィールにアクセスし、アカウントを管理してください';

  @override
  String get createAccountAction => 'アカウント作成';

  @override
  String get newTask => '新しいタスク';

  @override
  String get taskTitle => 'タスクタイトル';

  @override
  String get taskTitleRequired => 'タスクタイトル *';

  @override
  String get whatNeedsToBeDone => '何をする必要がありますか？';

  @override
  String get description => '説明';

  @override
  String get addDetails => '詳細を追加...';

  @override
  String get timeEstimate => '時間見積もり（分）';

  @override
  String get timeEstimateExample => '例：30、60、120';

  @override
  String get priority => '優先度';

  @override
  String get quickOptions => 'クイックオプション';

  @override
  String get setDueDate => '期限を設定';

  @override
  String get today => '今日';

  @override
  String get setReminder => 'リマインダーを設定';

  @override
  String get none => 'なし';

  @override
  String get createTask => 'タスクを作成';

  @override
  String get focusMode => 'フォーカスモード';

  @override
  String get smartPlan => 'スマートプラン';

  @override
  String get quickActions => 'クイックアクション';

  @override
  String get yourTasks => '進行中';

  @override
  String get completed => '完了';

  @override
  String get totalTasks => '合計タスク';

  @override
  String get tasksStory => 'タスクストーリー';

  @override
  String get viewCompletedTasks => '完了したタスクを表示';

  @override
  String get settings => '設定';

  @override
  String get managePreferences => '設定を管理';

  @override
  String get settingsComingSoon => '設定は間もなく利用可能になります！';

  @override
  String get languages => '言語';

  @override
  String get notifications => '通知';

  @override
  String get manageNotifications => '通知設定を管理';

  @override
  String get logout => 'ログアウト';

  @override
  String get signOut => 'アカウントからサインアウト';

  @override
  String get logoutConfirm => 'ログアウトしてもよろしいですか？';

  @override
  String get cancel => 'キャンセル';

  @override
  String get pleaseLoginToAccessCoach => 'コーチにアクセスするにはログインしてください';

  @override
  String get loginToChatWithCoach => 'AIコーチとチャットするにはログインしてください';

  @override
  String get loginToSendMessages => 'メッセージを送信するにはログインしてください';

  @override
  String get pleaseLoginToAccessPlanner => 'プランナーにアクセスするにはログインしてください';

  @override
  String get loginToViewSchedule => 'スケジュールを表示して最適化するにはログインしてください';

  @override
  String get loginRequired => 'ログインが必要です';

  @override
  String get focusIntention => 'フォーカス意図';

  @override
  String get setIntention => '意図を設定';

  @override
  String get whatDoYouWantToAchieve => 'この25分間で何を達成したいですか？';

  @override
  String get examples => '例';

  @override
  String get exampleIntention1 => '序論の執筆を終える';

  @override
  String get exampleIntention2 => '3章をレビューする';

  @override
  String get exampleIntention3 => 'デザインモックアップを完成させる';

  @override
  String get startFocus => 'フォーカスを開始';

  @override
  String get focusReflection => 'フォーカス振り返り';

  @override
  String get reflection => '振り返り';

  @override
  String get takeMomentToReflect => 'フォーカスセッションについて振り返る時間を取りましょう';

  @override
  String get yourIntention => 'あなたの意図';

  @override
  String get howDidItGo => 'どうでしたか？';

  @override
  String get reflectionQuestion =>
      '意図を達成できましたか、それとも何か妨げになりましたか？考えや振り返りを共有してください。';

  @override
  String get shareYourThoughts => '考えを共有...';

  @override
  String get skip => 'スキップ';

  @override
  String get complete => '完了';

  @override
  String get timeAboutToExpire => '⏰ 時間がまもなく終了します！残り10秒...';

  @override
  String get focusFor25Minutes => '25分間集中し、その後5分間休憩してください';

  @override
  String focusFor(int minutes) {
    return '$minutes分間集中';
  }

  @override
  String get welcomeToAlevi => 'Aleviへようこそ';

  @override
  String get welcomeDescription => '集中力を持続し、整理整頓し、目標を達成するための個人用生産性コンパニオン。';

  @override
  String get focusAchieve => '集中と達成';

  @override
  String get focusAchieveDescription =>
      'フォーカスタイマーを使用して、気を散らすものを排除し、最も重要なタスクを深い集中力で完了します。';

  @override
  String get planYourSuccess => '成功を計画する';

  @override
  String get planYourSuccessDescription =>
      'タスクを整理し、1日をスケジュールし、AIによる洞察を得て生産性を最大化します。';

  @override
  String get getStarted => '始める';

  @override
  String get next => '次へ';

  @override
  String get completeSomeTasks => 'いくつかのタスクを完了してここに表示';

  @override
  String get stopGuessing => '次に何をすべきか\n推測をやめる';

  @override
  String get letAiPlanYourDay => 'AIに数秒で1日を計画させましょう';

  @override
  String get whatYoullGet => '得られるもの';

  @override
  String get aiPlanning => 'AI計画';

  @override
  String get aiPlanningDescription => '数秒で1日が計画されます';

  @override
  String get clearPriorities => '明確な優先順位';

  @override
  String get clearPrioritiesDescription => '次に何をすべきか正確に知る';

  @override
  String get lessStress => 'ストレスが少ない';

  @override
  String get lessStressDescription => 'より多くの進歩、より少ない燃え尽き';

  @override
  String get trackProgress => '進捗を追跡';

  @override
  String get trackProgressDescription => '週ごとにフォーカスの改善を確認';

  @override
  String get endWithClarity => '明確さで終わる';

  @override
  String get endWithClarityDescription => '1日の終わりに罪悪感はもうありません';

  @override
  String get seeItInAction => '実際の動作を見る';

  @override
  String get chooseYourPlan => 'プランを選択';

  @override
  String get monthly => '月額';

  @override
  String get annual => '年間';

  @override
  String get save50 => '50%節約';

  @override
  String get sevenDayFreeTrial => '7日間無料トライアル';

  @override
  String get cancelAnytime => 'いつでもキャンセル可能 • コミットメントなし';

  @override
  String get user => 'ユーザー';

  @override
  String get focusTime => 'フォーカス時間';

  @override
  String get focusImprovement => 'フォーカス改善';

  @override
  String get completeProjectProposal => 'プロジェクト提案を完了';

  @override
  String get basedOnSchedule =>
      'スケジュールに基づいて、次の25分間は「プロジェクト提案を完了」に集中してください。これは最優先のタスクです。';

  @override
  String get noPlannedTasksYet => 'まだ計画されたタスクがありません。プランナーに移動して、1日を整理しましょう！';

  @override
  String get morning => '朝';

  @override
  String get afternoon => '午後';

  @override
  String get evening => '夜';

  @override
  String get dropTaskHere => 'タスクをここにドロップ';

  @override
  String get dragTasksHere => 'タスクをここにドラッグ';

  @override
  String get unplannedTasks => '未計画のタスク';

  @override
  String get min => '分';

  @override
  String get aiInsight => 'AIインサイト';

  @override
  String get aiInsightMessage =>
      '最も生産性の高い時間は午後1時から3時です。この時間にディープワークセッションをスケジュールしました。';

  @override
  String get timeEstimateOptional => 'オプション - 例: 30、60、120';

  @override
  String get pleaseLoginToAddTasks => 'タスクを追加し、すべての機能にアクセスするには、ログインしてください。';

  @override
  String get signInToSeeYourTasks => 'サインインしてタスクと進捗を確認しましょう。';

  @override
  String get loginToCreateTask => 'タスクを作成するにはサインイン';

  @override
  String get whatYouGetAfterLogin => 'サインイン後：タスク、プランナー、進捗トラッキングなどが利用できます。';

  @override
  String get askMeAnything => '何でも聞いてください...';

  @override
  String get relaxFor5Minutes => '5分間リラックスしてから、仕事に戻りましょう';

  @override
  String get selectDuration => 'Select duration';

  @override
  String youHaveUnplannedTasks(int count, String plural) {
    return '未計画のタスクが$countつ$pluralあります';
  }

  @override
  String get aleviCanHelpPlan => 'Aleviが1日の計画を手伝うことができます — または手動で行うこともできます。';

  @override
  String get aiPlanMyDay => 'AIが1日を計画';

  @override
  String get planManually => '手動で計画';

  @override
  String plannedTasksSuccessfully(int count) {
    return '$countつのタスクを正常に計画しました！';
  }

  @override
  String failedToPlanTasks(String error) {
    return 'タスクの計画に失敗しました: $error';
  }

  @override
  String get dragTasksToTimeBlocks => 'タスクを時間ブロックにドラッグして手動で計画';

  @override
  String get aiSmartPlanner => 'AIスマートプランナー';

  @override
  String get yourDay => 'あなたの1日';

  @override
  String get optimize => '最適化';

  @override
  String get aiCoachGreeting =>
      'こんにちは！私はあなたのAI生産性コーチです。今日、目標達成のためにどのようにお手伝いできますか？';

  @override
  String get feelingOverwhelmed => 'タスクに圧倒されています';

  @override
  String get aiCoachResponse => '理解しました。一緒に整理しましょう。今日完了する必要がある最も重要なタスクは何ですか？';

  @override
  String get aiCoachGenericResponse => '素晴らしい質問です！その点でお手伝いさせてください...';

  @override
  String get stayFocused => '集中を保つ';

  @override
  String get takeABreak => '休憩を取る';

  @override
  String get priorityLow => '低';

  @override
  String get priorityMedium => '中';

  @override
  String get priorityHigh => '高';

  @override
  String get statusTodo => '未完了';

  @override
  String get statusPlanned => '計画済み';

  @override
  String get statusInProgress => '進行中';

  @override
  String get statusCompleted => '完了';

  @override
  String get statusPartial => '部分的';

  @override
  String get todaysProgress => '今日の進捗';

  @override
  String tasksCompleted(int completed, int total) {
    return '$completed/$total タスク完了';
  }

  @override
  String get aiConversation => 'AI会話';

  @override
  String get whatShouldIDoNow => '今何をすべきですか？';

  @override
  String get afterBreakMessage =>
      'その後、5分間休憩してから、「メールを確認」に取り組んでください - それは迅速で、勢いを与えます。';

  @override
  String get intentionHint => '例：序論の執筆を終える、3章をレビューする、デザインモックアップを完成させる...';

  @override
  String get exampleIntentionText => '序論の執筆を終える\n3章をレビューする\nデザインモックアップを完成させる';

  @override
  String get focus => 'フォーカス';

  @override
  String get breakMode => '休憩';

  @override
  String get aiCoach => 'AIコーチ';

  @override
  String get online => 'オンライン';

  @override
  String get forgotPasswordTitle => 'パスワードをお忘れですか';

  @override
  String get noCompletedTasksYet => 'まだ完了したタスクがありません';

  @override
  String get noDate => '日付なし';

  @override
  String get yesterday => '昨日';

  @override
  String get weeklyReport => '週次レポート';

  @override
  String get tasksDone => '完了';

  @override
  String get progress => '進捗';

  @override
  String get whatsNext => '次は何ですか？';

  @override
  String get next25Min => '次の25分';

  @override
  String get afterBreak => '休憩後';

  @override
  String get high => '高';

  @override
  String get medium => '中';

  @override
  String get low => '低';

  @override
  String get minimumEstimationRequired => '最小見積もりは10分です';

  @override
  String get estimateRequired => '見積もりが必要です';

  @override
  String get estimateRequiredMessage => 'このタスクを開始する前に見積もりが必要です';

  @override
  String get selectEstimate => '見積もりを選択';

  @override
  String get customEstimate => 'カスタム';

  @override
  String get minutes => '分';

  @override
  String get hours => '時間';

  @override
  String get setEstimate => '見積もりを設定';

  @override
  String get dayRange => '日の範囲';

  @override
  String get setYourDayRange => '日の範囲を設定';

  @override
  String get dayRangeDescription => '勤務日の開始と終了時刻、および1日の見積もりを設定';

  @override
  String get dayStartTime => '日の開始時刻';

  @override
  String get dayEndTime => '日の終了時刻';

  @override
  String get dailyEstimate => '1日の見積もり';

  @override
  String get dailyEstimateDescription => '1日に何分働くことを見積もりますか？';

  @override
  String get editDayRange => '日の範囲を編集';

  @override
  String get saveDayRange => '日の範囲を保存';

  @override
  String get dayRangeSaved => '日の範囲が正常に保存されました';

  @override
  String dayRangeSavedWithTasksMoved(int count) {
    return '日の範囲を保存しました。$count件のタスクが新しいアクティブ時間外のため翌日に移動されました。';
  }

  @override
  String get dayRangeNotSet => '設定されていません';

  @override
  String get activeHoursCardTitle => 'Aleviにあなたの1日をより良く理解してもらいたいですか？';

  @override
  String get activeHoursCardMessage => 'アクティブな時間を設定してください（10秒かかります）。';

  @override
  String get setActiveHours => 'アクティブな時間を設定';

  @override
  String get notNow => '今はしない';

  @override
  String get pleaseSelectDateAndTime => '日付と時刻の両方を選択してください';

  @override
  String get reminderMustBeInFuture => 'リマインダーは将来の日付と時刻に設定する必要があります';

  @override
  String get tomorrow => '明日';

  @override
  String get reminderEnabled => 'リマインダー有効';

  @override
  String get noReminder => 'リマインダーなし';

  @override
  String get selectDate => '日付を選択';

  @override
  String get selectTime => '時刻を選択';

  @override
  String get selectADateRange => '日付範囲を選択';

  @override
  String selected(String start, String end) {
    return '選択済み: $start → $end';
  }

  @override
  String get planSelectedDays => '選択した日を計画';

  @override
  String get previewPlan => 'プランをプレビュー';

  @override
  String get applyPlan => 'プランを適用';

  @override
  String get clearSelection => '選択をクリア';

  @override
  String overbookedBy(String time) {
    return '$time超過予約';
  }

  @override
  String get moveLeftoversToNextDay => '残りを翌日に移動しますか？';

  @override
  String days(int count) {
    return '$count日';
  }

  @override
  String get appTagline => 'あなたのAI生産性コンパニオン';

  @override
  String get signInToContinue => 'サインインして旅を続けましょう';

  @override
  String get continueWithGoogle => 'Googleで続行';

  @override
  String get secureAuthentication => '安全な認証';

  @override
  String get termsAndPrivacy => '続行すると、Aleviの利用規約およびプライバシーポリシーに同意したことになります。';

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
    return '新しいプランの作成に失敗しました: $error';
  }

  @override
  String failedToCreatePlan(String error) {
    return 'プランの作成に失敗しました: $error';
  }

  @override
  String get noTasksToPlan => '計画するタスクがありません';

  @override
  String get createTasksFirstMessage =>
      'まずタスクを作成してください。その後、AIがあなたの一日を計画するのを手伝います';

  @override
  String get unscheduledTasks => '未スケジュールのタスク';

  @override
  String get tapToExpand => 'タップして展開';

  @override
  String get noEstimate => '見積もりなし';

  @override
  String get schedule => 'スケジュール';

  @override
  String get addTask => '+ タスクを追加';

  @override
  String get failedToSaveDayRange => '日の範囲の保存に失敗しました';

  @override
  String get editManually => '手動で編集';

  @override
  String get tryAnother => '別のものを試す';

  @override
  String get notPlanned => '未計画';

  @override
  String get unplanned => '未計画';

  @override
  String get youCanNowFocus => '今、重要なことに集中できます';

  @override
  String tasksAcrossDays(int count, int days, String plural) {
    return '$count タスク、$days 日$plural';
  }
}
