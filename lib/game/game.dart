import 'tile.dart';

class Game {
  final List<Tile> tiles;
  Tile? selected;
  final List<(Tile, Tile)> history = [];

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
      history.add((first, tile));
      return;
    }

    selected = tile;
  }

  void undo() {
    if (history.isEmpty) return;

    final (a, b) = history.removeLast();

    a.removed = false;
    b.removed = false;
    selected = null;
  }

  bool get isWon => tiles.every((tile) => tile.removed);

  (Tile, Tile)? findMove() {
    final free = freeTiles(tiles);

    for (var i = 0; i < free.length; i++) {
      for (var j = i + 1; j < free.length; j++) {
        if (!free[i].removed && !free[j].removed) return (free[i], free[j]);
      }
    }

    return null;
  }

  bool get isStuck => !isWon && findMove() == null;
}
