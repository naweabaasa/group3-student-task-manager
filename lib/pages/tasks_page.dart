// lib/pages/tasks_page.dart

// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Imports the Task model.
import '../models/task.dart';

// Imports the card used to show each task.
import '../widgets/task_tile.dart';

// Creates the Tasks page.
// It is a StatefulWidget because it owns the text controller for the input.
class TasksPage extends StatefulWidget {

  // The list of tasks, owned by HomePage.
  final List<Task> tasks;

  // Adds a new task with the given title.
  final void Function(String title) onAdd;

  // Ticks or unticks the task at the given position.
  final void Function(int index, bool? value) onToggle;

  // Deletes the task at the given position.
  final void Function(int index) onDelete;

  // Constructor receives the task data and actions from HomePage.
  const TasksPage({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
  });

  // Creates the state object for TasksPage.
  @override
  State<TasksPage> createState() => _TasksPageState();
}

// Contains the data and logic for the Tasks page.
class _TasksPageState extends State<TasksPage> {

  // Reads and clears the text typed in the "New task" field.
  final TextEditingController _controller = TextEditingController();

  // Frees the controller when the page is closed.
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Sends the typed text to HomePage, then clears the field.
  void _submit() {
    widget.onAdd(_controller.text);
    _controller.clear();
  }

  // Counts the completed tasks in the list.
  int get _completedCount {
    int count = 0;

    // Goes through each task in the list.
    for (final task in widget.tasks) {

      // Checks whether the current task is completed.
      if (task.isCompleted) {
        count++;
      }
    }

    return count;
  }

  // Creates a card showing one counter (total or completed).
  // Uses the same tinted-circle style as the Progress page.
  Widget _counterCard(
    BuildContext context,
    IconData icon,
    String label,
    int value,
    Color accent,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            children: [

              // Icon inside a softly tinted circle.
              CircleAvatar(
                radius: 22,
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Icon(icon, size: 24, color: accent),
              ),

              const SizedBox(width: 12),

              // The number and its label.
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$value',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(label),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Creates the message shown when there are no tasks.
  Widget _emptyMessage(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Large icon inside a soft circle.
            Container(
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.inbox_outlined,
                size: 52,
                color: scheme.onPrimaryContainer,
              ),
            ),

            const SizedBox(height: 18),

            // The required empty-state message.
            Text(
              'No tasks available. Add a new task!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  // Builds the Tasks page interface.
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // Centres the content and stops it stretching on wide screens.
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              // Two counters side by side: total and completed.
              Row(
                children: [

                  // Total number of tasks.
                  _counterCard(
                    context,
                    Icons.list_alt,
                    'Total',
                    widget.tasks.length,
                    scheme.primary,
                  ),

                  // Number of completed tasks.
                  _counterCard(
                    context,
                    Icons.check_circle_outline,
                    'Completed',
                    _completedCount,
                    Colors.green.shade700,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Row with the text field and the Add button.
              Row(
                children: [

                  // Text field for typing a new task.
                  Expanded(
                    child: TextField(
                      controller: _controller,

                      // Pressing Enter on the keyboard also adds the task.
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),

                      decoration: const InputDecoration(
                        labelText: 'New task',
                        prefixIcon: Icon(Icons.edit_outlined),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Button that adds the typed task.
                  FilledButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Shows the empty message when there are no tasks,
              // otherwise shows the scrolling list of tasks.
              Expanded(
                child: widget.tasks.isEmpty
                    ? _emptyMessage(context)
                    : ListView.builder(
                        itemCount: widget.tasks.length,
                        itemBuilder: (context, index) {
                          return TaskTile(
                            task: widget.tasks[index],
                            onToggle: (value) => widget.onToggle(index, value),
                            onDelete: () => widget.onDelete(index),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}