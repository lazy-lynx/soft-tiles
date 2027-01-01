import 'package:flutter_test/flutter_test.dart';
import 'package:soft_tiles/game/game.dart';
import 'package:soft_tiles/game/tile.dart';

void main() {
  test('tap selects and deselects free tiles', () {
    final a = Tile(0, 0, 0, 'A');
    final b = Tile(2, 0, 0, 'B');
    final c = Tile(4, 0, 0, 'C');
    final game = Game([a, b, c]);

    game.tap(b);
    expect(game.selected, null);

    game.tap(a);
    expect(game.selected, a);

    game.tap(c);
    expect(game.selected, c);

    game.tap(c);
    expect(game.selected, null);
  });
}
