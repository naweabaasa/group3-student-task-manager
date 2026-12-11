// Imports Flutter's material design widgets.
import 'package:material_ui/material_ui.dart';

// Imports the Task model.
import '../models/task.dart';

// Imports the pages used in the app.
import 'tasks_page.dart';
import 'progress_page.dart';
import 'profile_page.dart';

// Imports deleted tasks data.
import '../models/profile_data.dart';

// HomePage is a StatefulWidget because its data can change.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  // Creates the state object for HomePage.
  @override
  State<HomePage> createState() => _HomePageState();
}

// Contains the data and logic for the HomePage.
class _HomePageState extends State<HomePage> {

  // Stores all the tasks in the application.
  final List<Task> _tasks = [
    Task(title: 'Finish Flutter assignment', priority: 'High'),
    Task(title: 'Revise for database exam', priority: 'High'),
    Task(title: 'Submit group report', priority: 'Medium'),
  ];

  // Returns the total number of tasks.
  int get totalTasks => _tasks.length;

  // Counts the number of completed tasks.
  int get completedTasks {
    int count = 0;

    // Goes through each task in the list.
    for (final task in _tasks) {

      // Checks whether the current task is completed.
      if (task.isCompleted) {
        count++;
      }
    }

    return count;
  }

  // Calculates the number of tasks that are not completed.
  int get pendingTasks => totalTasks - completedTasks;

  // Adds a new task to the task list with the given priority and due date.
  void addTask(String title, String priority, DateTime? dueDate) {

    // Removes unnecessary spaces from the task title.
    final trimmed = title.trim();

    // Stops if the task title is empty.
    if (trimmed.isEmpty) return;

    // Updates the screen after adding the task.
    setState(() {
      _tasks.add(Task(
        title: trimmed,
        priority: priority,
        dueDate: dueDate,
      ));
    });
  }

  // Clears all completed tasks from the list.
  void clearCompleted() {
    setState(() {
      _tasks.removeWhere((task) => task.isCompleted);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Completed tasks cleared')),
    );
  }

  // Updates a task at the given index.
  void updateTask(int index, Task updatedTask) {
    setState(() {
      _tasks[index] = updatedTask;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Task updated')),
    );
  }

  // Changes a task's completion status.
  void toggleTask(int index, bool? value) {

    // Updates the selected task.
    setState(() {
      _tasks[index].isCompleted = value ?? false;
    });
  }

  // Deletes a task from the list and moves it to the recycle bin.
  void deleteTask(int index) {

    // Saves the task before deleting it.
    final removed = _tasks[index];

    // Removes the task at the given position.
    setState(() {
      _tasks.removeAt(index);
    });

    // Adds the task to the recycle bin.
    DeletedTasksData.addDeletedTask(removed);

    // Hides any previous message.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    // Displays a message showing that the task was deleted.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted "${removed.title}"'),

        // Provides an option to restore the deleted task from the recycle bin.
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {

            // Adds the deleted task back at its original position (clamped to valid bounds).
            setState(() {
              final insertAt = index.clamp(0, _tasks.length);
              _tasks.insert(insertAt, removed);
            });

            // Removes from recycle bin if restored via undo.
            DeletedTasksData.deletedTasks.value = List.of(
              DeletedTasksData.deletedTasks.value
                ..removeWhere((t) => t.title == removed.title),
            );
          },
        ),
      ),
    );
  }

  // Deletes every task at once and moves them all to the recycle bin.
  void deleteAllTasks() {

    // Does nothing if there are no tasks.
    if (_tasks.isEmpty) return;

    // Saves a copy of every task before they are removed.
    final removed = List<Task>.of(_tasks);

    // Clears the whole task list.
    setState(() {
      _tasks.clear();
    });

    // Adds every removed task to the recycle bin.
    for (final task in removed) {
      DeletedTasksData.addDeletedTask(task);
    }

    // Hides any previous message.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    // Displays a message with an option to restore all the tasks.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted ${removed.length} tasks'),

        // Provides an option to bring every task back.
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {

            // Puts every deleted task back in its original order.
            setState(() {
              _tasks.addAll(removed);
            });

            // Takes those tasks out of the recycle bin again.
            DeletedTasksData.deletedTasks.value = List.of(
              DeletedTasksData.deletedTasks.value
                ..removeWhere(
                  (t) => removed.any((r) => r.title == t.title),
                ),
            );
          },
        ),
      ),
    );
  }

  // Builds and displays the user interface.
  @override
  Widget build(BuildContext context) {

    // Creates a list containing all three app pages.
    final pages = <Widget>[

      // Displays the tasks page and passes task data and functions.
      TasksPage(
        tasks: _tasks,
        onAdd: addTask,
        onToggle: toggleTask,
        onDelete: deleteTask,
        onDeleteAll: deleteAllTasks,
        onClearCompleted: clearCompleted,
        onUpdate: updateTask,
      ),

      // Displays the progress page with task statistics.
      ProgressPage(
        total: totalTasks,
        completed: completedTasks,
        pending: pendingTasks,

        // Titles of the tasks that are not completed yet.
        upNext: [
          for (final task in _tasks)
            if (!task.isCompleted) task.title,
        ],

        // Titles of the tasks that are already completed.
        doneTasks: [
          for (final task in _tasks)
            if (task.isCompleted) task.title,
        ],
      ),

      // Displays the profile page.
      const ProfilePage(),
    ];

    // Manages which of the three tabs is currently selected.
    return DefaultTabController(

      // The number of tabs in the app.
      length: 3,

      // Provides the basic page structure.
      child: Scaffold(

        // Creates the header at the top of the screen.
        appBar: AppBar(

          // Shows an icon and the app name side by side.
          title: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.task_alt, size: 26),
              SizedBox(width: 8),
              Text('StudyNest'),
            ],
          ),

          // Creates the tab bar underneath the app name.
          bottom: const TabBar(

            // Colours of the selected and unselected tabs.
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,

            // Styles the line that marks the selected tab.
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.tab,

            // Makes the tab names slightly bold.
            labelStyle: TextStyle(fontWeight: FontWeight.w600),

            // Defines the three tabs.
            tabs: [

              // Tab for the Tasks page.
              Tab(icon: Icon(Icons.checklist), text: 'Tasks'),

              // Tab for the Progress page.
              Tab(icon: Icon(Icons.bar_chart), text: 'Progress'),

              // Tab for the Profile page.
              Tab(icon: Icon(Icons.person), text: 'Profile'),
            ],
          ),
        ),

        // Displays the page that matches the selected tab.
        // Users can also swipe left and right to change tabs.
        body: TabBarView(children: pages),
      ),
    );
  }
}