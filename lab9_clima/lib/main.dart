import 'package:material_ui/material_ui.dart';

import 'screens/loading_screen.dart';

void main() {
  // Điểm khởi chạy ứng dụng thời tiết Clima
  runApp(const ClimaApp());
}

/// Widget gốc cấu hình theme tối Material 3 cho ứng dụng thời tiết
class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
        ),
      ),
      home: const LoadingScreen(),
    );
  }
}
