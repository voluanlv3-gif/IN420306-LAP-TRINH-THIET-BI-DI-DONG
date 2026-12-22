import 'package:flutter_test/flutter_test.dart';
import 'package:bt6/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab6App());
    expect(find.byType(Lab6App), findsOneWidget);
  });
}
