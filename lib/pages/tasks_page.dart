// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Imports the Task model.
import '../models/task.dart';

// Imports the profile data to get the student's name.
import '../models/profile_data.dart';

// Imports the card used to show each task.
import '../widgets/task_tile.dart';

// Creates the Tasks page.
// It is a StatefulWidget because it owns the text controller for the input.
class TasksPage extends StatefulWidget {

  // The list of tasks, owned by HomePage.
  final List<Task> tasks;

  // Adds a new task with the given title and priority.
  final void Function(String title, String priority, DateTime? dueDate) onAdd;

  // Ticks or unticks the task at the given position.
  final void Function(int index, bool? value) onToggle;

  // Deletes the task at the given position.
  final void Function(int index) onDelete;

  // Deletes every task at once.
  final VoidCallback onDeleteAll;

  // Updates a task at the given position.
  final void Function(int index, Task updatedTask) onUpdate;

  // Deletes all completed tasks.
  final VoidCallback onClearCompleted;

  // Constructor receives the task data and actions from HomePage.
  const TasksPage({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
    required this.onDeleteAll,
    required this.onClearCompleted,
    required this.onUpdate,
  });

  // Creates the state object for TasksPage.
  @override
  State<TasksPage> createState() => _TasksPageState();
}

// Contains the data and logic for the Tasks page.
class _TasksPageState extends State<TasksPage> {

  // Reads and clears the text typed in the "New task" field.
  final TextEditingController _controller = TextEditingController();

  // Tracks which filter is active: 'All', 'Pending', 'Completed', 'Recycle Bin'.
  String _filter = 'All';

  // Tracks the selected priority for new tasks.
  // ignore: prefer_final_fields
  String _selectedPriority = 'Medium';

  // Tracks the selected due date for new tasks (optional).
  DateTime? _selectedDueDate;

  // Frees the controller when the page is closed.
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Sends the typed text to HomePage with the selected priority and due date, then clears the field.
  void _submit() {
    if (_controller.text.trim().isEmpty) return;
    widget.onAdd(_controller.text, _selectedPriority, _selectedDueDate);
    _controller.clear();
    _selectedDueDate = null;
  }

  // Shows a small celebration popup with moving party emojis when a task is completed.
  void _showCongrats(String taskTitle) {
    showDialog(
      context: context,
      barrierColor: Colors.black38,
      builder: (dialogContext) {

        // Closes the popup by itself after a short time.
        // dialogContext.mounted is false if the user already closed it.
        Future.delayed(const Duration(milliseconds: 2500), () {
          if (dialogContext.mounted) Navigator.pop(dialogContext);
        });

        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.6, end: 1),
            duration: const Duration(milliseconds: 500),
            curve: Curves.elasticOut,
            builder: (context, scale, child) =>
                Transform.scale(scale: scale, child: child),

            // A compact card: the message in the middle, emojis moving around it.
            child: SizedBox(
              width: 300,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 28,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Congratulations!',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.green.shade700,
                              ),
                        ),

                        const SizedBox(height: 8),

                        // Names the task that was just finished.
                        Text(
                          'You finished "$taskTitle"',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),

                  // Party emojis that pop, drift, spin and fade away.
                  const Positioned.fill(
                    child: IgnorePointer(child: _ConfettiBurst()),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Asks the user to confirm before every task is deleted.
  Future<void> _confirmDeleteAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete all tasks?'),
        content: Text(
          'All ${widget.tasks.length} tasks will be moved to the Recycle Bin.',
        ),
        actions: [

          // Cancel closes the dialog without deleting anything.
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),

          // Confirms the deletion.
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete all'),
          ),
        ],
      ),
    );

    // Stops if the page was closed while the dialog was open.
    if (!mounted) return;

    // Deletes everything only if the user confirmed.
    if (confirmed == true) {
      widget.onDeleteAll();
    }
  }

  // Opens a date picker for selecting the due date.
  Future<void> _pickDueDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate != null) {
      setState(() => _selectedDueDate = pickedDate);
    }
  }

  // Formats the selected due date for display.
  String _formatSelectedDate() {
    if (_selectedDueDate == null) return 'Date';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final selectedDate = DateTime(_selectedDueDate!.year, _selectedDueDate!.month, _selectedDueDate!.day);

    if (selectedDate == today) {
      return 'Today';
    } else if (selectedDate == tomorrow) {
      return 'Tomorrow';
    } else {
      return '${_selectedDueDate!.day}/${_selectedDueDate!.month}';
    }
  }

  // Opens an edit dialog to modify a task.
  void _editTask(int index) {
    final task = widget.tasks[index];
    final titleController = TextEditingController(text: task.title);
    String editPriority = task.priority;
    DateTime? editDueDate = task.dueDate;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Edit Task'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title field
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Task title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                // Priority selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Priority:'),
                    DropdownButton<String>(
                      value: editPriority,
                      items: ['High', 'Medium', 'Low']
                          .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => editPriority = value);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Due date selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      editDueDate == null
                          ? 'No due date'
                          : 'Due: ${editDueDate!.day}/${editDueDate!.month}/${editDueDate!.year}',
                    ),
                    PopupMenuButton<String>(
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'pick',
                          child: Row(
                            children: const [Icon(Icons.calendar_today), SizedBox(width: 8), Text('Pick date')],
                          ),
                        ),
                        if (editDueDate != null)
                          PopupMenuItem(
                            value: 'clear',
                            child: Row(
                              children: const [Icon(Icons.clear), SizedBox(width: 8), Text('Remove date')],
                            ),
                          ),
                      ],
                      onSelected: (value) async {
                        if (value == 'pick') {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: editDueDate ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (pickedDate != null) {
                            setState(() => editDueDate = pickedDate);
                          }
                        } else if (value == 'clear') {
                          setState(() => editDueDate = null);
                        }
                      },
                      child: const Icon(Icons.more_vert),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final updatedTask = Task(
                  title: titleController.text,
                  isCompleted: task.isCompleted,
                  priority: editPriority,
                  dueDate: editDueDate,
                );
                widget.onUpdate(index, updatedTask);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  // Returns a list of tasks filtered by the current filter.
  List<Task> get _filteredTasks {
    if (_filter == 'Recycle Bin') {
      // Show deleted tasks from the recycle bin
      return List<Task>.from(DeletedTasksData.deletedTasks.value.cast<Task>());
    } else if (_filter == 'Pending') {
      return widget.tasks.where((task) => !task.isCompleted).toList();
    } else if (_filter == 'Completed') {
      return widget.tasks.where((task) => task.isCompleted).toList();
    }
    return widget.tasks;
  }

  // Counts the completed tasks in the list.
  int get _completedCount {
    int count = 0;
    for (final task in widget.tasks) {
      if (task.isCompleted) {
        count++;
      }
    }
    return count;
  }

  // Creates a card showing one counter (total or completed).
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
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Icon(icon, size: 22, color: accent),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$value',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(label, style: const TextStyle(fontSize: 11)),
                  ],
                ),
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

  // Returns a time-based greeting (Good morning, Good afternoon, etc.).
  String _getTimeGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    if (hour < 21) return 'Good evening';
    return 'Good night';
  }

  // Returns the number of pending (not completed) tasks.
  int get _pendingCount => widget.tasks.length - _completedCount;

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

  // Formats a due date as a readable string.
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

  // Builds a tile for a deleted task with restore and delete buttons.
  Widget _buildDeletedTaskTile(BuildContext context, int index, Task task) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Task title with strikethrough
            Text(
              task.title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                decoration: TextDecoration.lineThrough,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            // Priority and due date
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getPriorityColor(task.priority).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    task.priority,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _getPriorityColor(task.priority),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (task.dueDate != null)
                  Text(
                    _formatDueDate(task.dueDate!),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Restore and delete buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: 36,
                  child: IconButton(
                    onPressed: () {
                      widget.onAdd(task.title, task.priority, task.dueDate);
                      DeletedTasksData.permanentlyDelete(index);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Restored "${task.title}"')),
                      );
                    },
                    icon: const Icon(Icons.restore),
                    tooltip: 'Restore task',
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 36,
                  child: IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Permanently Delete'),
                          content: const Text('This action cannot be undone.'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                DeletedTasksData.permanentlyDelete(index);
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Task permanently deleted')),
                                );
                              },
                              child: const Text('Delete', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.delete_forever),
                    color: Colors.red,
                    tooltip: 'Permanently delete',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Builds a greeting card with personalized message.
  Widget _buildGreetingCard(BuildContext context) {
    try {
      final scheme = Theme.of(context).colorScheme;
      final profileValue = ProfileData.profile.value;
      final studentName = profileValue['Name'] ?? 'there';
      final firstName = studentName.isEmpty ? 'there' : studentName.split(' ').first;
      final greeting = _getTimeGreeting();
      final pending = _pendingCount;

      return Card(
        color: scheme.primaryContainer.withValues(alpha: 0.6),
        child: Padding(
          // Taller padding makes the card bigger.
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Center(
            child: Text(
              '$greeting, $firstName! \u2022 ${pending == 0 ? 'All done!' : '$pending task${pending == 1 ? '' : 's'} left'}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.onPrimaryContainer,
                // Larger text than before (was 13).
                fontSize: 17,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    } catch (e) {
      // If there's any error (e.g., profile not initialized), just return an empty container
      return const SizedBox.shrink();
    }
  }

  // Builds the Tasks page interface.
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [

              // Greeting card at the top.
              _buildGreetingCard(context),

              const SizedBox(height: 10),

              // Two counters: total and completed.
              Row(
                children: [
                  _counterCard(
                    context,
                    Icons.list_alt,
                    'Total',
                    widget.tasks.length,
                    scheme.primary,
                  ),
                  const SizedBox(width: 6),
                  _counterCard(
                    context,
                    Icons.check_circle_outline,
                    'Completed',
                    _completedCount,
                    Colors.green.shade700,
                  ),
                ],
              ),

              const SizedBox(height: 6),

              // Input row: text field, priority dropdown, date picker + add button.
              // Hidden when viewing Recycle Bin.
              if (_filter != 'Recycle Bin')
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submit(),
                        decoration: const InputDecoration(
                          labelText: 'New task',
                          prefixIcon: Icon(Icons.edit_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(width: 3),
                    // Priority dropdown button (full name).
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: scheme.outline.withValues(alpha: 0.3)),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: DropdownButton<String>(
                        value: _selectedPriority,
                        underline: const SizedBox(),
                        isDense: true,
                        items: ['High', 'Medium', 'Low']
                            .map((p) => DropdownMenuItem(value: p, child: Text(p, style: const TextStyle(fontSize: 11))))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedPriority = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 3),
                    // Date picker button.
                    IconButton(
                      icon: Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: _selectedDueDate != null ? Colors.blue.shade700 : null,
                      ),
                      onPressed: _pickDueDate,
                      tooltip: _formatSelectedDate(),
                      padding: const EdgeInsets.all(4),
                      constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                    ),
                    const SizedBox(width: 3),
                    FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Add', style: TextStyle(fontSize: 11)),
                    ),
                  ],
                ),

              const SizedBox(height: 6),

              // Task filter chips: All / Pending / Completed / Recycle Bin.
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['All', 'Pending', 'Completed', 'Recycle Bin'].map((filterLabel) {
                    final isActive = _filter == filterLabel;
                    return Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: FilterChip(
                        label: Text(filterLabel, style: const TextStyle(fontSize: 10)),
                        selected: isActive,
                        onSelected: (selected) {
                          setState(() => _filter = filterLabel);
                        },
                        backgroundColor: Colors.transparent,
                        selectedColor: filterLabel == 'Recycle Bin' && isActive
                            ? Colors.red.shade50
                            : scheme.primaryContainer,
                        side: BorderSide(
                          color: isActive
                              ? (filterLabel == 'Recycle Bin' ? Colors.red.shade700 : scheme.primary)
                              : scheme.outline.withValues(alpha: 0.3),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 4),

              // "Clear completed" and "Delete all" buttons
              // (hidden in Recycle Bin view and when there are no tasks).
              if (_filter != 'Recycle Bin' && widget.tasks.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      // Only shown when at least one task is completed.
                      if (_completedCount > 0)
                        TextButton.icon(
                          onPressed: widget.onClearCompleted,
                          icon: const Icon(Icons.delete_sweep, size: 16),
                          label: const Text('Clear completed', style: TextStyle(fontSize: 11)),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red.shade700,
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          ),
                        ),

                      const SizedBox(width: 4),

                      // Asks for confirmation, then deletes every task.
                      TextButton.icon(
                        onPressed: _confirmDeleteAll,
                        icon: const Icon(Icons.delete_forever_outlined, size: 16),
                        label: const Text('Delete all', style: TextStyle(fontSize: 11)),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red.shade700,
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        ),
                      ),
                    ],
                  ),
                ),

              // Task list.
              Expanded(
                child: _filter == 'Recycle Bin'
                    ? ValueListenableBuilder<List<dynamic>>(
                        valueListenable: DeletedTasksData.deletedTasks,
                        builder: (context, deletedTasks, _) {
                          if (deletedTasks.isEmpty) {
                            return _emptyMessage(context);
                          }
                          return ListView.builder(
                            itemCount: deletedTasks.length,
                            itemBuilder: (context, index) {
                              final task = deletedTasks[index] as Task;
                              return _buildDeletedTaskTile(context, index, task);
                            },
                          );
                        },
                      )
                    : _filteredTasks.isEmpty
                        ? _emptyMessage(context)
                        : ListView.builder(
                            itemCount: _filteredTasks.length,
                            itemBuilder: (context, index) {
                              final task = _filteredTasks[index];
                              final originalIndex = widget.tasks.indexOf(task);
                              return TaskTile(
                                task: task,
                                onToggle: (value) {
                                  widget.onToggle(originalIndex, value);

                                  // Shows the popup only when the task is ticked as complete.
                                  if (value == true) {
                                    _showCongrats(task.title);
                                  }
                                },
                                onDelete: () => widget.onDelete(originalIndex),
                                onEdit: () => _editTask(originalIndex),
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
// Party emojis that pop in, drift upwards while spinning, then fade out.
class _ConfettiBurst extends StatefulWidget {
  const _ConfettiBurst();

  @override
  State<_ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<_ConfettiBurst>
    with SingleTickerProviderStateMixin {

  // Each piece: [x position (0-1), y position (0-1), start delay (0-1),
  // how far it rises in pixels, spin direction and amount, emoji size].
  static const List<List<double>> _pieces = [
    [0.06, 0.55, 0.00, 70, -0.8, 28],
    [0.22, 0.05, 0.06, 55, 0.9, 30],
    [0.36, 0.95, 0.12, 80, -0.5, 26],
    [0.50, 0.00, 0.03, 50, 0.7, 32],
    [0.64, 0.95, 0.10, 75, -0.9, 28],
    [0.78, 0.05, 0.05, 60, 0.6, 30],
    [0.94, 0.60, 0.14, 70, -0.7, 26],
    [0.12, 0.85, 0.18, 55, 0.8, 24],
    [0.88, 0.25, 0.16, 55, -0.6, 24],
  ];

  // Runs once for about 2.2 seconds, just before the popup closes itself.
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = _controller.value;

            // Fades everything out during the last 25% of the animation.
            final fade =
                t < 0.75 ? 1.0 : (1 - (t - 0.75) / 0.25).clamp(0.0, 1.0);

            return Opacity(
              opacity: fade,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final p in _pieces) _piece(p, t, box.biggest),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // Builds one moving emoji for the current time t (0 to 1).
  Widget _piece(List<double> p, double t, Size area) {
    final x = p[0], y = p[1], delay = p[2], rise = p[3], spin = p[4], size = p[5];

    // How far this piece has travelled since it started.
    final local = ((t - delay) / (1 - delay)).clamp(0.0, 1.0);

    // Pops in quickly at the start.
    final scale = Curves.elasticOut.transform((local / 0.2).clamp(0.0, 1.0));

    // Sways sideways a little while rising.
    final sway = spin * 24 * (local < 0.5 ? local : 1 - local);

    return Positioned(
      left: x * area.width - size / 2 + sway,
      top: y * area.height - size / 2 - rise * local,
      child: Transform.rotate(
        angle: spin * local * 6.28,
        child: Transform.scale(
          scale: scale,
          child: Text('🎊', style: TextStyle(fontSize: size)),
        ),
      ),
    );
  }
}