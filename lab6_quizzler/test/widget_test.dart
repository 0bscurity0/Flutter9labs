import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab6_quizzler/main.dart';

void main() {
  testWidgets('Tra loi het 10 cau hoi va reset sau AlertDialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.widgetWithText(TextButton, 'Đúng'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Sai'), findsOneWidget);

    // Trả lời 10 câu hỏi
    for (int i = 0; i < 10; i++) {
      await tester.tap(find.widgetWithText(TextButton, 'Đúng'));
      await tester.pumpAndSettle();
    }

    // Hiện AlertDialog kết thúc
    expect(find.text('Hoàn thành!'), findsOneWidget);

    // Nhấn Chơi lại để reset
    await tester.tap(find.widgetWithText(TextButton, 'Chơi lại'));
    await tester.pumpAndSettle();

    expect(find.text('Hoàn thành!'), findsNothing);
    expect(find.byIcon(Icons.check), findsNothing);
    expect(find.byIcon(Icons.close), findsNothing);
  });
}
