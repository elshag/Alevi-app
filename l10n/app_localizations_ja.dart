// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'MindPilot';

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
  String get whatNeedsToBeDone => '何をする必要がありますか？';

  @override
  String get description => '説明';

  @override
  String get addDetails => '詳細を追加...';

  @override
  String get timeEstimate => '時間見積もり（分） *';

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
  String get yourTasks => 'あなたのタスク';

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
  String get welcomeToMindPilot => 'MindPilotへようこそ';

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
}
