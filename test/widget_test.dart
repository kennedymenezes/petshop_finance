import 'package:flutter_test/flutter_test.dart';
import 'package:petshop_finance/app.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Ola, Kennedy!'), findsOneWidget);
  });
}
