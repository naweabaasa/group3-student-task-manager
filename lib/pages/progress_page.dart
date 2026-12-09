// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Creates the Progress page.
class ProgressPage extends StatelessWidget {

  // Stores the total number of tasks.
  final int total;

  // Stores the number of completed tasks.
  final int completed;

  // Stores the number of pending tasks.
  final int pending;

  // Constructor receives task statistics from HomePage.
  const ProgressPage({
    super.key,
    required this.total,
    required this.completed,
    required this.pending,
  });

  // Calculates progress as a value between 0.0 and 1.0.
  // If there are no tasks, progress is zero.
  double get _progress => total == 0 ? 0 : completed / total;

  // Displays an encouraging message depending on task progress.
  String get _message {

    // Checks whether there are no tasks.
    if (total == 0) {
      return 'No tasks yet. Add one to get started!';
    }

    // Checks whether all tasks are completed.
    if (completed == total) {
      return 'Amazing! You completed every task.';
    }

    // Checks whether at least half of the tasks are completed.
    if (_progress >= 0.5) {
      return 'Great progress, you are more than halfway there!';
    }

    // Checks whether at least one task is completed.
    if (completed > 0) {
      return 'Good start. Keep going!';
    }

    // Message displayed when no task has been completed.
    return 'No tasks completed yet. Start with one small task.';
  }

  // Changes the progress bar colour depending on progress.
  Color get _barColor {

    // Displays green when all tasks are completed.
    if (total > 0 && completed == total) return Colors.green;

    // Displays amber when progress reaches 50%.
    if (_progress >= 0.5) return Colors.amber;

    // Displays red when progress is below 50%.
    return Colors.redAccent;
  }

  // Creates a card showing a task statistic.
  Widget _statCard(
    BuildContext context,
    IconData icon,
    String label,
    int value,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [

              // Displays an icon for the statistic.
              Icon(
                icon,
                size: 30,
                color: Theme.of(context).colorScheme.primary,
              ),

              const SizedBox(height: 8),

              // Displays the numerical value.
              Text(
                '$value',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              // Displays the statistic name.
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  // Builds the Progress page interface.
  @override
  Widget build(BuildContext context) {

    // Converts progress into a percentage.
    final percent = (_progress * 100).round();

    // ListView allows the page to scroll.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        // Card displaying the overall task progress.
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Displays the progress heading and percentage.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Overall progress',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '$percent%',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Displays the visual progress bar.
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _progress,
                    minHeight: 12,
                    color: _barColor,
                  ),
                ),

                const SizedBox(height: 16),

                // Displays an icon and an encouraging message.
                Row(
                  children: [
                    Icon(
                      completed == total && total > 0
                          ? Icons.emoji_events_outlined
                          : Icons.trending_up,
                      color: _barColor,
                    ),
                    const SizedBox(width: 8),

                    // Allows the message to use the remaining space.
                    Expanded(child: Text(_message)),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Displays three cards containing task statistics.
        Row(
          children: [

            // Card showing the total number of tasks.
            _statCard(context, Icons.list_alt, 'Total', total),

            // Card showing completed tasks.
            _statCard(
              context,
              Icons.check_circle_outline,
              'Completed',
              completed,
            ),

            // Card showing pending tasks.
            _statCard(
              context,
              Icons.pending_actions,
              'Pending',
              pending,
            ),
          ],
        ),
      ],
    );
  }
}