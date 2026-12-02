# Lab 7 - Destini (`lab7_destini`)

## Mục tiêu Lab
Xây dựng ứng dụng kể chuyện tương tác rẽ nhánh (Choose Your Own Adventure) chủ đề "đi nhờ xe" gồm 6 đoạn truyện và 3 kết thúc khác nhau; thực hành tách lớp mô hình (`Story`), lớp quản lý trạng thái kịch bản (`StoryBrain`), đặt ảnh nền toàn màn hình và ẩn/hiện widget động bằng `Visibility`.

## Cấu trúc thư mục
```text
lab7_destini/
├── images/
│   └── background.png     # Ảnh nền đường đêm mưa toàn màn hình
├── lib/
│   ├── main.dart          # Giao diện chính StoryPage và điều hướng lựa chọn
│   ├── story.dart         # Lớp Story(storyTitle, choice1, choice2, nextStory1, nextStory2)
│   └── story_brain.dart   # Lớp StoryBrain quản lý 6 đoạn truyện và 3 kết thúc
├── test/
│   └── widget_test.dart   # Widget test kiểm tra rẽ nhánh, Visibility và nút "Bắt đầu lại"
├── pubspec.yaml           # Khai báo thư mục images/
└── README.md              # Hướng dẫn và mô tả lab
```

## Các Widget & Lớp chính
- `Story` ([story.dart](lib/story.dart)): Lưu nội dung đoạn truyện (`storyTitle`), nhãn 2 lựa chọn (`choice1`, `choice2`) và chỉ số đoạn tiếp theo (`nextStory1`, `nextStory2`).
- `StoryBrain` ([story_brain.dart](lib/story_brain.dart)): Chứa `_storyData`, `_storyNumber` và các phương thức `getStory()`, `getChoice1()`, `getChoice2()`, `nextStory(int choice)`, `restart()`, `buttonShouldBeVisible()`.
- `Container` + `DecorationImage`: Hiển thị hình nền `images/background.png` phủ kín màn hình (`BoxFit.cover`).
- `TextButton` đỏ (`choice1`) & xanh (`choice2`): Xử lý chọn nhánh và cập nhật qua `setState()`.
- `Visibility`: Ẩn nút 2 khi đến đoạn kết (`buttonShouldBeVisible() == false`), đồng thời nút 1 đổi thành `"Bắt đầu lại"`.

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
