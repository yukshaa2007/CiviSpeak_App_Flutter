import 'package:flutter_test/flutter_test.dart';

import 'package:civi_speak/main.dart';

void main() {
  testWidgets('CiviSpeak basic discovery and connection flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CiviSpeakApp());

    expect(find.text('CiviSpeak'), findsOneWidget);
    await tester.tap(find.text('Explore CiviSpeak'));
    await tester.pumpAndSettle();

    expect(find.text('What would you like to practice?'), findsOneWidget);
    await tester.tap(find.text('Passport office vocabulary'));
    await tester.pumpAndSettle();

    expect(find.text('Opportunity details'), findsOneWidget);
    await tester.tap(find.text('Request to connect'));
    await tester.pumpAndSettle();

    expect(find.text('Connection request sent'), findsOneWidget);
    expect(find.text('My requests'), findsNWidgets(2));
  });
}
