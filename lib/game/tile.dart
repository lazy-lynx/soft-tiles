class Tile {
  final int x, y, layer;
  final String face;
  bool removed = false;

  Tile(this.x, this.y, this.layer, this.face);
}

bool isFree(Tile tile, List<Tile> tiles) {
  bool leftBlocked = false;
  bool rightBlocked = false;
  bool topBlocked = false;

  for (final item in tiles) {
    if (item.removed || tile == item) continue;

    final sameLayer = item.layer == tile.layer;
    final sameRow = (item.y - tile.y).abs() < 2;
    final sameColumn = (item.x - tile.x).abs() < 2;

    if (sameLayer && sameRow) {
      if (item.x == tile.x - 2) leftBlocked = true;
      if (item.x == tile.x + 2) rightBlocked = true;
    }

    if (item.layer > tile.layer && sameRow && sameColumn) {
      topBlocked = true;
    }
  }

  return !topBlocked && (!leftBlocked || !rightBlocked);
}

bool canMatch(Tile tile1, Tile tile2, List<Tile> tiles) {
  if (tile1 == tile2 || tile1.removed || tile2.removed) return false;

  return tile1.face == tile2.face &&
      isFree(tile1, tiles) &&
      isFree(tile2, tiles);
}

List<Tile> freeTiles(List<Tile> tiles) {
  return tiles.where((tile) => !tile.removed && isFree(tile, tiles)).toList();
}
