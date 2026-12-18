import 'package:material_ui/material_ui.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Staggered View'),
        ),
        body: const SoundGrid(),
      ),
    );
  }
}

class SoundGrid extends StatefulWidget {
  const SoundGrid({super.key});

  @override
  State<SoundGrid> createState() => _SoundGridState();
}

class _SoundGridState extends State<SoundGrid> {
  // One player for the whole screen, so every tile controls the same sound.
  final player = AudioPlayer();

  void toggleSound() {
    if (player.state == PlayerState.playing) {
      player.stop();
    } else {
      player.play(AssetSource('alarm.wav'));
    }
  }

  @override
  void dispose() {
    player.dispose(); // free the player when the screen closes
    super.dispose();
  }

  // Makes one tile. width and height are in grid cells (the grid is 4 cells wide).
  StaggeredGridTile buildTile({
    required int width,
    required int height,
    required Color color,
    required String label,
  }) {
    return StaggeredGridTile.count(
      crossAxisCellCount: width,
      mainAxisCellCount: height,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: const RoundedRectangleBorder(), // square corners
        ),
        onPressed: () {
          toggleSound();
        },
        child: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Scrolls if the screen is too short to show the whole grid.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(4.0),
      child: StaggeredGrid.count(
        crossAxisCount: 4,
        mainAxisSpacing: 4.0,
        crossAxisSpacing: 4.0,
        children: [
          buildTile(width: 2, height: 2, color: Colors.teal, label: 'Play0'),
          buildTile(width: 2, height: 1, color: Colors.greenAccent, label: 'Play1'),
          buildTile(width: 1, height: 1, color: Colors.redAccent, label: 'Play2'),
          buildTile(width: 1, height: 1, color: Colors.black, label: 'Play3'),
          buildTile(width: 4, height: 2, color: Colors.grey, label: 'Play4'),
          buildTile(width: 2, height: 2, color: Colors.teal, label: 'Play5'),
          buildTile(width: 2, height: 1, color: Colors.green, label: 'Play6'),
          buildTile(width: 1, height: 1, color: Colors.red, label: 'Play7'),
          buildTile(width: 1, height: 1, color: Colors.blue, label: 'Play8'),
        ],
      ),
    );
  }
}
