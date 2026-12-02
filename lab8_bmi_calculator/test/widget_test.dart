import 'package:flutter_test/flutter_test.dart';

import 'package:lab8_bmi_calculator/main.dart';

void main() {
  testWidgets('Tinh BMI, dieu huong sang ResultsPage va quay lai', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BMICalculator());

    expect(find.text('CALCULATE'), findsOneWidget);
    expect(find.text('170'), findsOneWidget);

    // Nhấn CALCULATE để chuyển sang ResultsPage
    await tester.tap(find.text('CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.text('Your Result'), findsOneWidget);
    expect(find.text('20.8'), findsOneWidget);
    expect(find.text('NORMAL'), findsOneWidget);

    // Nhấn RE-CALCULATE để pop về InputPage
    await tester.tap(find.text('RE-CALCULATE'));
    await tester.pumpAndSettle();

    expect(find.text('CALCULATE'), findsOneWidget);
  });
}
