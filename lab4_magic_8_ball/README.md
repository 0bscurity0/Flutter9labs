# Lab 4 - Magic 8 Ball (`lab4_magic_8_ball`)

## Mục tiêu Lab
Củng cố kiến thức về `StatefulWidget`, cập nhật trạng thái giao diện bằng `setState()`, sinh số ngẫu nhiên bằng `dart:math` (`Random`), và biến hình ảnh asset thành nút tương tác.

## Cấu trúc thư mục
```text
lab4_magic_8_ball/
├── images/
│   ├── ball1.png          # Quả cầu với câu trả lời "YES"
│   ├── ball2.png          # Quả cầu với câu trả lời "NO"
│   ├── ball3.png          # Quả cầu với câu trả lời "ASK AGAIN LATER"
│   ├── ball4.png          # Quả cầu với câu trả lời "THE ANSWER IS YES"
│   └── ball5.png          # Quả cầu với câu trả lời "I HAVE NO IDEA"
├── lib/
│   └── main.dart          # Mã nguồn chính của ứng dụng Magic 8 Ball
├── test/
│   └── widget_test.dart   # Widget test kiểm tra tiêu đề và nút quả cầu
├── pubspec.yaml           # Khai báo thư mục images/
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget chính
- `StatefulWidget` (`Magic8BallPage` + `_Magic8BallPageState`): Lưu biến `_ballNumber` (1–5) và gọi `setState()` khi bấm quả cầu.
- `AppBar`: Hiển thị tiêu đề `"Ask Me Anything"`.
- `Center`: Căn giữa quả cầu trong màn hình.
- `TextButton` + `Image.asset`: Hiển thị ảnh `images/ball$_ballNumber.png` và bắt sự kiện `onPressed` để random câu trả lời mới qua `Random().nextInt(5) + 1`.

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
