import 'package:material_ui/material_ui.dart';

import '../game/tile.dart';

const double tileWidth = 48;
const double tileHeight = 64;

class TileView extends StatelessWidget {
  final Tile tile;

  const TileView({super.key, required this.tile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tileWidth,
      height: tileHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.amber,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(tile.face, style: const TextStyle(fontSize: 24)),
    );
  }
}
