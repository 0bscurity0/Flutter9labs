import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab2_mi_card/main.dart';

void main() {
  testWidgets('Hien thi thong tin danh thiep Mi Card', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Tran Ngoc Duong'), findsOneWidget);
    expect(find.text('4TH YEAR STUDENT AT VKU'), findsOneWidget);
    expect(find.text('duongtn.23it@vku.udn.vn'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.byType(Divider), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(2));
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
  });
}
