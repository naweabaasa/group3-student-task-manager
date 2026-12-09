// Imports Flutter's widget testing tools.
import 'package:flutter_test/flutter_test.dart';

// Imports Flutter Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Imports the ProgressPage being tested.
import 'package:student_task_manager/pages/progress_page.dart';

// Wraps a widget inside MaterialApp and Scaffold for testing.
Widget _wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

// Main function where all the tests are written.
void main() {

  // Tests whether total, completed and pending task counts are displayed.
  testWidgets('shows total, completed and pending counts', (tester) async {

    // Loads the ProgressPage with sample task numbers.
    await tester.pumpWidget(
      _wrap(const ProgressPage(total: 4, completed: 1, pending: 3)),
    );

    // Checks whether the total number 4 is displayed.
    expect(find.text('4'), findsOneWidget);

    // Checks whether the completed number 1 is displayed.
    expect(find.text('1'), findsOneWidget);

    // Checks whether the pending number 3 is displayed.
    expect(find.text('3'), findsOneWidget);
  });

  // Tests whether the progress bar calculates progress correctly.
  testWidgets('progress bar shows completed divided by total', (tester) async {

    // Loads the ProgressPage with 1 completed task out of 4.
    await tester.pumpWidget(
      _wrap(const ProgressPage(total: 4, completed: 1, pending: 3)),
    );

    // Finds the progress bar displayed on the page.
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );

    // Checks whether the progress value is 0.25 (25%).
    expect(bar.value, 0.25);

    // Checks whether the percentage 25% is displayed.
    expect(find.text('25%'), findsOneWidget);
  });

  // Tests whether the page works when there are no tasks.
  testWidgets('does not crash with zero tasks', (tester) async {

    // Loads the ProgressPage with all task counts set to zero.
    await tester.pumpWidget(
      _wrap(const ProgressPage(total: 0, completed: 0, pending: 0)),
    );

    // Finds the progress bar.
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );

    // Checks whether progress is zero.
    expect(bar.value, 0);

    // Checks whether the correct message is displayed.
    expect(find.text('No tasks yet. Add one to get started!'), findsOneWidget);
  });

  // Tests whether a celebration message appears when all tasks are completed.
  testWidgets('shows the celebration message when all tasks are done',
      (tester) async {

    // Loads the ProgressPage with all three tasks completed.
    await tester.pumpWidget(
      _wrap(const ProgressPage(total: 3, completed: 3, pending: 0)),
    );

    // Checks whether the celebration message is displayed.
    expect(find.text('Amazing! You completed every task.'), findsOneWidget);

    // Checks whether the progress percentage is 100%.
    expect(find.text('100%'), findsOneWidget);
  });
}