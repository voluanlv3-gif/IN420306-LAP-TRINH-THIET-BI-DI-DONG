import 'package:flutter_test/flutter_test.dart';
import 'package:bt5/main.dart';

void main() {
  testWidgets('Lab5App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab5App());
    expect(find.text('Quản lý Người dùng (SQLite)'), findsOneWidget);
  });
}
