import 'dart:math';

import 'layout.dart';
import 'tile.dart';

List<Tile>? tryGenerate(
  List<Position> layout,
  List<String> faces,
  Random random,
) {
  final board = [for (final p in layout) Tile(p.x, p.y, p.layer, '')];
  final result = <Tile>[];

  while (result.length < layout.length) {
    final free = freeTiles(board);

    if (free.length < 2) return null;

    free.shuffle(random);
    final a = free[0];
    final b = free[1];
    final face = faces[random.nextInt(faces.length)];

    result.add(Tile(a.x, a.y, a.layer, face));
    result.add(Tile(b.x, b.y, b.layer, face));
    a.removed = true;
    b.removed = true;
  }

  return result;
}

List<Tile> generate(List<Position> layout, List<String> faces, Random random) {
  for (var attempt = 0; attempt < 1000; attempt++) {
    final tiles = tryGenerate(layout, faces, random);
    if (tiles != null) return tiles;
  }

  throw StateError('Could not generate a solvable level');
}
