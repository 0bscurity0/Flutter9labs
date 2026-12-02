import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab4_magic_8_ball/main.dart';

void main() {
  testWidgets('Hien thi tieu de va qua cau Magic 8 Ball', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Ask Me Anything'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(TextButton), findsOneWidget);

    await tester.tap(find.byType(TextButton));
    await tester.pump();

    expect(find.byType(Image), findsOneWidget);
  });
}
