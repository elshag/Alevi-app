import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindpilot/main.dart';
import 'package:mindpilot/presentation/navigation/app_router.dart';
import 'package:mindpilot/core/injection/injection.dart';
import 'package:mindpilot/domain/stores/language_store.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    configureDependencies();
    final appRouter = AppRouter();
    final languageStore = getIt<LanguageStore>();
    await languageStore.initialize();
    await tester.pumpWidget(MyApp(router: appRouter.router, languageStore: languageStore));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
