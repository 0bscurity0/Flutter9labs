# 9 Labs Flutter - Lập Trình Di Động

Bộ 9 bài thực hành (Lab 1 – Lab 9) môn Lập trình di động bằng Flutter (Null Safety, Material 3), hỗ trợ chạy trên điện thoại Android thật qua USB và trình duyệt Edge (Web).

## Yêu cầu chuẩn bị
- Kiểm tra thiết bị đang kết nối: `flutter devices`
- Riêng **Lab 9 (`lab9_clima`)**: sao chép `lab9_clima/lib/secrets.dart.example` thành `lab9_clima/lib/secrets.dart` và điền API key OpenWeatherMap trước khi chạy.

---

## Danh sách 9 Lab

### 1. Lab 1: I Am Rich (`lab1_i_am_rich`)
Ứng dụng Flutter cơ bản với `MaterialApp`, `Scaffold`, `AppBar` tiêu đề `"I Am Rich"` nền cam và ảnh kim cương `images/diamond.png` căn giữa.  
Giúp làm quen cấu trúc project Flutter, `cupertino_icons` và cách khai báo tài nguyên ảnh trong `pubspec.yaml`.
```powershell
cd lab1_i_am_rich
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 2. Lab 2: MiCard (`lab2_mi_card`)
Danh thiếp cá nhân trên nền cam đậm dùng `SafeArea`, `Column`, `CircleAvatar`, `Divider` và hai `Card` bo góc chứa `ListTile` (điện thoại, email).  
Thực hành nhúng ảnh từ `images/` và khai báo thủ công font chữ tuỳ chỉnh (`.ttf`) trong `pubspec.yaml` không dùng package ngoài.
```powershell
cd lab2_mi_card
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 3. Lab 3: Dice (`lab3_dice`)
Ứng dụng tung 2 viên xúc xắc nằm cạnh nhau (`Row` + `Expanded`) sử dụng `StatefulWidget` và ảnh `assets/dice1.png` ... `dice6.png`.  
Khi chạm vào xúc xắc hoặc bấm nút `"Lắc"`, giá trị được random từ `1–6` bằng `dart:math` và cập nhật giao diện qua `setState()`.
```powershell
cd lab3_dice
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 4. Lab 4: Magic 8 Ball (`lab4_magic_8_ball`)
Ứng dụng quả cầu tiên tri với `AppBar` `"Ask Me Anything"` và nút hình quả cầu đặt chính giữa màn hình.  
Mỗi lần người dùng bấm, `dart:math` chọn ngẫu nhiên 1 trong 5 ảnh `images/ball1..ball5.png` và cập nhật qua `setState()`.
```powershell
cd lab4_magic_8_ball
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 5. Lab 5: Xylophone (`lab5_xylophone`)
Mô phỏng đàn 7 phím màu sắc trên nền đen dùng `SafeArea`, `Column` với 7 `Expanded` và các `TextButton` bo góc.  
Tích hợp package `audioplayers` cùng hàm `playSound(int noteNumber)` phát 7 file WAV (Đô–Si) trong `assets/`.
```powershell
cd lab5_xylophone
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 6. Lab 6: Quizzler (`lab6_quizzler`)
Trò chơi câu đố Đúng/Sai tiếng Việt (10 câu) tách lớp `Question(text, answer)` và `QuizBrain` theo hướng đối tượng.  
Hiển thị 2 nút `"Đúng"` / `"Sai"`, thanh biểu tượng `scoreKeeper` ở dưới cùng và `AlertDialog` thông báo trước khi reset.
```powershell
cd lab6_quizzler
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 7. Lab 7: Destini (`lab7_destini`)
Ứng dụng kể chuyện tương tác rẽ nhánh chủ đề "đi nhờ xe" gồm 6 đoạn và 3 kết thúc, tách lớp `Story` và `StoryBrain`.  
Hiển thị hình nền `images/background.png`, hai nút lựa chọn đỏ/xanh và dùng `Visibility` ẩn nút 2 khi tới đoạn kết.
```powershell
cd lab7_destini
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 8. Lab 8: BMI Calculator (`lab8_bmi_calculator`)
Ứng dụng tính chỉ số BMI giao diện Dark Theme tách module `screens/`, `components/`, `constants.dart` và `calculator_brain.dart`.  
Hỗ trợ chọn giới tính, kéo `Slider` chiều cao (`120–220 cm`), chỉnh cân nặng/tuổi và điều hướng sang `ResultsPage` bằng `Navigator.push`/`pop`.
```powershell
cd lab8_bmi_calculator
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```

### 9. Lab 9: Clima Weather App (`lab9_clima`)
Ứng dụng thời tiết gọi OpenWeatherMap API (`/data/2.5/weather`, `units=metric`) bằng `http`, lấy GPS qua `geolocator` (fallback sang `"Hanoi"`).  
Parse JSON hiển thị nhiệt độ, `feels_like`, mô tả, icon thời tiết, lưới `Humidity / Wind Speed / Min Temp / Max Temp` và báo lỗi bằng `SnackBar`.
```powershell
cd lab9_clima
flutter run -d <device_id>   # Hoặc: flutter run -d edge
```
