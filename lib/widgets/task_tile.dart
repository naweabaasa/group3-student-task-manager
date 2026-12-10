import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

// A reusable widget that shows ONE task as a card.
class TaskTile extends StatelessWidget {
  // The task this card displays.
  final Task task;

  // Called when the checkbox is ticked or unticked.
  // It receives the new checkbox value (true = ticked).
  final void Function(bool? value) onToggle;

  // Called when the delete (bin) icon is pressed.
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        // Checkbox on the left. Ticking it sends the new value to HomePage.
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: onToggle,
        ),

        // Task title. A completed task gets a line through it.
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),

        // Bin icon on the right. Pressing it deletes this task.
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Delete task',
          onPressed: onDelete,
        ),
      ),
    );
  }
}