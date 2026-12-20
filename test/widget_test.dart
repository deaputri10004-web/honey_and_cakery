import 'package:flutter_test/flutter_test.dart';
import 'package:honey_and_cakery/main.dart';

void main() {
  testWidgets('Honey and Cakery app test', (WidgetTester tester) async {
    await tester.pumpWidget(const HoneyCakeryApp());

    expect(find.text('Honey & Cakery'), findsOneWidget);
    expect(find.text('Our Categories'), findsOneWidget);
  });
}