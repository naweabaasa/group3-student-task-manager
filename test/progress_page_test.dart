import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_task_manager/models/profile_data.dart';
import 'package:student_task_manager/pages/profile_page.dart';

// Puts the page inside a MaterialApp and Scaffold, which it needs to work.
Widget _wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  // Before each test, put the profile back to its original details.
  setUp(() {
    ProfileData.reset();
  });

  // Checks that every key in the profile Map appears on the page.
  testWidgets('shows every field stored in the profile Map', (tester) async {
    await tester.pumpWidget(_wrap(const ProfilePage()));

    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Student ID'), findsOneWidget);
    expect(find.text('Course'), findsOneWidget);
    expect(find.text('Year of study'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);

    // Scroll down so the Edit profile button is built and visible.
    await tester.scrollUntilVisible(find.text('Edit profile'), 150);
    expect(find.text('Edit profile'), findsOneWidget);
  });

  // Checks that editing the name and pressing Save updates the page.
  testWidgets('editing the name updates the page', (tester) async {
    await tester.pumpWidget(_wrap(const ProfilePage()));

    // Scroll to the edit button, then open the edit form.
    await tester.scrollUntilVisible(find.text('Edit profile'), 150);
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();

    // Type a new name into the Name field.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Name'),
      'Jane Doe',
    );

    // Scroll the Save button into view, then press it.
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Scroll back up to the header, then check the new name and initials "JD".
    await tester.scrollUntilVisible(find.text('JD'), -150);
    expect(find.text('Jane Doe'), findsWidgets);
    expect(find.text('JD'), findsOneWidget);
  });
}