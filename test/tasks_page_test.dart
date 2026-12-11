// test/tasks_page_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_task_manager/main.dart';
import 'package:student_task_manager/models/task.dart';
import 'package:student_task_manager/pages/tasks_page.dart';

void main() {

  // The empty message appears when the list is empty.
  testWidgets('shows the empty message when there are no tasks', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TasksPage(
            tasks: <Task>[],
            onAdd: (_) {},
            onToggle: (_, __) {},
            onDelete: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('No tasks available. Add a new task!'), findsOneWidget);
  });

  // Every task gets its own delete button.
  testWidgets('shows a delete button for every task', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TasksPage(
            tasks: [Task(title: 'One'), Task(title: 'Two')],
            onAdd: (_) {},
            onToggle: (_, __) {},
            onDelete: (_) {},
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.delete_outline), findsNWidgets(2));
  });

  // Adding a task through the whole app puts it in the list.
  testWidgets('adds a new task', (tester) async {
    await tester.pumpWidget(const StudyNestApp());

    await tester.enterText(find.byType(TextField), 'Read chapter 3');
    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Read chapter 3'), findsOneWidget);
  });

  // Deleting all three sample tasks brings back the empty message.
  testWidgets('deleting every task shows the empty message', (tester) async {
    await tester.pumpWidget(const StudyNestApp());

    for (int i = 0; i < 3; i++) {
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
    }

    expect(find.text('No tasks available. Add a new task!'), findsOneWidget);
  });
}