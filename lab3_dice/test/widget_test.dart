import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab3_dice/main.dart';

void main() {
  testWidgets('Hien thi 2 xuc xac va nut Lac', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Dice'), findsOneWidget);
    expect(find.byType(Image), findsNWidgets(2));
    expect(find.widgetWithText(ElevatedButton, 'Lắc'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Lắc'));
    await tester.pump();

    expect(find.byType(Image), findsNWidgets(2));
  });
}
