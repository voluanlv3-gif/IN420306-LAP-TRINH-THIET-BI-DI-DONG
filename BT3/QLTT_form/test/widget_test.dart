import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:qltt_form/controllers/container_dimension_controller.dart';
import 'package:qltt_form/main.dart';

void main() {
  testWidgets('Lab3App widget test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ContainerDimensionController(),
        child: const Lab3App(),
      ),
    );

    expect(find.text('Page 1 - Trang khởi đầu'), findsOneWidget);
  });
}