import 'dart:math';

/// Lớp tính toán chỉ số BMI, phân loại thể trạng và đưa ra lời khuyên
class CalculatorBrain {
  CalculatorBrain({required this.height, required this.weight});

  final int height;
  final int weight;

  double _bmi = 0.0;

  /// Tính BMI = cân nặng (kg) / (chiều cao (m))^2 và làm tròn 1 chữ số thập phân
  String calculateBMI() {
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  /// Trả về phân loại kết quả theo ngưỡng BMI chuẩn
  String getResult() {
    if (_bmi >= 25) {
      return 'Overweight';
    } else if (_bmi >= 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  /// Trả về lời khuyên tiếng Anh phù hợp với kết quả BMI
  String getInterpretation() {
    if (_bmi >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (_bmi >= 18.5) {
      return 'You have a normal body weight. Good job!';
    } else {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    }
  }
}
