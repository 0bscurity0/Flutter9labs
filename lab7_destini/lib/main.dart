import 'package:material_ui/material_ui.dart';

import 'story_brain.dart';

void main() {
  // Điểm khởi chạy ứng dụng kể chuyện tương tác Destini
  runApp(const MyApp());
}

/// Widget gốc cấu hình MaterialApp với Material 3
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Destini',
      theme: ThemeData.dark(useMaterial3: true),
      home: const StoryPage(),
    );
  }
}

/// Màn hình truyện dùng StatefulWidget để chuyển đoạn và ẩn/hiện nút theo lựa chọn
class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  // Đối tượng quản lý kịch bản và trạng thái nhánh truyện
  final StoryBrain _storyBrain = StoryBrain();

  /// Cập nhật nhánh truyện theo nút người dùng vừa bấm và vẽ lại UI bằng setState
  void _selectChoice(int choice) {
    setState(() {
      _storyBrain.nextStory(choice);
    });
  }

  /// Tạo nút lựa chọn dùng chung cho cả choice1 (đỏ) và choice2 (xanh)
  /// Đặt Expanded làm con trực tiếp của Column, bọc Visibility ở bên trong
  Widget _buildChoiceButton({
    required String text,
    required Color color,
    required int choiceNumber,
    bool visible = true,
  }) {
    return Expanded(
      flex: 2,
      child: Visibility(
        visible: visible,
        child: TextButton(
          onPressed: () => _selectChoice(choiceNumber),
          style: TextButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Hình nền toàn màn hình lấy từ images/background.png
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 18),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Khung văn bản nội dung truyện nằm phía trên
              Expanded(
                flex: 12,
                child: Center(
                  child: Text(
                    _storyBrain.getStory(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      height: 1.45,
                      shadows: [
                        Shadow(
                          color: Colors.black87,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Nút lựa chọn 1 (màu đỏ), đổi thành "Bắt đầu lại" ở đoạn kết
              _buildChoiceButton(
                text: _storyBrain.getChoice1(),
                color: Colors.red,
                choiceNumber: 1,
              ),
              const SizedBox(height: 16),
              // Dùng Visibility để ẩn nút 2 (màu xanh) khi đến đoạn kết
              _buildChoiceButton(
                text: _storyBrain.getChoice2(),
                color: Colors.blue,
                choiceNumber: 2,
                visible: _storyBrain.buttonShouldBeVisible(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
