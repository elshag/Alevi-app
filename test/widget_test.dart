import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindpilot/main.dart';
import 'package:mindpilot/presentation/navigation/app_router.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    final appRouter = AppRouter();
    await tester.pumpWidget(MyApp(router: appRouter.router));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
