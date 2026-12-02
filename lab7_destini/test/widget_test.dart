import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab7_destini/main.dart';

void main() {
  testWidgets('Dieu huong truyen va an nut 2 khi den ket thuc', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Ban đầu có 2 nút lựa chọn
    expect(find.byType(TextButton), findsNWidgets(2));

    // Chọn choice 2 (đoạn 0 -> đoạn 1), rồi chọn choice 2 (đoạn 1 -> đoạn 3 kết thúc 1)
    await tester.tap(find.byType(TextButton).last);
    await tester.pump();
    await tester.tap(find.byType(TextButton).last);
    await tester.pump();

    // Khi đến kết thúc: nút 2 bị ẩn bởi Visibility, nút 1 thành "Bắt đầu lại"
    expect(find.text('Bắt đầu lại'), findsOneWidget);
    expect(find.byType(TextButton), findsOneWidget);

    // Nhấn "Bắt đầu lại" để quay về đoạn mở đầu
    await tester.tap(find.text('Bắt đầu lại'));
    await tester.pump();
    expect(find.byType(TextButton), findsNWidgets(2));
  });
}
