import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // Điểm khởi chạy ứng dụng đàn Xylophone
  runApp(const MyApp());
}

/// Widget gốc cấu hình MaterialApp với Material 3
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Xylophone',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const XylophonePage(),
    );
  }
}

/// Màn hình chính hiển thị 7 phím đàn tương ứng 7 nốt nhạc Đô - Rê - Mi - Fa - Sol - La - Si
class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  // Danh sách 7 màu phím đàn theo thứ tự từ nốt 1 đến nốt 7
  static const List<Color> _keyColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.teal,
    Colors.blue,
    Colors.purple,
  ];

  // Đối tượng AudioPlayer dùng chung để phát âm thanh từ thư mục assets/
  final AudioPlayer _player = AudioPlayer();

  /// Phát file âm thanh note$noteNumber.wav bất đồng bộ (async/await) khi bấm phím
  Future<void> playSound(int noteNumber) async {
    await _player.stop();
    await _player.play(AssetSource('note$noteNumber.wav'));
  }

  @override
  void dispose() {
    // Giải phóng tài nguyên trình phát âm thanh khi màn hình bị huỷ
    _player.dispose();
    super.dispose();
  }

  /// Tạo một phím đàn Expanded chứa TextButton bo tròn với màu và số nốt tương ứng
  Widget _buildKey({required Color color, required int noteNumber}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: TextButton(
          onPressed: () => playSound(noteNumber),
          style: TextButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const SizedBox.shrink(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nền màu đen làm nổi bật 7 phím đàn màu sắc
      backgroundColor: Colors.black,
      body: SafeArea(
        // Column gồm 7 phím Expanded chia đều chiều cao màn hình
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < _keyColors.length; i++)
              _buildKey(color: _keyColors[i], noteNumber: i + 1),
          ],
        ),
      ),
    );
  }
}
