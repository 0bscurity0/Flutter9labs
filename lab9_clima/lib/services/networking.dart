import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

/// Ngoại lệ riêng để hiển thị thông báo lỗi thân thiện lên SnackBar
class WeatherException implements Exception {
  const WeatherException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Lớp gọi HTTP GET và phân tích dữ liệu JSON từ OpenWeatherMap
class NetworkHelper {
  const NetworkHelper(this.url);

  final Uri url;

  /// Gửi yêu cầu GET bất đồng bộ và xử lý các trường hợp lỗi mạng / không tìm thấy thành phố
  Future<Map<String, dynamic>> getData() async {
    try {
      final http.Response response = await http
          .get(url)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else if (response.statusCode == 404) {
        throw const WeatherException(
          'Không tìm thấy thành phố (city not found).',
        );
      } else if (response.statusCode == 401) {
        throw const WeatherException(
          'API key không hợp lệ. Vui lòng kiểm tra lib/secrets.dart.',
        );
      } else {
        throw WeatherException(
          'Lỗi máy chủ thời tiết (mã ${response.statusCode}).',
        );
      }
    } on WeatherException {
      rethrow;
    } on TimeoutException {
      throw const WeatherException(
        'Kết nối quá thời gian chờ. Vui lòng thử lại.',
      );
    } on http.ClientException {
      throw const WeatherException(
        'Lỗi kết nối mạng. Vui lòng kiểm tra Internet.',
      );
    } catch (_) {
      throw const WeatherException(
        'Không thể kết nối tới máy chủ thời tiết.',
      );
    }
  }
}
