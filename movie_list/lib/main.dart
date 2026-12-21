import 'package:material_ui/material_ui.dart';
import 'package:movie_list/constants.dart';
import 'package:movie_list/screens/movie_list_page.dart';

void main() {
  runApp(const MovieListApp());
}

class MovieListApp extends StatelessWidget {
  const MovieListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kAppColour),
      ),
      home: const MovieListPage(),
    );
  }
}
