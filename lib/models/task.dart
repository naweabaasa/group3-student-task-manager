// This class represents a single task.
class Task {

  // Stores the name or description of the task.
  String title;

  // Shows whether the task has been completed or not.
  bool isCompleted;

  // Constructor used to create a new task.
  Task({
    required this.title, // A task must have a title.
    this.isCompleted = false, // A task is not completed by default.
  });
}