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

  // Runs when the edit button is pressed.
  final VoidCallback onEdit;

  // Constructor receives the task and the actions from TasksPage.
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  });

  // Returns the color for a priority level.
  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red.shade700;
      case 'Low':
        return Colors.blue.shade700;
      default:
        return Colors.orange.shade700;
    }
  }

  // Formats the due date as a readable string.
  String _formatDueDate(DateTime dueDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final taskDate = DateTime(dueDate.year, dueDate.month, dueDate.day);

    if (taskDate == today) {
      return 'Today';
    } else if (taskDate == tomorrow) {
      return 'Tomorrow';
    } else {
      return '${dueDate.day}/${dueDate.month}/${dueDate.year}';
    }
  }

  // Checks if the due date is overdue.
  bool _isOverdue() {
    if (task.dueDate == null || task.isCompleted) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(task.dueDate!.year, task.dueDate!.month, task.dueDate!.day);
    return taskDate.isBefore(today);
  }

  // Builds the task card.
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // Remembers whether this task is completed.
    final done = task.isCompleted;
    final priorityColor = _getPriorityColor(task.priority);
    final isOverdue = _isOverdue();

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),

      // Completed tasks get a soft tint. Overdue tasks get a subtle red tint.
      color: done
          ? scheme.primaryContainer.withValues(alpha: 0.35)
          : isOverdue
              ? Colors.red.shade50
              : null,

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),

          // Checkbox used to mark the task as completed.
          leading: Checkbox(value: done, onChanged: onToggle),

          // Task title with priority badge and due date info.
          title: Row(
            children: [
              // Task title. Completed tasks are crossed out and faded.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              decoration: done ? TextDecoration.lineThrough : null,
                              color: done ? scheme.outline : null,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Priority badge as a colored pill.
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: priorityColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: priorityColor, width: 1),
                          ),
                          child: Text(
                            task.priority,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: priorityColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Due date shown below title if it exists.
                    if (task.dueDate != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: isOverdue ? Colors.red.shade700 : scheme.outline,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatDueDate(task.dueDate!),
                              style: TextStyle(
                                fontSize: 12,
                                color: isOverdue ? Colors.red.shade700 : scheme.outline,
                                fontWeight: isOverdue ? FontWeight.w600 : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          // Edit and delete buttons - stack them vertically for better spacing.
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 36,
                    height: 36,
                    child: IconButton(
                      icon: Icon(Icons.edit_outlined, color: scheme.primary),
                      tooltip: 'Edit',
                      onPressed: onEdit,
                      iconSize: 18,
                      padding: const EdgeInsets.all(0),
                    ),
                  ),
                  SizedBox(
                    width: 36,
                    height: 36,
                    child: IconButton(
                      icon: Icon(Icons.delete_outline, color: scheme.error),
                      tooltip: 'Delete',
                      onPressed: onDelete,
                      iconSize: 18,
                      padding: const EdgeInsets.all(0),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}