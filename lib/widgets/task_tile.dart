// lib/widgets/task_tile.dart

// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Imports the Task model.
import '../models/task.dart';

// Displays one task as a card. It is reused for every task in the list.
class TaskTile extends StatelessWidget {

  // The task shown by this card.
  final Task task;

  // Runs when the checkbox is ticked or unticked.
  final ValueChanged<bool?> onToggle;

  // Runs when the delete button is pressed.
  final VoidCallback onDelete;

  // Constructor receives the task and the two actions from TasksPage.
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  // Builds the task card.
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // Remembers whether this task is completed.
    final done = task.isCompleted;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),

      // Completed tasks get a soft tint so they stand out from pending ones.
      color: done ? scheme.primaryContainer.withValues(alpha: 0.35) : null,

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),

        // Checkbox used to mark the task as completed.
        leading: Checkbox(value: done, onChanged: onToggle),

        // Task title. Completed tasks are crossed out and faded.
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: done ? TextDecoration.lineThrough : null,
            color: done ? scheme.outline : null,
          ),
        ),

        // Delete button shown on every task.
        trailing: IconButton(
          icon: Icon(Icons.delete_outline, color: scheme.error),
          tooltip: 'Delete task',
          onPressed: onDelete,
        ),
      ),
    );
  }
}