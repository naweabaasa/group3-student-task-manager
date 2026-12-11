import 'package:material_ui/material_ui.dart';

import '../models/profile_data.dart';

// TAB 3: PROFILE
// Shows the account owner's details (stored in a Map in ProfileData):
// a coloured header with the user's initials, a card listing every detail,
// and an "Edit profile" button that opens a form.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Picks the icon shown next to each detail. The keys match the keys of the profile Map. A key not listed here gets a default icon.
  static const Map<String, IconData> _fieldIcons = {
    'Name': Icons.person_outline,
    'Student ID': Icons.badge_outlined,
    'Course': Icons.school_outlined,
    'Year of study': Icons.calendar_month_outlined,
    'Email': Icons.email_outlined,
  };

  // Makes the avatar letters from a name, e.g. "Raidah Ahmed" -> "RA".
  String _initials(String name) {
    // Split the name at spaces and remove empty pieces.
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();

    // If the name is empty, show a question mark.
    if (parts.isEmpty) return '?';

    // If there is only one word, use its first letter.
    if (parts.length == 1) return parts.first[0].toUpperCase();

    // Otherwise use the first letter of the first and last words.
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  // Builds the coloured card at the top of the page.
  Widget _buildHeader(BuildContext context, Map<String, String> profile) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Read the three values this card needs from the Map using their keys.
    final name = profile['Name'] ?? '';
    final course = profile['Course'] ?? '';
    final year = profile['Year of study'] ?? '';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: BoxDecoration(
        // Colour fades from the theme's primary colour to its tertiary colour.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primary,
            Color.lerp(scheme.primary, scheme.tertiary, 0.5) ?? scheme.tertiary,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          // The avatar with the user's initials. It fades away and appears
          // again a few times. Tap it to play the effect again.
          _FadingAvatar(initials: _initials(name)),

          const SizedBox(height: 14),

          // The user's full name, in bold.
          Text(
            name,
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(
              color: scheme.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          // Course and year on one line, e.g. "Diploma in Computer Science • YEAR 2".
          Text(
            '$course  •  $year',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: scheme.onPrimary),
          ),
        ],
      ),
    );
  }

  // Builds the card that lists every detail in the Map.
  Widget _buildDetailsCard(BuildContext context, Map<String, String> profile) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Turn the Map into a list, so each detail has a position number (i).
    final entries = profile.entries.toList();

    return Card(
      // Removes the card's default outer margin so it lines up with the
      // header above it and the Edit button below it.
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          // Loop through the list and create one row for every detail.
          for (var i = 0; i < entries.length; i++) ...[
            // Draw a thin line above every row except the first one.
            if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),

            ListTile(
              // Round icon on the left, chosen by the detail's key.
              leading: CircleAvatar(
                backgroundColor: scheme.primaryContainer,
                foregroundColor: scheme.onPrimaryContainer,
                child: Icon(_fieldIcons[entries[i].key] ?? Icons.info_outline),
              ),
              // Small label, e.g. "Course".
              title: Text(entries[i].key, style: textTheme.labelMedium),
              // The value under it, e.g. "Diploma in Computer Science".
              subtitle: Text(entries[i].value, style: textTheme.titleMedium),
            ),
          ],
        ],
      ),
    );
  }

  // Slides the edit form up from the bottom of the screen.
  void _openEditSheet(BuildContext context, Map<String, String> profile) {
    showModalBottomSheet<void>(
      context: context,
      // Lets the form move up so the keyboard does not cover it.
      isScrollControlled: true,
      // Shows the small grey bar at the top of the sheet.
      showDragHandle: true,
      // Gives the form the current details to start with.
      builder: (sheetContext) => _EditProfileSheet(initial: profile),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilds this part of the screen whenever ProfileData.profile changes,
    // so edits appear straight away.
    return ValueListenableBuilder<Map<String, String>>(
      valueListenable: ProfileData.profile,
      builder: (context, profile, _) {
        // Centres the content and stops it stretching on wide screens.
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            // ListView (not Column) so the page can scroll on small screens.
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Coloured header with avatar and name.
                _buildHeader(context, profile),

                const SizedBox(height: 16),

                // Card listing all the details.
                _buildDetailsCard(context, profile),

                const SizedBox(height: 16),

                // Button that opens the edit form.
                FilledButton.icon(
                  onPressed: () => _openEditSheet(context, profile),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit profile'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// The avatar circle that fades away and appears again.
// The effect plays a few times when the page opens, and again when tapped.
class _FadingAvatar extends StatefulWidget {
  // The letters shown in the middle, e.g. "RA".
  final String initials;

  const _FadingAvatar({required this.initials});

  @override
  State<_FadingAvatar> createState() => _FadingAvatarState();
}

class _FadingAvatarState extends State<_FadingAvatar>
    with SingleTickerProviderStateMixin {

  // One cycle: visible, fades away, then appears again.
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat(count: 4);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      // Tapping the avatar plays the effect once more.
      onTap: () => _controller.forward(from: 0),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final v = _controller.value;

          // 0 at the start and end of a cycle, 1 in the middle.
          final away = Curves.easeInOut.transform(v < 0.5 ? v * 2 : (1 - v) * 2);

          return Opacity(
            // Fully visible at the start, invisible in the middle.
            opacity: 1 - away,
            child: Transform.scale(
              // Shrinks a little while it fades, and grows back.
              scale: 1 - 0.2 * away,
              child: child,
            ),
          );
        },

        // A thin light circle drawn around the avatar.
        child: Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: scheme.onPrimary,
            shape: BoxShape.circle,
          ),
          // The avatar circle, with the user's initials inside.
          child: CircleAvatar(
            radius: 44,
            backgroundColor: scheme.primaryContainer,
            child: Text(
              widget.initials,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

// The edit form shown inside the bottom sheet.
// It is a StatefulWidget because it creates text controllers, and those
// must be disposed when the sheet closes.
class _EditProfileSheet extends StatefulWidget {
  // The details to show in the form when it opens.
  final Map<String, String> initial;

  const _EditProfileSheet({required this.initial});

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  // Used to check all the fields at once when Save is pressed.
  final _formKey = GlobalKey<FormState>();

  // One text controller per detail, stored in a Map with the same keys
  // as the profile Map (e.g. 'Name' -> controller for the name field).
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();

    // Create one controller for each detail, already filled with its
    // current value.
    _controllers = {
      for (final entry in widget.initial.entries)
        entry.key: TextEditingController(text: entry.value),
    };
  }

  @override
  void dispose() {
    // Free every controller when the form is closed.
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  // Runs when the user presses Save.
  void _save() {
    // Stop here if any field is invalid (an empty field, for example).
    if (!_formKey.currentState!.validate()) return;

    // Build a new Map from the text typed in each field.
    final updated = {
      for (final entry in _controllers.entries)
        entry.key: entry.value.text.trim(),
    };

    // Get the snackbar messenger BEFORE closing the sheet,
    // because the sheet's context stops working once it is closed.
    final messenger = ScaffoldMessenger.of(context);

    // Save the new details, then close the form.
    ProfileData.update(updated);
    Navigator.of(context).pop();

    // Show a short confirmation message at the bottom.
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(const SnackBar(content: Text('Profile updated')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // The bottom padding grows by the keyboard's height when it opens,
      // so the buttons stay visible.
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      // Lets the form scroll if the screen is too short.
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            // Makes the sheet only as tall as its content.
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit your details',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 16),

              // Loop through the controllers and create one text field
              // for every detail in the Map.
              for (final entry in _controllers.entries) ...[
                TextFormField(
                  controller: entry.value,
                  // The keyboard's Enter key moves to the next field.
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    // Field label, e.g. "Student ID".
                    labelText: entry.key,
                    // Same icon the details card uses for this key.
                    prefixIcon: Icon(
                      ProfilePage._fieldIcons[entry.key] ?? Icons.info_outline,
                    ),
                  ),
                  // Shows an error message if the field is left empty.
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your ${entry.key}';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
              ],

              // Cancel and Save buttons side by side.
              Row(
                children: [
                  Expanded(
                    // Cancel closes the form without saving.
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    // Save checks the fields and stores the new details.
                    child: FilledButton(
                      onPressed: _save,
                      child: const Text('Save'),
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