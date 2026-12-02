import 'package:material_ui/material_ui.dart';

import '../services/networking.dart';
import '../services/weather_model.dart';

/// Màn hình chính hiển thị thông tin thời tiết và thanh tìm kiếm theo tên thành phố
class LocationScreen extends StatefulWidget {
  const LocationScreen({
    super.key,
    this.initialWeather,
    this.initialError,
  });

  final WeatherData? initialWeather;
  final String? initialError;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final WeatherModel _weatherModel = WeatherModel();
  final TextEditingController _cityController = TextEditingController();

  WeatherData? _weather;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _weather = widget.initialWeather;

    // Nếu màn hình loading gặp lỗi (mạng / API key), hiện SnackBar sau khi dựng xong frame đầu
    if (widget.initialError != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _showError(widget.initialError!);
        }
      });
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  /// Hiển thị thông báo lỗi mạng hoặc "city not found" bằng SnackBar
  void _showError(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red.shade700,
        ),
      );
  }

  /// Tìm thời tiết theo tên thành phố người dùng nhập
  Future<void> _searchCity() async {
    final String city = _cityController.text.trim();
    if (city.isEmpty) {
      _showError('Vui lòng nhập tên thành phố cần tìm.');
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    try {
      final WeatherData result = await _weatherModel.getCityWeather(city);
      if (!mounted) return;
      setState(() => _weather = result);
    } on WeatherException catch (e) {
      if (!mounted) return;
      _showError(e.message);
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Tải lại thời tiết theo vị trí GPS hiện tại (fallback về Hanoi nếu lỗi)
  Future<void> _refreshLocationWeather() async {
    setState(() => _isLoading = true);
    try {
      final WeatherData result = await _weatherModel.getLocationWeather();
      if (!mounted) return;
      setState(() => _weather = result);
    } on WeatherException catch (e) {
      if (!mounted) return;
      _showError(e.message);
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Thẻ hiển thị từng chỉ số trong lưới Humidity / Wind Speed / Min Temp / Max Temp
  Widget _buildMetricCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.lightBlueAccent, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final WeatherData? data = _weather;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _isLoading ? null : _refreshLocationWeather,
            icon: const Icon(Icons.my_location),
            tooltip: 'Vị trí hiện tại',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Thanh nhập tên thành phố kèm nút Search
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _cityController,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _searchCity(),
                      decoration: InputDecoration(
                        hintText: 'Nhập tên thành phố (vd: Hanoi, Da Nang)',
                        filled: true,
                        fillColor: const Color(0xFF1E293B),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: _isLoading ? null : _searchCity,
                    icon: const Icon(Icons.search),
                    label: const Text('Search'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
              if (_isLoading) ...[
                const SizedBox(height: 16),
                const LinearProgressIndicator(),
              ],
              const SizedBox(height: 24),
              if (data == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Text(
                    'Chưa có dữ liệu thời tiết.\nHãy kiểm tra API key trong lib/secrets.dart và thử tìm thành phố.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                )
              else ...[
                // Tên thành phố và mã quốc gia
                Text(
                  data.country.isNotEmpty
                      ? '${data.cityName}, ${data.country}'
                      : data.cityName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                // Icon thời tiết thay đổi theo conditionId
                Icon(
                  _weatherModel.getWeatherIcon(data.conditionId),
                  size: 88,
                  color: Colors.amberAccent,
                ),
                const SizedBox(height: 8),
                // Nhiệt độ lớn
                Text(
                  '${data.temperature.round()}°C',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                // Mô tả thời tiết và cảm giác thực tế (feels_like)
                Text(
                  '${data.description} • Feels like ${data.feelsLike.round()}°C',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 24),
                // Lưới 2x2 hiển thị Humidity / Wind Speed / Min Temp / Max Temp
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.35,
                  children: [
                    _buildMetricCard(
                      icon: Icons.water_drop,
                      label: 'Humidity',
                      value: '${data.humidity}%',
                    ),
                    _buildMetricCard(
                      icon: Icons.air,
                      label: 'Wind Speed',
                      value: '${data.windSpeed.toStringAsFixed(1)} m/s',
                    ),
                    _buildMetricCard(
                      icon: Icons.thermostat,
                      label: 'Min Temp',
                      value: '${data.tempMin.round()}°C',
                    ),
                    _buildMetricCard(
                      icon: Icons.device_thermostat,
                      label: 'Max Temp',
                      value: '${data.tempMax.round()}°C',
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
