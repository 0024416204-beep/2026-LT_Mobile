import 'package:flutter_test/flutter_test.dart';
import 'package:bt3/main.dart';

void main() {
  testWidgets('Lab3App renders Page 1', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab3App());

    expect(find.text('Page 1 - Provider & Routes'), findsOneWidget);
    expect(find.text('Cập nhật'), findsOneWidget);
  });
}