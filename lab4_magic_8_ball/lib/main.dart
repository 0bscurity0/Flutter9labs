import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  // Điểm khởi chạy ứng dụng Magic 8 Ball
  runApp(const MyApp());
}

/// Widget gốc cấu hình MaterialApp với Material 3
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ask Me Anything',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const Magic8BallPage(),
    );
  }
}

/// Màn hình chính dùng StatefulWidget để thay đổi ảnh quả cầu khi người dùng bấm
class Magic8BallPage extends StatefulWidget {
  const Magic8BallPage({super.key});

  @override
  State<Magic8BallPage> createState() => _Magic8BallPageState();
}

class _Magic8BallPageState extends State<Magic8BallPage> {
  // Bộ sinh số ngẫu nhiên từ thư viện chuẩn dart:math
  final Random _random = Random();

  // Chỉ số ảnh quả cầu hiện tại (từ 1 đến 5 tương ứng ball1..ball5.png)
  int _ballNumber = 1;

  /// Sinh ngẫu nhiên chỉ số 1..5 và gọi setState để hiển thị câu trả lời mới
  void _askBall() {
    setState(() {
      // nextInt(5) trả về 0..4 nên cộng 1 để lấy 1..5
      _ballNumber = _random.nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade600,
      appBar: AppBar(
        title: const Text(
          'Ask Me Anything',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.blue.shade900,
        centerTitle: true,
      ),
      body: Center(
        // TextButton biến ảnh quả cầu ở giữa thành nút bấm tương tác được
        child: TextButton(
          onPressed: _askBall,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.all(24),
            shape: const CircleBorder(),
          ),
          child: Image.asset(
            'images/ball$_ballNumber.png',
            width: 300,
            height: 300,
          ),
        ),
      ),
    );
  }
}
