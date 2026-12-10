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

  // Stores the titles of the tasks that are still pending (optional).
  // Used by the "Up next" card. Defaults to an empty list.
  final List<String> upNext;

  // Constructor receives task statistics from HomePage.
  const ProgressPage({
    super.key,
    required this.total,
    required this.completed,
    required this.pending,
    this.upNext = const [],
  });

  // The most tasks the "Up next" card lists before showing "+N more".
  static const int _maxUpNext = 3;

  // Calculates progress as a value between 0.0 and 1.0.
  // If there are no tasks, progress is zero.
  double get _progress => total == 0 ? 0 : completed / total;

  // Checks whether every task has been completed.
  bool get _allDone => total > 0 && completed == total;

  // Displays an encouraging message depending on task progress.
  String get _message {

    // Checks whether there are no tasks.
    if (total == 0) {
      return 'No tasks yet. Add one to get started!';
    }

    // Checks whether all tasks are completed.
    if (_allDone) {
      return 'Amazing! You completed every task.';
    }

    // Checks whether exactly half of the tasks are completed.
    if (_progress == 0.5) {
      return 'Halfway there. Keep it up!';
    }

    // Checks whether more than half of the tasks are completed.
    if (_progress > 0.5) {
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
  // The colours stay positive: no red, because this page should encourage.
  Color _barColor(BuildContext context) {

    // Displays green when all tasks are completed.
    if (_allDone) return Colors.green.shade600;

    // Displays orange once progress reaches 50%.
    if (_progress >= 0.5) return Colors.orange.shade700;

    // Otherwise uses the app's main colour.
    return Theme.of(context).colorScheme.primary;
  }

  // Picks the icon shown next to the encouraging message.
  IconData get _messageIcon {

    // Trophy when everything is done.
    if (_allDone) return Icons.emoji_events_outlined;

    // Flag when nothing has been started or there are no tasks.
    if (completed == 0) return Icons.flag_outlined;

    // Rocket while the student is making progress.
    return Icons.rocket_launch_outlined;
  }

  // Creates a card showing a task statistic.
  // Each card has its own accent colour so they are easy to tell apart.
  Widget _statCard(
    BuildContext context,
    IconData icon,
    String label,
    int value,
    Color accent,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [

              // Displays the icon inside a softly tinted circle.
              CircleAvatar(
                radius: 22,
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Icon(icon, size: 24, color: accent),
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

  // Creates the "Up next" card listing the first few pending tasks.
  Widget _upNextCard(BuildContext context) {
    final theme = Theme.of(context);

    // Only the first few titles are shown.
    final shown = upNext.take(_maxUpNext).toList();

    // How many pending tasks are not listed.
    final hidden = upNext.length - shown.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Card heading with an icon.
            Row(
              children: [
                Icon(Icons.schedule, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text('Up next', style: theme.textTheme.titleMedium),
              ],
            ),

            const SizedBox(height: 12),

            // One row for each pending task that is shown.
            for (final title in shown)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Icon(
                      Icons.radio_button_unchecked,
                      size: 18,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

            // Shows how many more pending tasks there are.
            if (hidden > 0)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '+$hidden more',
                  style: theme.textTheme.bodySmall,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Builds the Progress page interface.
  @override
  Widget build(BuildContext context) {

    // Converts progress into a percentage.
    final percent = (_progress * 100).round();

    // Gets the colour used for the bar, icon and message.
    final barColor = _barColor(context);

    // Centres the content and stops it stretching on wide screens.
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),

        // ListView allows the page to scroll.
        child: ListView(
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

                    // Displays the visual progress bar with a visible track.
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _progress,
                        minHeight: 14,
                        color: barColor,
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Displays an icon and an encouraging message.
                    Row(
                      children: [
                        Icon(_messageIcon, color: barColor),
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
                _statCard(
                  context,
                  Icons.list_alt,
                  'Total',
                  total,
                  Theme.of(context).colorScheme.primary,
                ),

                // Card showing completed tasks.
                _statCard(
                  context,
                  Icons.check_circle_outline,
                  'Completed',
                  completed,
                  Colors.green.shade700,
                ),

                // Card showing pending tasks.
                _statCard(
                  context,
                  Icons.pending_actions,
                  'Pending',
                  pending,
                  Colors.orange.shade800,
                ),
              ],
            ),

            // Lists the next pending tasks, only when there are some.
            if (upNext.isNotEmpty) ...[
              const SizedBox(height: 8),
              _upNextCard(context),
            ],
          ],
        ),
      ),
    );
  }
}