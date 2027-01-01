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

    final first = selected;
    if (first != null && canMatch(first, tile, tiles)) {
      first.removed = true;
      tile.removed = true;
      selected = null;
      return;
    }

    selected = tile;
  }
}
