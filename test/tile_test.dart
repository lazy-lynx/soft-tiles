import 'package:flutter_test/flutter_test.dart';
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
}
