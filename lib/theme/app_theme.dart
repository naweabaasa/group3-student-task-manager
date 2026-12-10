// Imports Flutter's Material Design widgets.
import 'package:material_ui/material_ui.dart';

// Creates a class responsible for the application's theme.
class AppTheme {

  // Brand colour: the whole palette is generated from this one seed.
  static const Color seed = Color(0xFF4F46E5);

  // Soft lavender used as the background of every page.
  static const Color background = Color(0xFFF6F5FF);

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

      // Sets the background colour behind every page.
      scaffoldBackgroundColor: background,

      // Customises the appearance of the AppBar.
      appBarTheme: AppBarTheme(
        // Places the AppBar title in the centre.
        centerTitle: true,

        // Removes the shadow so the header looks flat and modern.
        elevation: 0,

        // Stops the AppBar changing colour when the page scrolls.
        scrolledUnderElevation: 0,

        // Sets the background colour of the AppBar.
        backgroundColor: scheme.primary,

        // Sets the text and icon colour of the AppBar.
        foregroundColor: scheme.onPrimary,

        // Styles the AppBar title: bold, slightly spaced letters.
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: scheme.onPrimary,
        ),
      ),

      // Customises the appearance of cards.
      cardTheme: CardThemeData(
        // Removes the shadow; a thin border is used instead.
        elevation: 0,

        // Makes the cards white so they stand out from the background.
        color: Colors.white,

        // Stops Material 3 from tinting the cards with the brand colour.
        surfaceTintColor: Colors.transparent,

        // Gives the cards rounded corners and a thin outline.
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),

      // Customises the appearance of text input fields.
      inputDecorationTheme: InputDecorationTheme(
        // Fills the field with a background colour.
        filled: true,
        fillColor: Colors.white,

        // Sets the space inside the field.
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

        // Rounded border used by default.
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),

        // Border shown when the field is not selected.
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),

        // Thicker brand-coloured border when the user is typing.
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),

      // Customises the appearance of filled buttons.
      filledButtonTheme: FilledButtonThemeData(
        // Defines the style of filled buttons.
        style: FilledButton.styleFrom(

          // Gives buttons rounded corners.
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),

          // Sets the space inside the buttons.
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),

      // Gives checkboxes softly rounded corners.
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),

      // Customises the appearance of SnackBars.
      snackBarTheme: SnackBarThemeData(
        // Makes SnackBars float above the bottom of the screen.
        behavior: SnackBarBehavior.floating,

        // Gives SnackBars rounded corners.
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}