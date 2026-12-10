import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../widgets/task_tile.dart';

// TAB 1: TASKS
// Shows the add-task form, the task counters, and the list of tasks.
// The tasks live in HomePage; this page only displays them and calls
// the functions HomePage gives it when the user does something.
class TasksPage extends StatefulWidget {
  // The list of tasks to display.
  final List<Task> tasks;

  // HomePage function that adds a task with the given title.
  final void Function(String title) onAdd;

  // HomePage function that sets a task's completed value.
  final void Function(int index, bool? value) onToggle;

  // HomePage function that deletes the task at the given position.
  final void Function(int index) onDelete;

  const TasksPage({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  // Reads the text typed into the TextField.
  final TextEditingController taskController = TextEditingController();

  // Counts how many tasks in the list are ticked.
  int get completedCount {
    int count = 0;

    // Look at every task one by one.
    for (final task in widget.tasks) {
      // Add 1 to the count if this task is completed.
      if (task.isCompleted) {
        count++;
      }
    }

    return count;
  }

  // Sends the typed text to HomePage, then empties the text box.
  void submitTask() {
    widget.onAdd(taskController.text);
    taskController.clear();
  }

  // Frees the text controller when the page is closed.
  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Box where the user types a new task.
          TextField(
            controller: taskController,
            decoration: const InputDecoration(
              hintText: 'Enter a new task',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 10),

          // Button that adds the typed task.
          ElevatedButton(onPressed: submitTask, child: const Text('Add Task')),

          const SizedBox(height: 20),

          const Text(
            'My Academic Tasks',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // Counters: total tasks on the left, completed tasks on the right.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total tasks: ${widget.tasks.length}'),
              Text('Completed: $completedCount'),
            ],
          ),

          const SizedBox(height: 10),

          // The rest of the screen shows either the empty message or the list.
          Expanded(
            child: widget.tasks.isEmpty
                // No tasks: show an icon and a message in the middle.
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.inbox_outlined, size: 64),
                        SizedBox(height: 12),
                        Text('No tasks available. Add a new task!'),
                      ],
                    ),
                  )
                // Has tasks: build one TaskTile per task.
                : ListView.builder(
                    itemCount: widget.tasks.length,
                    itemBuilder: (context, index) {
                      return TaskTile(
                        task: widget.tasks[index],
                        // Pass this task's position and the new checkbox value.
                        onToggle: (value) => widget.onToggle(index, value),
                        // Pass this task's position so HomePage deletes the right one.
                        onDelete: () => widget.onDelete(index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}