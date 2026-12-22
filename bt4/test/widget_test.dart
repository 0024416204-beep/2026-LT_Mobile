import 'package:flutter_test/flutter_test.dart';
import 'package:bt4/main.dart';

void main() {
  testWidgets('Lab4App renders LoginScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab4App());

    expect(find.text('Đăng nhập (POST)'), findsOneWidget);
  });
}