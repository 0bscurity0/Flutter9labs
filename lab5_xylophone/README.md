# Lab 5 - Xylophone (`lab5_xylophone`)

## Mục tiêu Lab
Thực hành cài đặt và sử dụng thư viện ngoài (`audioplayers`) để phát âm thanh từ `assets/`, xây dựng giao diện 7 phím đàn chia đều màn hình với `SafeArea`, `Column`, `Expanded` và `TextButton` bo góc, đồng thời xử lý bất đồng bộ bằng `async/await`.

## Cấu trúc thư mục
```text
lab5_xylophone/
├── assets/
│   ├── note1.wav          # Nốt Đô (C4 - 261.63 Hz)
│   ├── note2.wav          # Nốt Rê (D4 - 293.66 Hz)
│   ├── note3.wav          # Nốt Mi (E4 - 329.63 Hz)
│   ├── note4.wav          # Nốt Fa (F4 - 349.23 Hz)
│   ├── note5.wav          # Nốt Sol (G4 - 392.00 Hz)
│   ├── note6.wav          # Nốt La (A4 - 440.00 Hz)
│   └── note7.wav          # Nốt Si (B4 - 493.88 Hz)
├── lib/
│   └── main.dart          # Mã nguồn chính của ứng dụng Xylophone
├── test/
│   └── widget_test.dart   # Widget test kiểm tra hiển thị đủ 7 phím đàn
├── pubspec.yaml           # Khai báo package audioplayers và thư mục assets/
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget & Thành phần chính
- `SafeArea`: Giữ 7 phím đàn nằm trong vùng hiển thị an toàn của màn hình.
- `Column` + 7 `Expanded`: Sắp xếp 7 phím theo chiều dọc và chia đều chiều cao màn hình.
- `TextButton`: Mỗi phím có một màu riêng (`Colors.red`, `Colors.orange`, `Colors.yellow`, `Colors.green`, `Colors.teal`, `Colors.blue`, `Colors.purple`) và bo góc bằng `RoundedRectangleBorder`.
- `AudioPlayer` & `AssetSource('note$noteNumber.wav')`: Phát âm thanh tương ứng qua hàm `playSound(int noteNumber)` dùng `async/await` và giải phóng tài nguyên trong `dispose()`.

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
