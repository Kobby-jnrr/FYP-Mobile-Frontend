import 'package:flutter_test/flutter_test.dart';
import 'package:student_safety/app/app.dart';
import 'package:student_safety/app/app_router.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    AppRouter.router.go('/');
    await tester.pumpWidget(const StudentSafetyApp());
    expect(find.text('Student Safety'), findsOneWidget);
  });

  testWidgets('Notifications sheet opens from the top bar', (
    WidgetTester tester,
  ) async {
    AppRouter.router.go('/');
    await tester.pumpWidget(const StudentSafetyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Report in review'), findsOneWidget);
  });

  testWidgets('Safety Tips quick action opens dedicated page', (
    WidgetTester tester,
  ) async {
    AppRouter.router.go('/');
    await tester.pumpWidget(const StudentSafetyApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Safety Tips'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Safety Tips'));
    await tester.pumpAndSettle();

    expect(find.text('Stay Safe Online'), findsOneWidget);
    expect(find.text('Protect your accounts'), findsOneWidget);
  });

  testWidgets('Get Support opens emergency help and quick report', (
    WidgetTester tester,
  ) async {
    AppRouter.router.go('/');
    await tester.pumpWidget(const StudentSafetyApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Get Support'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Support'));
    await tester.pumpAndSettle();

    expect(find.text('Emergency Help'), findsOneWidget);

    await tester.tap(find.text('Report Incident'));
    await tester.pumpAndSettle();

    expect(find.text('Describe the Incident'), findsOneWidget);
    expect(find.text('Emergency Help'), findsNothing);
  });
}
