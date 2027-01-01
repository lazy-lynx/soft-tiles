import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:soft_tiles/game/generator.dart';
import 'package:soft_tiles/game/layout.dart';
import 'package:soft_tiles/game/tile.dart';

void main() {
  test('generated levels can be solved', () {
    for (var seed = 0; seed < 100; seed++) {
      final tiles = generate(smallPyramid, ['A', 'B', 'C', 'D'], Random(seed));

      expect(tiles.length, smallPyramid.length);

      for (var i = 0; i < tiles.length; i += 2) {
        final a = tiles[i];
        final b = tiles[i + 1];

        expect(canMatch(a, b, tiles), true);
        a.removed = true;
        b.removed = true;
      }

      expect(tiles.every((tile) => tile.removed), true);
    }
  });
}
