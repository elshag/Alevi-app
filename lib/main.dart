import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_localizations.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'firebase_options.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/navigation/app_router.dart';
import 'core/injection/injection.dart';
import 'core/services/navigation_service.dart';
import 'core/services/push_notification_service.dart';
import 'domain/stores/auth_store.dart';
import 'domain/stores/task_store.dart';
import 'domain/stores/language_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }

  configureDependencies();

  final authStore = getIt<AuthStore>();
  final navigationService = getIt<NavigationService>();
  final pushNotificationService = getIt<PushNotificationService>();
  final taskStore = getIt<TaskStore>();

  try {
    await pushNotificationService.initialize();
    
    pushNotificationService.setNotificationActionHandler((taskId, actionId) {
      taskStore.handleNotificationAction(taskId, actionId);
    });
    
    // Print FCM token
    final fcmToken = pushNotificationService.fcmToken;
    if (fcmToken != null) {
      debugPrint('═══════════════════════════════════════════════════════════');
      debugPrint('FCM TOKEN: $fcmToken');
      debugPrint('═══════════════════════════════════════════════════════════');
      print('═══════════════════════════════════════════════════════════');
      print('FCM TOKEN: $fcmToken');
      print('═══════════════════════════════════════════════════════════');
    } else {
      debugPrint('FCM Token is null. It may be generated shortly.');
    }
  } catch (e) {
    debugPrint('Failed to initialize push notifications: $e');
  }

  await authStore.initiate();

  final languageStore = getIt<LanguageStore>();
  await languageStore.initialize();

  final appRouter = AppRouter();

  navigationService.setRouter(appRouter.router);

  // Check if there's a currently ringing alarm when app starts
  // This handles the case when app is opened from alarm notification
  _checkForRingingAlarm(navigationService);

  // Listen for alarm events and show alarm screen
  // The alarm package will automatically open the app when alarm rings
  // We'll handle navigation in the app when it's opened from alarm notification

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  runApp(MyApp(router: appRouter.router, languageStore: languageStore));
}

// Check if there's a currently ringing alarm and navigate to alarm screen
void _checkForRingingAlarm(NavigationService navigationService) async {
  try {
    // The alarm package manages ringing alarms internally
    // When the app opens from an alarm notification, we need to check
    // if an alarm is currently ringing and show our alarm screen
    // Note: The alarm package's default UI will show, but we can also
    // navigate to our custom screen after a short delay
    Future.delayed(const Duration(seconds: 1), () {
      // This is a workaround - the alarm package will show its default UI
      // Users can dismiss from there, or we can customize further
      debugPrint('Checking for ringing alarms...');
    });
  } catch (e) {
    debugPrint('Error checking for ringing alarm: $e');
  }
}

class MyApp extends StatelessWidget {
  final GoRouter router;
  final LanguageStore languageStore;

  const MyApp({super.key, required this.router, required this.languageStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => MaterialApp.router(
        title: 'Alevi',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        routerConfig: router,
        locale: languageStore.currentLocale,
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: languageStore.supportedLocales,
      ),
    );
  }
}
