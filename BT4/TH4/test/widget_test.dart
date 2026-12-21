import 'package:flutter_test/flutter_test.dart';
import 'package:th4/main.dart';

void main() {
  testWidgets('App loads login screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab4App());
    expect(find.text('Đăng nhập'), findsOneWidget);
  });
}
