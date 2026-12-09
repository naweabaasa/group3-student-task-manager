// Imports Flutter's material design widgets.
import 'package:material_ui/material_ui.dart';


// Imports the Task model.
import '../models/task.dart';

// Imports the three pages used in the app.
import 'tasks_page.dart';
import 'progress_page.dart';
import 'profile_page.dart';

// HomePage is a StatefulWidget because its data can change.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  // Creates the state object for HomePage.
  @override
  State<HomePage> createState() => _HomePageState();
}

// Contains the data and logic for the HomePage.
class _HomePageState extends State<HomePage> {

  // Keeps track of the currently selected navigation page.
  int _currentIndex = 0;

  // Stores all the tasks in the application.
  final List<Task> _tasks = [
    Task(title: 'Finish Flutter assignment'),
    Task(title: 'Revise for database exam'),
    Task(title: 'Submit group report'),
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

  // Adds a new task to the task list.
  void addTask(String title) {

    // Removes unnecessary spaces from the task title.
    final trimmed = title.trim();

    // Stops if the task title is empty.
    if (trimmed.isEmpty) return;

    // Updates the screen after adding the task.
    setState(() {
      _tasks.add(Task(title: trimmed));
    });
  }

  // Changes a task's completion status.
  void toggleTask(int index, bool? value) {

    // Updates the selected task.
    setState(() {
      _tasks[index].isCompleted = value ?? false;
    });
  }

  // Deletes a task from the list.
  void deleteTask(int index) {

    // Saves the task before deleting it.
    final removed = _tasks[index];

    // Removes the task at the given position.
    setState(() {
      _tasks.removeAt(index);
    });

    // Hides any previous message.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    // Displays a message showing that the task was deleted.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted "${removed.title}"'),

        // Provides an option to restore the deleted task.
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {

            // Adds the deleted task back at its original position.
            setState(() {
              _tasks.insert(index, removed);
            });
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
      ),

      // Displays the progress page with task statistics.
      ProgressPage(
        total: totalTasks,
        completed: completedTasks,
        pending: pendingTasks,
      ),

      // Displays the profile page.
      const ProfilePage(),
    ];

    // Defines the title for each page.
    const titles = ['My Tasks', 'Progress', 'Profile'];

    // Provides the basic page structure.
    return Scaffold(

      // Displays the title at the top of the screen.
      appBar: AppBar(title: Text(titles[_currentIndex])),

      // Displays the currently selected page.
      body: pages[_currentIndex],

      // Creates the navigation bar at the bottom.
      bottomNavigationBar: NavigationBar(

        // Highlights the currently selected navigation item.
        selectedIndex: _currentIndex,

        // Runs when the user selects another page.
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        // Defines the three navigation buttons.
        destinations: const [

          // Navigation button for the Tasks page.
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Tasks',
          ),

          // Navigation button for the Progress page.
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Progress',
          ),

          // Navigation button for the Profile page.
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}