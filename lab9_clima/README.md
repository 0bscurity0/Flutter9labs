# Lab 9 - Clima Weather App (`lab9_clima`)

## Mục tiêu Lab
Xây dựng ứng dụng xem thời tiết gọi API thực tế từ OpenWeatherMap (`https://api.openweathermap.org/data/2.5/weather`, `units=metric`), sử dụng `geolocator` để lấy tọa độ GPS (fallback sang `"Hanoi"` khi bị từ chối quyền hoặc lỗi), `http` để gọi mạng bất đồng bộ (`async/await`), parse JSON đầy đủ và xử lý lỗi mạng / `"city not found"` bằng `SnackBar`.

## Cấu trúc thư mục
```text
lab9_clima/
├── android/app/src/main/
│   └── AndroidManifest.xml         # Khai báo quyền INTERNET, ACCESS_FINE_LOCATION, ACCESS_COARSE_LOCATION
├── lib/
│   ├── screens/
│   │   ├── loading_screen.dart     # Màn hình chờ dùng flutter_spinkit khi tải GPS/thời tiết ban đầu
│   │   └── location_screen.dart    # Giao diện "Weather App", tìm thành phố và lưới thông số
│   ├── services/
│   │   ├── location.dart           # Xin quyền và lấy tọa độ GPS bằng geolocator
│   │   ├── networking.dart         # Gọi HTTP GET, xử lý lỗi mạng & mã lỗi 404/401
│   │   └── weather_model.dart      # Parse JSON thành WeatherData, gọi API theo GPS hoặc tên thành phố
│   ├── secrets.dart                # Chứa kOpenWeatherApiKey (đã đưa vào .gitignore)
│   ├── secrets.dart.example        # File mẫu cấu hình API key
│   └── main.dart                   # Điểm khởi chạy và theme Material 3
├── test/
│   └── widget_test.dart            # Unit test parse JSON & widget test giao diện LocationScreen
├── pubspec.yaml                    # Khai báo http, geolocator, flutter_spinkit
└── README.md                       # Hướng dẫn và mô tả lab
```

## Các Widget & Thành phần chính
- `LoadingScreen` ([loading_screen.dart](lib/screens/loading_screen.dart)): Dùng `SpinKitDoubleBounce`, lấy thời tiết theo GPS (hoặc `"Hanoi"`) rồi chuyển sang `LocationScreen` qua `Navigator.pushReplacement`.
- `LocationScreen` ([location_screen.dart](lib/screens/location_screen.dart)):
  - `AppBar` tiêu đề `"Weather App"` kèm nút làm mới theo GPS.
  - `TextField` + nút `Search` tìm thời tiết theo tên thành phố.
  - Hiển thị tên thành phố + quốc gia, icon thời tiết đổi theo `conditionId`, nhiệt độ lớn, mô tả + `feels_like`.
  - Lưới `GridView.count` (2×2) hiển thị `Humidity`, `Wind Speed`, `Min Temp`, `Max Temp`.
  - `SnackBar` thông báo lỗi mạng hoặc `"city not found"`.
- `Location`, `NetworkHelper`, `WeatherModel` & `WeatherData` trong `lib/services/`.

## Cấu hình API key trước khi chạy
1. Mở [lib/secrets.dart](lib/secrets.dart) (hoặc sao chép từ [lib/secrets.dart.example](lib/secrets.dart.example)).
2. Thay `'YOUR_OPENWEATHERMAP_API_KEY'` bằng API key OpenWeatherMap thật của bạn.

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
