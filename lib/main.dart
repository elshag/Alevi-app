import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../l10n/app_localizations.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'firebase_options.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/navigation/app_router.dart';
import 'core/injection/injection.dart';
import 'core/services/analytics_service.dart';
import 'core/services/push_notification_service.dart';
import 'domain/stores/auth_store.dart';
import 'domain/stores/focus_store.dart';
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

  await getIt<FocusStore>().restoreFromPersistence();

  final authStore = getIt<AuthStore>();
  final analyticsService = getIt<AnalyticsService>();
  final pushNotificationService = getIt<PushNotificationService>();
  final taskStore = getIt<TaskStore>();

  try {
    await analyticsService.initialize();
  } catch (e) {
    debugPrint('Failed to initialize analytics: $e');
  }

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
  await analyticsService.syncUserId();

  final languageStore = getIt<LanguageStore>();
  await languageStore.initialize();

  final appRouter = getIt<AppRouter>();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  runApp(
    MyApp(
      routerConfig: appRouter.config(
        navigatorObservers: () => [analyticsService.routeObserver],
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final dynamic routerConfig;
  final LanguageStore languageStore = getIt<LanguageStore>();
  MyApp({super.key, required this.routerConfig});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => MaterialApp.router(
        title: 'Alevi',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        routerConfig: routerConfig,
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
