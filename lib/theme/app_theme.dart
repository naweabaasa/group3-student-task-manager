// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Creates a class responsible for the application's theme.
class AppTheme {

  // Brand colour: the whole palette is generated from this one seed.
  static const Color seed = Color(0xFF3F51B5);

  // Defines the light theme of the application.
  static ThemeData get light {

    // Generates a colour scheme using the brand colour.
    final scheme = ColorScheme.fromSeed(seedColor: seed);

    // Returns the application's theme settings.
    return ThemeData(
      // Enables Material Design 3.
      useMaterial3: true,

      // Applies the generated colour scheme to the application.
      colorScheme: scheme,

      // Customises the appearance of the AppBar.
      appBarTheme: AppBarTheme(
        // Places the AppBar title in the centre.
        centerTitle: true,

        // Sets the background colour of the AppBar.
        backgroundColor: scheme.primary,

        // Sets the text and icon colour of the AppBar.
        foregroundColor: scheme.onPrimary,
      ),

      // Customises the appearance of cards.
      cardTheme: CardThemeData(
        // Sets the shadow level of the cards.
        elevation: 1,

        // Gives the cards rounded corners.
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // Customises the appearance of text input fields.
      inputDecorationTheme: InputDecorationTheme(
        // Gives input fields rounded borders.
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Customises the appearance of filled buttons.
      filledButtonTheme: FilledButtonThemeData(
        // Defines the style of filled buttons.
        style: FilledButton.styleFrom(

          // Gives buttons rounded corners.
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          // Sets the space inside the buttons.
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),

      // Customises the appearance of SnackBars.
      snackBarTheme: const SnackBarThemeData(
        // Makes SnackBars float above the bottom of the screen.
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}