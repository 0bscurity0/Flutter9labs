# Lab 2 - Mi Card (`lab2_mi_card`)

## Mục tiêu Lab
Thực hành xây dựng giao diện danh thiếp cá nhân (Business Card) với bố cục `SafeArea`, `Column`, `CircleAvatar`, `Divider`, `Card` kết hợp `ListTile`, đồng thời biết cách khai báo thủ công ảnh (`images/`) và font chữ tuỳ chỉnh (`fonts/`) trong `pubspec.yaml` mà không dùng thêm package ngoài.

## Cấu trúc thư mục
```text
lab2_mi_card/
├── fonts/
│   ├── SegoeScript.ttf    # Font chữ viết tay dùng cho tên
│   └── SegoeUI.ttf        # Font chữ sans-serif dùng cho nghề nghiệp và thẻ liên hệ
├── images/
│   └── avatar.png         # Ảnh đại diện hiển thị trong CircleAvatar
├── lib/
│   └── main.dart          # Mã nguồn chính của ứng dụng Mi Card
├── test/
│   └── widget_test.dart   # Widget test kiểm tra hiển thị các thành phần chính
├── pubspec.yaml           # Khai báo assets và custom fonts
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget chính
- `SafeArea`: Giữ nội dung không bị che khuất bởi thanh trạng thái hoặc tai thỏ màn hình.
- `Column`: Sắp xếp ảnh đại diện, tên, nghề nghiệp, đường phân cách và 2 thẻ liên hệ theo chiều dọc, căn giữa (`MainAxisAlignment.center`).
- `CircleAvatar`: Hiển thị ảnh đại diện hình tròn từ `AssetImage('images/avatar.png')`.
- `Text` với `fontFamily` & `letterSpacing`: Hiển thị tên bằng font `SegoeScript` và dòng `"FLUTTER DEVELOPER"` in hoa giãn chữ bằng font `SegoeUI`.
- `Divider`: Đường kẻ ngang phân cách phần thông tin cá nhân và các thẻ liên hệ.
- `Card` + `ListTile`: Tạo hai thẻ bo góc hiển thị số điện thoại (`Icons.phone`) và email (`Icons.email`).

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
