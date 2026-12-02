# Lab 8 - BMI Calculator (`lab8_bmi_calculator`)

## Mục tiêu Lab
Xây dựng ứng dụng tính chỉ số BMI hoàn chỉnh với giao diện Dark Theme tuỳ chỉnh, tách module rõ ràng theo màn hình (`screens/`) và thành phần giao diện tái sử dụng (`components/`), sử dụng `SliderTheme`, `Navigator.push` / `Navigator.pop` để truyền kết quả giữa các màn hình.

## Cấu trúc thư mục
```text
lab8_bmi_calculator/
├── lib/
│   ├── components/
│   │   ├── bottom_button.dart     # Nút lớn ở đáy màn hình (CALCULATE / RE-CALCULATE)
│   │   ├── icon_content.dart      # Nội dung biểu tượng + nhãn cho thẻ giới tính
│   │   ├── reusable_card.dart     # Thẻ giao diện bo góc dùng lại
│   │   └── round_icon_button.dart # Nút tròn +/- dùng RawMaterialButton
│   ├── screens/
│   │   ├── input_page.dart        # Màn hình nhập giới tính, chiều cao, cân nặng, tuổi
│   │   └── results_page.dart      # Màn hình hiển thị kết quả BMI và lời khuyên
│   ├── calculator_brain.dart      # Công thức tính BMI, phân loại và lời khuyên
│   ├── constants.dart             # Hằng số màu sắc và TextStyle dùng chung
│   └── main.dart                  # Điểm khởi chạy và cấu hình theme tối Material 3
├── test/
│   └── widget_test.dart           # Widget test kiểm tra tính BMI và Navigator push/pop
├── pubspec.yaml                   # Cấu hình project Flutter
└── README.md                      # Hướng dẫn và mô tả lab
```

## Các Widget & Lớp chính
- `InputPage` ([input_page.dart](lib/screens/input_page.dart)): Chọn giới tính Male/Female (thẻ sáng lên khi chọn), thanh trượt `Slider` trong `SliderTheme` (120–220 cm), tăng giảm cân nặng và tuổi bằng `RoundIconButton`, điều hướng bằng `Navigator.push`.
- `ResultsPage` ([results_page.dart](lib/screens/results_page.dart)): Nhận `bmiResult`, `resultText`, `interpretation` và quay lại bằng `Navigator.pop`.
- `CalculatorBrain` ([calculator_brain.dart](lib/calculator_brain.dart)): Tính `BMI = weight / (height/100)^2` làm tròn 1 chữ số thập phân, phân loại `Underweight` (< 18.5), `Normal`, `Overweight` (>= 25) kèm lời khuyên.
- `ReusableCard`, `IconContent`, `RoundIconButton`, `BottomButton`: Các widget tái sử dụng trong `lib/components/`.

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
