import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab01/main.dart';

void main() {
  testWidgets('100 euros donnent 340.000 dinars', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), '100');
    await tester.tap(find.text('Euro ➡️ Dinar'));
    await tester.tap(find.text('CONVERTIR'));
    await tester.pump();

    expect(find.text('Le résultat est 340.000 dinars !'), findsOneWidget);
  });
}
