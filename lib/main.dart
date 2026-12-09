import 'package:material_ui/material_ui.dart';
import 'pages/home_page.dart';
import 'theme/app_theme.dart';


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
      theme: AppTheme.light,
      

      // Displays the HomePage when the app starts.
      home: const HomePage(),
    );
  }
}