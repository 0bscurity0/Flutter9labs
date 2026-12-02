import 'package:material_ui/material_ui.dart';

import '../secrets.dart';
import 'location.dart';
import 'networking.dart';

/// Mô hình dữ liệu thời tiết sau khi parse JSON từ OpenWeatherMap
class WeatherData {
  const WeatherData({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.tempMin,
    required this.tempMax,
    required this.conditionId,
    required this.iconCode,
  });

  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final String description;
  final int humidity;
  final double windSpeed;
  final double tempMin;
  final double tempMax;
  final int conditionId;
  final String iconCode;

  /// Parse JSON trả về từ endpoint /data/2.5/weather
  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> main = json['main'] as Map<String, dynamic>;
    final Map<String, dynamic> wind = json['wind'] as Map<String, dynamic>;
    final Map<String, dynamic> sys = json['sys'] as Map<String, dynamic>;
    final List<dynamic> weatherList = json['weather'] as List<dynamic>;
    final Map<String, dynamic> weather =
        weatherList.first as Map<String, dynamic>;

    return WeatherData(
      cityName: json['name'] as String? ?? '',
      country: sys['country'] as String? ?? '',
      temperature: (main['temp'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      description: weather['description'] as String? ?? '',
      humidity: (main['humidity'] as num).toInt(),
      windSpeed: (wind['speed'] as num).toDouble(),
      tempMin: (main['temp_min'] as num).toDouble(),
      tempMax: (main['temp_max'] as num).toDouble(),
      conditionId: (weather['id'] as num).toInt(),
      iconCode: weather['icon'] as String? ?? '',
    );
  }
}

/// Lớp nghiệp vụ gọi API thời tiết theo GPS (fallback về Hanoi) hoặc theo tên thành phố
class WeatherModel {
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';
  static const String fallbackCity = 'Hanoi';

  /// Lấy thời tiết theo vị trí GPS; nếu từ chối quyền hoặc lỗi GPS thì tự động fallback sang Hanoi
  Future<WeatherData> getLocationWeather() async {
    final Location location = Location();
    final bool hasLocation = await location.getCurrentLocation();

    if (hasLocation &&
        location.latitude != null &&
        location.longitude != null) {
      final Uri url = Uri.parse(
        '$_baseUrl?lat=${location.latitude}&lon=${location.longitude}'
        '&appid=$kOpenWeatherApiKey&units=metric',
      );
      final Map<String, dynamic> data = await NetworkHelper(url).getData();
      return WeatherData.fromJson(data);
    }

    return getCityWeather(fallbackCity);
  }

  /// Lấy thời tiết theo tên thành phố với đơn vị độ C (units=metric)
  Future<WeatherData> getCityWeather(String cityName) async {
    final String trimmed = cityName.trim();
    if (trimmed.isEmpty) {
      throw const WeatherException('Vui lòng nhập tên thành phố.');
    }

    final Uri url = Uri.parse(
      '$_baseUrl?q=${Uri.encodeComponent(trimmed)}'
      '&appid=$kOpenWeatherApiKey&units=metric',
    );
    final Map<String, dynamic> data = await NetworkHelper(url).getData();
    return WeatherData.fromJson(data);
  }

  /// Ánh xạ mã điều kiện thời tiết OpenWeatherMap sang biểu tượng Material tương ứng
  IconData getWeatherIcon(int condition) {
    if (condition < 300) {
      return Icons.thunderstorm;
    } else if (condition < 400) {
      return Icons.grain;
    } else if (condition < 600) {
      return Icons.umbrella;
    } else if (condition < 700) {
      return Icons.ac_unit;
    } else if (condition < 800) {
      return Icons.foggy;
    } else if (condition == 800) {
      return Icons.wb_sunny;
    } else {
      return Icons.cloud;
    }
  }
}
