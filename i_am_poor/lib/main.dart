import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: const Text('Day 1: Images'),
        ),
        body: const Column(
          children: [
            // Top half: bird image bundled in the app (images/ folder).
            Expanded(
              child: Image(
                image: AssetImage('images/poor.png'),
              ),
            ),
            // Bottom half: cat image
            Expanded(
              child: Image(
                image: NetworkImage(
                  'https://cdn.pixabay.com/photo/2017/07/22/18/25/cat-2529563_960_720.jpg',
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
