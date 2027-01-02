import 'package:material_ui/material_ui.dart';
import 'package:soft_tiles/game/tile.dart';
import 'package:soft_tiles/ui/tile_view.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soft Tiles',
      home: Scaffold(
        body: Center(child: TileView(tile: Tile(0, 0, 0, 'A'))),
      ),
    );
  }
}
