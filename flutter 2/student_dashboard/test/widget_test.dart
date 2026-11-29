import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_dashboard/main.dart';

void main() {
  testWidgets('counter increments, never below 0, resets; menu navigates', (tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const StudentDashboardApp());

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('Grades'));
    await tester.pumpAndSettle();
    expect(find.text('UTS: 85'), findsOneWidget);
  });
}
