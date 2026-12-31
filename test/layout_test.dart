import 'package:flutter_test/flutter_test.dart';
import 'package:soft_tiles/game/layout.dart';

void main() {
  test('small pyramid has 14 positions', () {
    expect(smallPyramid.length, 14);
    expect(smallPyramid.length.isEven, true);
  });

  test('positions do not overlap', () {
    for (var i = 0; i < smallPyramid.length; i++) {
      for (var j = i + 1; j < smallPyramid.length; j++) {
        final a = smallPyramid[i];
        final b = smallPyramid[j];

        final sameLayer = a.layer == b.layer;
        final sameRow = (a.y - b.y).abs() < 2;
        final sameColumn = (a.x - b.x).abs() < 2;

        expect(sameLayer && sameRow && sameColumn, false);
      }
    }
  });
}
