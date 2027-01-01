import 'tile.dart';

class Game {
  final List<Tile> tiles;
  Tile? selected;

  Game(this.tiles);

  void tap(Tile tile) {
    if (tile.removed || !isFree(tile, tiles)) return;
    if (tile == selected) {
      selected = null;
      return;
    }
    selected = tile;
  }
}
