# Lab 1 - I Am Rich (`lab1_i_am_rich`)

## Mục tiêu Lab
Làm quen cấu trúc project Flutter cơ bản, khai báo tài nguyên ảnh (`assets`) trong `pubspec.yaml`, và dựng giao diện đơn giản sử dụng Material 3 gồm `MaterialApp`, `Scaffold`, `AppBar` và hiển thị hình ảnh từ local asset.

## Cấu trúc thư mục
```text
lab1_i_am_rich/
├── images/
│   └── diamond.png        # Ảnh kim cương hiển thị ở giữa màn hình
├── lib/
│   └── main.dart          # Mã nguồn chính của ứng dụng
├── test/
│   └── widget_test.dart   # Widget test cơ bản cho giao diện
├── pubspec.yaml           # Khai báo dependencies (cupertino_icons) và assets
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget chính
- `MaterialApp`: Widget gốc cấu hình ứng dụng, bật Material 3 (`useMaterial3: true`) và `ThemeData`.
- `Scaffold`: Khung bố cục chuẩn cho màn hình gồm thanh tiêu đề (`appBar`) và phần nội dung (`body`).
- `AppBar`: Hiển thị tiêu đề `"I Am Rich"` căn giữa với nền màu cam (`Colors.orange`).
- `Center`: Căn giữa widget con theo cả chiều ngang và chiều dọc.
- `Image.asset`: Tải và hiển thị ảnh `images/diamond.png` đã khai báo trong `pubspec.yaml`.

## Cách chạy trên điện thoại thật
1. Cắm điện thoại Android qua cáp USB và bật **USB Debugging**.
2. Kiểm tra ID thiết bị:
   ```powershell
   flutter devices
   ```
3. Chạy ứng dụng lên điện thoại:
   ```powershell
   flutter run -d <device_id>
   ```
