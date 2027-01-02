import 'package:flutter_test/flutter_test.dart';

import 'package:soft_tiles/main.dart';

void main() {
  testWidgets('shows a tile with its letter', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('A'), findsOneWidget);
  });
}
