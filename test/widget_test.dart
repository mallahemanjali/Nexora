import 'package:flutter_test/flutter_test.dart';
import 'package:nexora/main.dart';

void main() {
  testWidgets('App launches and displays NEXORA home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const NexoraApp());
    expect(find.text('NEXORA'), findsOneWidget);
    expect(find.text('All Products'), findsOneWidget);
  });
}
