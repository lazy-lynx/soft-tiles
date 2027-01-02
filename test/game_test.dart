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

  test('tapping a matching pair removes it', () {
    final a1 = Tile(0, 0, 0, 'A');
    final b = Tile(2, 0, 0, 'B');
    final a2 = Tile(4, 0, 0, 'A');
    final game = Game([a1, b, a2]);

    game.tap(a1);
    game.tap(a2);

    expect(a1.removed, true);
    expect(a2.removed, true);
    expect(b.removed, false);
    expect(game.selected, null);
  });

  test('undo restores the last pair', () {
    final a1 = Tile(0, 0, 0, 'A');
    final a2 = Tile(2, 0, 0, 'A');
    final game = Game([a1, a2]);

    game.undo();

    expect(game.history.isEmpty, true);

    game.tap(a1);
    game.tap(a2);

    expect(game.history.length, 1);

    game.undo();

    expect(a1.removed, false);
    expect(a2.removed, false);

    expect(game.history.isEmpty, true);
  });

  test('game is won when all tiles are removed', () {
    final a1 = Tile(0, 0, 0, 'A');
    final a2 = Tile(2, 0, 0, 'A');
    final game = Game([a1, a2]);

    expect(game.isWon, false);
    expect(game.isStuck, false);

    game.tap(a1);
    game.tap(a2);

    expect(game.isWon, true);
    expect(game.isStuck, false);
  });

  test('game is stuck when free tiles do not match', () {
    final a = Tile(0, 0, 0, 'A');
    final b = Tile(2, 0, 0, 'B');
    final game = Game([a, b]);

    expect(game.findMove(), null);
    expect(game.isStuck, true);
  });

  test('game is stuck when a tile covers its match', () {
    final bottom = Tile(0, 0, 0, 'A');
    final top = Tile(0, 0, 1, 'A');
    final game = Game([bottom, top]);

    expect(game.findMove(), null);
    expect(game.isWon, false);
    expect(game.isStuck, true);
  });
}
