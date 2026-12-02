# Lab 6 - Quizzler (`lab6_quizzler`)

## Mục tiêu Lab
Thực hành lập trình hướng đối tượng (OOP) trong Dart bằng cách tách lớp dữ liệu (`Question`) và lớp quản lý logic/đóng gói (`QuizBrain`), kết hợp `StatefulWidget`, `setState()`, `Expanded` theo tỷ lệ `flex`, danh sách biểu tượng trạng thái `scoreKeeper` và `AlertDialog` thông báo kết thúc trước khi reset.

## Cấu trúc thư mục
```text
lab6_quizzler/
├── lib/
│   ├── main.dart          # Giao diện chính và xử lý tương tác QuizPage
│   ├── question.dart      # Lớp mô hình Question(text, answer)
│   └── quiz_brain.dart    # Lớp QuizBrain quản lý 10 câu hỏi Đúng/Sai
├── test/
│   └── widget_test.dart   # Widget test trả lời đủ 10 câu và kiểm tra reset
├── pubspec.yaml           # Cấu hình project Flutter
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget & Lớp chính
- `Question(text, answer)` ([question.dart](lib/question.dart)): Lưu nội dung câu hỏi (`String text`) và đáp án (`bool answer`).
- `QuizBrain` ([quiz_brain.dart](lib/quiz_brain.dart)): Chứa danh sách 10 câu hỏi tiếng Việt cùng các phương thức `getQuestionText()`, `getCorrectAnswer()`, `nextQuestion()`, `isFinished()`, `reset()`.
- `QuizPage` (`StatefulWidget` trong [main.dart](lib/main.dart)):
  - `Expanded(flex: 5)` hiển thị câu hỏi cỡ chữ lớn trên nền tối (`Colors.grey.shade900`).
  - Hai nút `TextButton`: `"Đúng"` (`Colors.green`) và `"Sai"` (`Colors.red`).
  - `Row` `scoreKeeper` hiển thị `Icon(Icons.check, color: Colors.green)` hoặc `Icon(Icons.close, color: Colors.red)`.
  - `AlertDialog` thông báo kết thúc trước khi reset câu hỏi và xoá `scoreKeeper`.

## Cách chạy trên điện thoại thật
1. Kết nối điện thoại Android qua USB và bật **USB Debugging**.
2. Kiểm tra ID thiết bị:
   ```powershell
   flutter devices
   ```
3. Chạy ứng dụng lên điện thoại:
   ```powershell
   flutter run -d <device_id>
   ```
