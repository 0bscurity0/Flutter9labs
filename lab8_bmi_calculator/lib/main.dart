import 'package:material_ui/material_ui.dart';

import 'screens/input_page.dart';

void main() {
  // Điểm khởi chạy ứng dụng tính chỉ số BMI
  runApp(const BMICalculator());
}

/// Widget gốc cấu hình theme tối Material 3 cho toàn bộ ứng dụng
class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0E21),
          foregroundColor: Colors.white,
        ),
      ),
      home: const InputPage(),
    );
  }
}
