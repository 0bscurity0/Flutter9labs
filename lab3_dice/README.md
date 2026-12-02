# Lab 3 - Dice (`lab3_dice`)

## Mục tiêu Lab
Thực hành làm việc với `StatefulWidget`, quản lý trạng thái bằng `setState()`, bố trí giao diện chia đều theo chiều ngang với `Row` và `Expanded`, tạo số ngẫu nhiên bằng `dart:math` (`Random`), và xử lý sự kiện nhấn người dùng.

## Cấu trúc thư mục
```text
lab3_dice/
├── assets/
│   ├── dice1.png          # Ảnh mặt xúc xắc 1 chấm
│   ├── dice2.png          # Ảnh mặt xúc xắc 2 chấm
│   ├── dice3.png          # Ảnh mặt xúc xắc 3 chấm
│   ├── dice4.png          # Ảnh mặt xúc xắc 4 chấm
│   ├── dice5.png          # Ảnh mặt xúc xắc 5 chấm
│   └── dice6.png          # Ảnh mặt xúc xắc 6 chấm
├── lib/
│   └── main.dart          # Mã nguồn chính của ứng dụng Dice
├── test/
│   └── widget_test.dart   # Widget test kiểm tra giao diện và nút Lắc
├── pubspec.yaml           # Khai báo thư mục assets/
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget chính
- `StatefulWidget` (`DicePage` + `_DicePageState`): Lưu trữ trạng thái giá trị của hai viên xúc xắc (`_leftDiceNumber`, `_rightDiceNumber`) và gọi `setState()` để cập nhật giao diện khi tung.
- `AppBar`: Thanh tiêu đề `"Dice"`.
- `Row` + `Expanded`: Đặt hai viên xúc xắc nằm cạnh nhau và chia đều chiều rộng màn hình.
- `InkWell` + `Image.asset`: Hiển thị ảnh `assets/dice1.png` ... `dice6.png` và cho phép chạm trực tiếp vào xúc xắc để tung lại.
- `ElevatedButton`: Nút `"Lắc"` kích hoạt hàm ngẫu nhiên `Random().nextInt(6) + 1`.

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
