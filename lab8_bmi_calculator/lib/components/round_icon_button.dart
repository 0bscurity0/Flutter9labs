import 'package:material_ui/material_ui.dart';

/// Nút tròn nhỏ chứa biểu tượng +/- dùng để tăng giảm cân nặng và tuổi
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onPressed,
      elevation: 4.0,
      constraints: const BoxConstraints.tightFor(width: 44.0, height: 44.0),
      shape: const CircleBorder(),
      fillColor: const Color(0xFF4C4F5E),
      child: Icon(icon, color: Colors.white),
    );
  }
}
