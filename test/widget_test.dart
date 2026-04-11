import 'package:flutter_test/flutter_test.dart';

import 'package:pitaya_menu/main.dart';

void main() {
  testWidgets('renders PITAYA menu sections', (WidgetTester tester) async {
    await tester.pumpWidget(const PitayaMenuApp());

    expect(find.text('Menu thaï moderne · street-food chic · Oran'), findsOneWidget);
    expect(find.text('NOUILLES'), findsOneWidget);
    expect(find.text('RIZ THAÏ'), findsOneWidget);
    expect(find.text('LE SPÉCIAL'), findsOneWidget);
    expect(find.text('Bon appétit !'), findsOneWidget);
  });
}
