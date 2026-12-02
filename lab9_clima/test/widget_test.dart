import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab9_clima/screens/location_screen.dart';
import 'package:lab9_clima/services/weather_model.dart';

void main() {
  test('Parse JSON OpenWeatherMap sang WeatherData', () {
    final Map<String, dynamic> sampleJson = {
      'name': 'Hanoi',
      'sys': {'country': 'VN'},
      'main': {
        'temp': 28.4,
        'feels_like': 30.1,
        'humidity': 75,
        'temp_min': 26.0,
        'temp_max': 31.0,
      },
      'wind': {'speed': 3.5},
      'weather': [
        {'id': 800, 'description': 'clear sky', 'icon': '01d'},
      ],
    };

    final WeatherData data = WeatherData.fromJson(sampleJson);
    expect(data.cityName, 'Hanoi');
    expect(data.country, 'VN');
    expect(data.temperature, 28.4);
    expect(data.feelsLike, 30.1);
    expect(data.humidity, 75);
    expect(data.windSpeed, 3.5);
    expect(data.tempMin, 26.0);
    expect(data.tempMax, 31.0);
  });

  testWidgets('Hien thi Weather App va luoi thong tin thoi tiet', (
    WidgetTester tester,
  ) async {
    const WeatherData mockWeather = WeatherData(
      cityName: 'Hanoi',
      country: 'VN',
      temperature: 28,
      feelsLike: 30,
      description: 'clear sky',
      humidity: 75,
      windSpeed: 3.5,
      tempMin: 26,
      tempMax: 31,
      conditionId: 800,
      iconCode: '01d',
    );

    await tester.pumpWidget(
      const MaterialApp(home: LocationScreen(initialWeather: mockWeather)),
    );

    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('Hanoi, VN'), findsOneWidget);
    expect(find.text('28°C'), findsOneWidget);
    expect(find.text('Humidity'), findsOneWidget);
    expect(find.text('Wind Speed'), findsOneWidget);
    expect(find.text('Min Temp'), findsOneWidget);
    expect(find.text('Max Temp'), findsOneWidget);
  });
}
