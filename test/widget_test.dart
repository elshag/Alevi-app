// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mindpilot/main.dart';
import 'package:mindpilot/domain/stores/task_store.dart';
import 'package:mindpilot/domain/stores/auth_store.dart';
import 'package:mindpilot/domain/stores/coach_store.dart';
import 'package:mindpilot/domain/stores/focus_store.dart';
import 'package:mindpilot/domain/stores/planner_store.dart';
import 'package:mindpilot/presentation/navigation/app_router.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Create router
    final appRouter = AppRouter();

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(router: appRouter.router));

    // Verify that the app loads
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
