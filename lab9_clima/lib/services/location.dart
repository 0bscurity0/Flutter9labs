import 'package:geolocator/geolocator.dart';

/// Lớp lấy tọa độ GPS hiện tại của thiết bị thông qua package geolocator
class Location {
  double? latitude;
  double? longitude;

  /// Xin quyền vị trí và lấy tọa độ GPS; trả về true nếu thành công, false nếu bị từ chối hoặc lỗi
  Future<bool> getCurrentLocation() async {
    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return false;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return false;
      }

      // Lấy vị trí với độ chính xác thấp để tiết kiệm pin và phản hồi nhanh
      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 10),
        ),
      );

      latitude = position.latitude;
      longitude = position.longitude;
      return true;
    } catch (_) {
      return false;
    }
  }
}
