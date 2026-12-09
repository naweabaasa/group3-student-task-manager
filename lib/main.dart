import 'package:flutter/material.dart';
import 'pages/home_page.dart';

// This is where the application starts.
void main() {
  runApp(const StudyNestApp());
}

// This class creates the main application.
class StudyNestApp extends StatelessWidget {
  const StudyNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Sets the name of our application.
      title: 'StudyNest',

      // Removes the debug banner from the screen.
      debugShowCheckedModeBanner: false,

      // Sets the general colours and design of the app.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3F51B5),
        ),
      ),

      // Displays the HomePage when the app starts.
      home: const HomePage(),
    );
  }
}