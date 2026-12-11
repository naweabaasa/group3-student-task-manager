import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_nest/main.dart';
import 'package:student_nest/models/task.dart';
import 'package:student_nest/models/profile_data.dart';
import 'package:student_nest/pages/tasks_page.dart';

void main() {

  // Reset the deleted tasks data before each test.
  setUp(() {
    DeletedTasksData.reset();
  });

  // The empty message appears when the list is empty.
  testWidgets('shows the empty message when there are no tasks', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TasksPage(
            tasks: <Task>[],
            onAdd: (_, _, _) {},
            onToggle: (_, _) {},
            onDelete: (_) {},
            onDeleteAll: () {},
            onClearCompleted: () {},
            onUpdate: (_, _) {},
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
            onAdd: (_, _, _) {},
            onToggle: (_, _) {},
            onDelete: (_) {},
            onDeleteAll: () {},
            onClearCompleted: () {},
            onUpdate: (_, _) {},
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.delete_outline), findsNWidgets(2));
  });

  // Ticking a task updates the completed counter.
  testWidgets('toggling a task updates the completed counter', (tester) async {
    await tester.pumpWidget(const StudyNestApp());

    expect(find.text('3'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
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

  // The Delete all button removes every task after confirmation.
  testWidgets('delete all removes every task after confirming', (tester) async {
    await tester.pumpWidget(const StudyNestApp());

    // Tap the "Delete all" button on the Tasks page.
    await tester.tap(find.text('Delete all'));
    await tester.pumpAndSettle();

    // Confirm in the dialog (the dialog has its own "Delete all" button).
    await tester.tap(find.widgetWithText(FilledButton, 'Delete all'));
    await tester.pumpAndSettle();

    // Every task is gone, so the empty message appears.
    expect(find.text('No tasks available. Add a new task!'), findsOneWidget);
  });

  // Deleted tasks are added to the recycle bin.
  testWidgets('deleted tasks appear in the recycle bin', (tester) async {
    await tester.pumpWidget(const StudyNestApp());

    // Delete the first task.
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    // Click the "Recycle Bin" filter chip.
    await tester.tap(find.text('Recycle Bin'));
    await tester.pumpAndSettle();

    // The deleted task should appear in the recycle bin.
    expect(find.text('Finish Flutter assignment'), findsOneWidget);
  });

  // Tasks can be restored from the recycle bin.
  testWidgets('tasks can be restored from the recycle bin', (tester) async {
    await tester.pumpWidget(const StudyNestApp());

    // Delete the first task.
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    // Click the "Recycle Bin" filter chip.
    await tester.tap(find.text('Recycle Bin'));
    await tester.pumpAndSettle();

    // Restore the task by tapping the restore icon.
    await tester.tap(find.byIcon(Icons.restore));
    await tester.pumpAndSettle();

    // Click "All" to go back to normal view.
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();

    // The restored task should appear in the tasks list.
    expect(find.text('Finish Flutter assignment'), findsOneWidget);
  });
}