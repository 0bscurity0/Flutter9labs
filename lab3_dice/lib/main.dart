import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  // Điểm khởi chạy ứng dụng tung xúc xắc
  runApp(const MyApp());
}

/// Widget gốc cấu hình MaterialApp với Material 3
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dice',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const DicePage(),
    );
  }
}

/// Màn hình chính dùng StatefulWidget vì số trên 2 viên xúc xắc thay đổi khi nhấn
class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  // Bộ sinh số ngẫu nhiên từ thư viện chuẩn dart:math
  final Random _random = Random();

  // Trạng thái mặc định của 2 viên xúc xắc (giá trị từ 1 đến 6)
  int _leftDiceNumber = 1;
  int _rightDiceNumber = 1;

  /// Hàm tung lại cả hai viên xúc xắc ngẫu nhiên từ 1 đến 6 và gọi setState để vẽ lại UI
  void _rollDice() {
    setState(() {
      // nextInt(6) trả về 0..5 nên cộng 1 để được 1..6
      _leftDiceNumber = _random.nextInt(6) + 1;
      _rightDiceNumber = _random.nextInt(6) + 1;
    });
  }

  /// Widget dùng chung để hiển thị mỗi viên xúc xắc trong Row + Expanded
  Widget _buildDiceButton(int diceNumber) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(12),
        // InkWell cho phép chạm trực tiếp vào ảnh xúc xắc với hiệu ứng gợn sóng
        child: InkWell(
          onTap: _rollDice,
          borderRadius: BorderRadius.circular(16),
          child: Image.asset('assets/dice$diceNumber.png'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade700,
      appBar: AppBar(
        title: const Text(
          'Dice',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.red.shade900,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Row đặt hai viên xúc xắc nằm ngang cạnh nhau, Expanded chia đều chiều rộng
            Row(
              children: [
                _buildDiceButton(_leftDiceNumber),
                _buildDiceButton(_rightDiceNumber),
              ],
            ),
            const SizedBox(height: 28),
            // Nút bấm Lắc cũng gọi cùng hàm _rollDice để tung lại xúc xắc
            ElevatedButton(
              onPressed: _rollDice,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.red.shade900,
                padding: const EdgeInsets.symmetric(
                  horizontal: 36,
                  vertical: 14,
                ),
              ),
              child: const Text(
                'Lắc',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
