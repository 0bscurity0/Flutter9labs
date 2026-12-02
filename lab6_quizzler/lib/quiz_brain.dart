import 'question.dart';

/// Lớp quản lý danh sách câu hỏi và vị trí câu hỏi hiện tại (đóng gói dữ liệu)
class QuizBrain {
  int _questionNumber = 0;

  final List<Question> _questionBank = const [
    Question('Mặt Trời mọc ở hướng Đông và lặn ở hướng Tây.', true),
    Question('Một năm nhuận có 365 ngày.', false),
    Question('Flutter sử dụng ngôn ngữ lập trình Dart.', true),
    Question('Trái Đất là hành tinh lớn nhất trong Hệ Mặt Trời.', false),
    Question('Nước sôi ở nhiệt độ 100 độ C tại áp suất khí quyển chuẩn.', true),
    Question('Cá voi là một loài cá sống dưới nước.', false),
    Question('Việt Nam nằm ở khu vực Đông Nam Á.', true),
    Question('Widget StatelessWidget có thể tự gọi setState để đổi giao diện.', false),
    Question('Âm thanh truyền trong nước nhanh hơn trong không khí.', true),
    Question('Số nguyên tố nhỏ nhất là số 1.', false),
  ];

  /// Lấy nội dung câu hỏi hiện tại
  String getQuestionText() {
    return _questionBank[_questionNumber].text;
  }

  /// Lấy đáp án đúng (true/false) của câu hỏi hiện tại
  bool getCorrectAnswer() {
    return _questionBank[_questionNumber].answer;
  }

  /// Chuyển sang câu hỏi tiếp theo nếu chưa đến câu cuối
  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }

  /// Kiểm tra xem đã đến câu hỏi cuối cùng hay chưa
  bool isFinished() {
    return _questionNumber >= _questionBank.length - 1;
  }

  /// Đặt lại chỉ số câu hỏi về câu đầu tiên
  void reset() {
    _questionNumber = 0;
  }
}
