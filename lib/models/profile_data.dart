// Gives us ValueNotifier, which tells the Profile page when data changes.
import 'package:flutter/foundation.dart';

// Holds the account owner's details so they are not lost when the user switches tabs.
class ProfileData {
  // The profile details stored in a Map.
  static const Map<String, String> defaultProfile = {
    'Name': 'Raidah Ahmed',
    'Student ID': '2025-DSC-0020-SS',
    'Course': 'Diploma in Computer Science',
    'Year of study': 'YEAR 2',
    'Email': 'raidahahmed@student.WITU.ug',
  };

  // The profile the app is currently using. It starts as a copy of defaultProfile. Any widget listening to it redraws when it changes.
  static final ValueNotifier<Map<String, String>> profile =
      ValueNotifier<Map<String, String>>(Map.of(defaultProfile));

  // Saves the edited details because ValueNotifier only notifies listeners when the object is replaced.
  static void update(Map<String, String> newDetails) {
    profile.value = Map.of(newDetails);
  }

  // Puts the original details back. The tests call this before each test.
  static void reset() {
    profile.value = Map.of(defaultProfile);
  }
}

// Holds deleted tasks so they can be recovered from the recycle bin.
class DeletedTasksData {
  // List of deleted tasks, stored in a ValueNotifier so the UI updates when tasks are restored.
  static final ValueNotifier<List<dynamic>> deletedTasks =
      ValueNotifier<List<dynamic>>([]);

  // Adds a task to the recycle bin.
  static void addDeletedTask(dynamic task) {
    final current = List.of(deletedTasks.value);
    current.add(task);
    deletedTasks.value = current;
  }

  // Removes a task from the recycle bin (permanently deleted).
  static void permanentlyDelete(int index) {
    final current = List.of(deletedTasks.value);
    current.removeAt(index);
    deletedTasks.value = current;
  }

  // Clears all deleted tasks.
  static void clear() {
    deletedTasks.value = [];
  }

  // Resets the recycle bin. The tests call this before each test.
  static void reset() {
    deletedTasks.value = [];
  }
}