import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab5_xylophone/main.dart';

void main() {
  testWidgets('Hien thi du 7 phim dan Xylophone', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(Expanded), findsNWidgets(7));
    expect(find.byType(TextButton), findsNWidgets(7));
  });
}
