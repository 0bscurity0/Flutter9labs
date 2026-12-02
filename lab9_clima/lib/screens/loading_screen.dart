import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:material_ui/material_ui.dart';

import '../services/networking.dart';
import '../services/weather_model.dart';
import 'location_screen.dart';

/// Màn hình chờ khi mở app: lấy vị trí GPS (hoặc fallback Hanoi) rồi chuyển sang LocationScreen
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final WeatherModel _weatherModel = WeatherModel();

  @override
  void initState() {
    super.initState();
    _loadInitialWeather();
  }

  /// Gọi API thời tiết bất đồng bộ và điều hướng thay thế sang LocationScreen
  Future<void> _loadInitialWeather() async {
    WeatherData? weather;
    String? errorMessage;

    try {
      weather = await _weatherModel.getLocationWeather();
    } on WeatherException catch (e) {
      errorMessage = e.message;
    } catch (_) {
      errorMessage = 'Không thể tải dữ liệu thời tiết.';
    }

    // Kiểm tra mounted sau lệnh await trước khi dùng Navigator với context
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => LocationScreen(
          initialWeather: weather,
          initialError: errorMessage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SpinKitDoubleBounce(color: Colors.lightBlueAccent, size: 72.0),
            SizedBox(height: 16),
            Text('Đang tải dữ liệu thời tiết...', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
