import 'package:material_ui/material_ui.dart';
import 'package:age_calculator/constants.dart';
import 'package:age_calculator/screens/input_page.dart';

void main() {
  runApp(const AgeCalculatorApp());
}

class AgeCalculatorApp extends StatelessWidget {
  const AgeCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // One dark theme for the whole app.
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kBackgroundColour,
        appBarTheme: const AppBarTheme(
          backgroundColor: kAppBarColour,
          titleTextStyle: kAppBarTextStyle,
        ),
      ),
      home: const InputPage(),
    );
  }
}
