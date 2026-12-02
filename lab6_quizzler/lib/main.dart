import 'package:material_ui/material_ui.dart';

import 'quiz_brain.dart';

void main() {
  // Điểm khởi chạy ứng dụng đố vui Đúng/Sai Quizzler
  runApp(const MyApp());
}

/// Widget gốc cấu hình MaterialApp với Material 3
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quizzler',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

/// Màn hình chính dùng StatefulWidget để cập nhật câu hỏi và dãy điểm scoreKeeper
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // Đối tượng quản lý bộ câu hỏi
  final QuizBrain _quizBrain = QuizBrain();

  // Danh sách các Icon check (xanh) / close (đỏ) hiển thị ở dưới cùng
  final List<Icon> _scoreKeeper = [];

  /// Kiểm tra đáp án người dùng chọn, cập nhật scoreKeeper và chuyển câu / hiện thông báo kết thúc
  Future<void> _checkAnswer(bool userPickedAnswer) async {
    final bool correctAnswer = _quizBrain.getCorrectAnswer();
    final bool isLastQuestion = _quizBrain.isFinished();

    // Cập nhật giao diện để thêm biểu tượng đúng/sai vào scoreKeeper
    setState(() {
      if (userPickedAnswer == correctAnswer) {
        _scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
      } else {
        _scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
      }

      if (!isLastQuestion) {
        _quizBrain.nextQuestion();
      }
    });

    // Nếu đã trả lời xong câu cuối, hiển thị AlertDialog chờ người dùng xác nhận rồi mới reset
    if (isLastQuestion) {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: const Text('Hoàn thành!'),
            content: const Text(
              'Bạn đã trả lời hết tất cả câu hỏi. Nhấn "Chơi lại" để bắt đầu lại từ đầu.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Chơi lại'),
              ),
            ],
          );
        },
      );

      // Kiểm tra mounted sau lệnh await trước khi gọi setState
      if (!mounted) return;
      setState(() {
        _quizBrain.reset();
        _scoreKeeper.clear();
      });
    }
  }

  /// Tạo nút trả lời Đúng hoặc Sai dùng chung để tránh lặp code
  Widget _buildAnswerButton({
    required String label,
    required Color color,
    required bool answerValue,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: TextButton(
          onPressed: () => _checkAnswer(answerValue),
          style: TextButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Vùng hiển thị nội dung câu hỏi cỡ chữ lớn ở phía trên
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Text(
                _quizBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ),
        // Hai nút Đúng (xanh lá) và Sai (đỏ)
        _buildAnswerButton(
          label: 'Đúng',
          color: Colors.green,
          answerValue: true,
        ),
        _buildAnswerButton(
          label: 'Sai',
          color: Colors.red,
          answerValue: false,
        ),
        // Hàng icon theo dõi kết quả trả lời ở dưới cùng
        SizedBox(
          height: 36,
          child: Row(children: _scoreKeeper),
        ),
      ],
    );
  }
}
