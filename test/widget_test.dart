// Imports Flutter's testing tools.
import 'package:flutter_test/flutter_test.dart';

// Imports the main application file.
import 'package:student_task_manager/main.dart';

// Main function where the test begins.
void main() {

  // Tests whether a user can switch between the three app tabs.
  testWidgets('can switch between the three tabs', (tester) async {

    // Starts the StudyNest application for testing.
    await tester.pumpWidget(const StudyNestApp());

    // Checks whether the StudyNest app bar title and Tasks tab are displayed.
    expect(find.text('StudyNest'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);

    // Simulates the user tapping the Progress tab.
    await tester.tap(find.text('Progress'));

    // Waits for the screen to finish updating.
    await tester.pumpAndSettle();

    // Checks whether the Progress page is displayed.
    expect(find.text('Overall progress'), findsOneWidget);

    // Simulates the user tapping the Profile tab.
    await tester.tap(find.text('Profile'));

    // Waits for the screen to finish updating.
    await tester.pumpAndSettle();

    // Checks whether the Profile page is displayed.
    expect(find.text('Student ID'), findsOneWidget);
  });
}