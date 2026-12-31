typedef Position = ({int x, int y, int layer});

final List<Position> smallPyramid = [
  for (final y in [0, 2, 4])
    for (final x in [0, 2, 4, 6]) (x: x, y: y, layer: 0),

  for (final x in [2, 4]) (x: x, y: 2, layer: 1),
];
