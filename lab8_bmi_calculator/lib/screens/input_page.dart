import 'package:material_ui/material_ui.dart';

import '../calculator_brain.dart';
import '../components/bottom_button.dart';
import '../components/icon_content.dart';
import '../components/reusable_card.dart';
import '../components/round_icon_button.dart';
import '../constants.dart';
import 'results_page.dart';

enum Gender { male, female }

/// Màn hình nhập thông số cơ thể: giới tính, chiều cao, cân nặng và tuổi
class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Gender? _selectedGender;
  int _height = 170;
  int _weight = 60;
  int _age = 20;

  /// Tạo thẻ chọn giới tính dùng chung để tránh lặp code giữa Male và Female
  Widget _buildGenderCard({
    required Gender gender,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _selectedGender == gender;
    return Expanded(
      child: ReusableCard(
        // Thẻ sáng lên (kActiveCardColor) khi được chọn, tối đi khi không chọn
        color: isSelected ? kActiveCardColor : kInactiveCardColor,
        onPress: () {
          setState(() {
            _selectedGender = gender;
          });
        },
        cardChild: IconContent(icon: icon, label: label),
      ),
    );
  }

  /// Tạo thẻ đếm với hai nút +/- dùng chung cho Cân nặng và Tuổi
  Widget _buildCounterCard({
    required String label,
    required int value,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Expanded(
      child: ReusableCard(
        color: kActiveCardColor,
        cardChild: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: kLabelTextStyle),
            Text(value.toString(), style: kNumberTextStyle),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RoundIconButton(icon: Icons.remove, onPressed: onDecrement),
                const SizedBox(width: 12.0),
                RoundIconButton(icon: Icons.add, onPressed: onIncrement),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI CALCULATOR'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Hàng 1: Chọn giới tính Male / Female
          Expanded(
            child: Row(
              children: [
                _buildGenderCard(
                  gender: Gender.male,
                  icon: Icons.male,
                  label: 'MALE',
                ),
                _buildGenderCard(
                  gender: Gender.female,
                  icon: Icons.female,
                  label: 'FEMALE',
                ),
              ],
            ),
          ),
          // Hàng 2: Thanh trượt Slider chọn chiều cao từ 120 - 220 cm
          Expanded(
            child: ReusableCard(
              color: kActiveCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('HEIGHT', style: kLabelTextStyle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(_height.toString(), style: kNumberTextStyle),
                      const SizedBox(width: 4.0),
                      const Text('cm', style: kLabelTextStyle),
                    ],
                  ),
                  // Tuỳ biến giao diện thanh trượt bằng SliderTheme
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: const Color(0xFF8D8E98),
                      thumbColor: kBottomContainerColor,
                      overlayColor: kAccentOverlayColor,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 14.0,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 26.0,
                      ),
                    ),
                    child: Slider(
                      value: _height.toDouble(),
                      min: 120.0,
                      max: 220.0,
                      onChanged: (double newValue) {
                        setState(() {
                          _height = newValue.round();
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Hàng 3: Cân nặng và Tuổi với nút tăng/giảm
          Expanded(
            child: Row(
              children: [
                _buildCounterCard(
                  label: 'WEIGHT',
                  value: _weight,
                  onDecrement: () {
                    if (_weight <= 1) return;
                    setState(() => _weight--);
                  },
                  onIncrement: () {
                    setState(() => _weight++);
                  },
                ),
                _buildCounterCard(
                  label: 'AGE',
                  value: _age,
                  onDecrement: () {
                    if (_age <= 1) return;
                    setState(() => _age--);
                  },
                  onIncrement: () {
                    setState(() => _age++);
                  },
                ),
              ],
            ),
          ),
          // Nút CALCULATE tính toán và điều hướng sang ResultsPage bằng Navigator.push
          BottomButton(
            buttonTitle: 'CALCULATE',
            onTap: () {
              final CalculatorBrain calc = CalculatorBrain(
                height: _height,
                weight: _weight,
              );
              final String bmiResult = calc.calculateBMI();
              final String resultText = calc.getResult();
              final String interpretation = calc.getInterpretation();

              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => ResultsPage(
                    bmiResult: bmiResult,
                    resultText: resultText,
                    interpretation: interpretation,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
