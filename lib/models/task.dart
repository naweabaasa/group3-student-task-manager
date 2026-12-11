// This class represents a single task.
class Task {

  // Stores the name or description of the task.
  String title;

  // Shows whether the task has been completed or not.
  bool isCompleted;

  // Priority level of the task (High, Medium, Low).
  String priority;

  // Due date for the task (optional).
  DateTime? dueDate;

  // Constructor used to create a new task.
  Task({
    required this.title, // A task must have a title.
    this.isCompleted = false, // A task is not completed by default.
    this.priority = 'Medium', // Default priority is Medium.
    this.dueDate, // Due date is optional.
  });
}
