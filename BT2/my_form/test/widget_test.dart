import 'package:flutter_test/flutter_test.dart';
import 'package:my_form/main.dart';

void main() {
  testWidgets('Lab2App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Lab2App());

    // Verify that student name and bottom navigation are present.
    expect(find.text('Nguyễn Văn A'), findsOneWidget);
    expect(find.text('Trang chủ'), findsOneWidget);
  });
}
