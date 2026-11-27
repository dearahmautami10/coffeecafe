import 'package:flutter_test/flutter_test.dart';
import 'package:coffee_cafe/main.dart';

void main() {
  testWidgets('CoffeeCafe loads single screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CoffeeCafeApp());
    expect(find.text('CoffeeCafe'), findsOneWidget);
  });
}
