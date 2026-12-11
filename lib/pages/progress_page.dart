// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Imports the profile data so the page can greet the user by name.
import '../models/profile_data.dart';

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

  // Stores the titles of the tasks that are already done (optional).
  // Used by the "Completed" card. Defaults to an empty list.
  final List<String> doneTasks;

  // Constructor receives task statistics from HomePage.
  const ProgressPage({
    super.key,
    required this.total,
    required this.completed,
    required this.pending,
    this.upNext = const [],
    this.doneTasks = const [],
  });

  // The most tasks each list card shows before showing "+N more".
  static const int _maxListed = 3;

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

  // Returns the first name from a full name, e.g. "Raidah Ahmed" -> "Raidah".
  // Returns an empty string if the name is empty.
  String _firstName(String fullName) {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return '';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  // Creates the greeting shown at the top of the page.
  // It listens to the profile data, so the name updates straight away
  // when the user edits their profile.
  Widget _greeting(BuildContext context) {
    return ValueListenableBuilder<Map<String, String>>(
      valueListenable: ProfileData.profile,
      builder: (context, profile, _) {
        final first = _firstName(profile['Name'] ?? '');

        return Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
          child: Text(
            // Uses a plain title if there is no name to show.
            first.isEmpty ? 'Your progress' : '$first, here is your progress',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        );
      },
    );
  }

  // Creates the celebration card shown only when every task is completed.
  Widget _celebrationCard() {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [

            // Trophy icon on the left.
            Icon(
              Icons.emoji_events,
              size: 36,
              color: Colors.green.shade700,
            ),

            const SizedBox(width: 12),

            // Congratulation text that uses the remaining space.
            Expanded(
              child: Text(
                'All done. Time to rest or plan your next goal!',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green.shade900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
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

  // Creates a card that lists a few task titles (used for both
  // "Up next" and "Completed").
  Widget _taskListCard(
    BuildContext context, {
    required String heading,
    required IconData headingIcon,
    required IconData itemIcon,
    required Color accent,
    required List<String> titles,
    bool strike = false,
  }) {
    final theme = Theme.of(context);

    // Only the first few titles are shown.
    final shown = titles.take(_maxListed).toList();

    // How many tasks are not listed.
    final hidden = titles.length - shown.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Card heading with an icon.
            Row(
              children: [
                Icon(headingIcon, color: accent),
                const SizedBox(width: 8),
                Text(heading, style: theme.textTheme.titleMedium),
              ],
            ),

            const SizedBox(height: 12),

            // One row for each task that is shown.
            for (final title in shown)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Icon(itemIcon, size: 18, color: accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: strike
                            ? const TextStyle(
                                decoration: TextDecoration.lineThrough,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
              ),

            // Shows how many more tasks there are.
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

    // Gets the colour used for the bar, ring, icon and message.
    final barColor = _barColor(context);

    // Centres the content and stops it stretching on wide screens.
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),

        // ListView allows the page to scroll.
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // Friendly greeting using the user's first name.
            _greeting(context),

            // Celebration card, shown only when every task is completed.
            if (_allDone) ...[
              _celebrationCard(),
              const SizedBox(height: 8),
            ],

            // Card displaying the overall task progress.
            // The bar, ring and percentage animate when the progress changes.
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: _progress),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Displays the progress heading and a ring with the percentage inside.
                        Row(
                          children: [

                            // Heading takes the remaining space on the left.
                            Expanded(
                              child: Text(
                                'Overall progress',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),

                            // Ring that fills as progress grows, with the percentage in the middle.
                            SizedBox(
                              width: 68,
                              height: 68,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [

                                  // The circle itself.
                                  SizedBox.expand(
                                    child: CircularProgressIndicator(
                                      value: value,
                                      strokeWidth: 7,
                                      strokeCap: StrokeCap.round,
                                      color: barColor,
                                      backgroundColor: Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHighest,
                                    ),
                                  ),

                                  // The percentage text in the centre of the circle.
                                  Text(
                                    '${(value * 100).round()}%',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                          color: barColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Displays the visual progress bar with a visible track.
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: value,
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
                    );
                  },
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

                // Adds space between the cards.
                const SizedBox(width: 8),

                // Card showing completed tasks.
                _statCard(
                  context,
                  Icons.check_circle_outline,
                  'Completed',
                  completed,
                  Colors.green.shade700,
                ),

                // Adds space between the cards.
                const SizedBox(width: 8),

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
              _taskListCard(
                context,
                heading: 'Up next',
                headingIcon: Icons.schedule,
                itemIcon: Icons.radio_button_unchecked,
                accent: Theme.of(context).colorScheme.primary,
                titles: upNext,
              ),
            ],

            // Lists finished tasks, only when there are some.
            if (doneTasks.isNotEmpty) ...[
              const SizedBox(height: 8),
              _taskListCard(
                context,
                heading: 'Completed',
                headingIcon: Icons.task_alt,
                itemIcon: Icons.check_circle,
                accent: Colors.green.shade700,
                titles: doneTasks,
                strike: true,
              ),
            ],
          ],
        ),
      ),
    );
  }
}