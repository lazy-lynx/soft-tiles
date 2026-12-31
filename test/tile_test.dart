import 'package:flutter_test/flutter_test.dart';
import 'package:soft_tiles/game/layout.dart';
import 'package:soft_tiles/game/tile.dart';

void main() {
  test('middle tile is blocked until a neighbor is removed', () {
    final a = Tile(0, 0, 0, 'A');
    final b = Tile(2, 0, 0, 'B');
    final c = Tile(4, 0, 0, 'C');
    final tiles = [a, b, c];

    expect(isFree(a, tiles), true);
    expect(isFree(b, tiles), false);
    expect(isFree(c, tiles), true);

    a.removed = true;
    expect(isFree(b, tiles), true);
  });

  test('tiles in another row do not block', () {
    final b = Tile(2, 0, 0, 'B');
    final all = [Tile(0, 2, 0, 'A'), b, Tile(4, 2, 0, 'A')];

    expect(isFree(b, all), true);
  });

  test('half-row shifted tiles block', () {
    final b = Tile(2, 0, 0, 'B');
    final all = [Tile(0, 1, 0, 'A'), b, Tile(4, 1, 0, 'A')];

    expect(isFree(b, all), false);
  });

  test('tile is blocked by a tile on top', () {
    final bottom = Tile(0, 0, 0, 'A');
    final top = Tile(1, 1, 1, 'B');
    final all = [bottom, top];

    expect(isFree(bottom, all), false);
    expect(isFree(top, all), true);

    top.removed = true;
    expect(isFree(bottom, all), true);
  });

  test('side tiles on another layer do not block', () {
    final b = Tile(2, 0, 0, 'B');
    final all = [Tile(0, 0, 1, 'A'), b, Tile(4, 0, 1, 'A')];

    expect(isFree(b, all), true);
  });

  test('can match tiles', () {
    final b1 = Tile(2, 0, 0, 'B');
    final b2 = Tile(4, 0, 0, 'B');
    final b3 = Tile(4, 0, 1, 'B');
    final b4 = Tile(5, 0, 1, 'B');
    final b5 = Tile(8, 0, 0, 'A');
    final b6 = Tile(12, 0, 0, 'B');

    final tiles = [b1, b2, b3, b4, b5, b6];

    expect(canMatch(b1, b1, tiles), false);
    expect(canMatch(b1, b2, tiles), false);
    expect(canMatch(b2, b3, tiles), false);
    expect(canMatch(b2, b4, tiles), false);
    expect(canMatch(b2, b5, tiles), false);
    expect(canMatch(b1, b6, tiles), true);
    expect(canMatch(b1, b5, tiles), false);

    b1.removed = true;
    expect(canMatch(b1, b6, tiles), false);
  });

  test('free tiles on small pyramid', () {
    final tiles = [for (final p in smallPyramid) Tile(p.x, p.y, p.layer, '')];

    expect(freeTiles(tiles).length, 8);
  });
}
