import 'package:material_ui/material_ui.dart';

import '../constants.dart';

/// Widget hiển thị biểu tượng lớn kèm nhãn chữ ở phía dưới (dùng cho chọn giới tính)
class IconContent extends StatelessWidget {
  const IconContent({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 58.0, color: Colors.white),
        const SizedBox(height: 8.0),
        Text(label, style: kLabelTextStyle),
      ],
    );
  }
}
