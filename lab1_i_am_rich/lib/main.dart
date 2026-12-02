import 'package:material_ui/material_ui.dart';

void main() {
  // Điểm khởi chạy ứng dụng Flutter, gắn widget gốc MyApp vào cây widget
  runApp(const MyApp());
}

/// Widget gốc của ứng dụng I Am Rich (Stateless vì giao diện tĩnh, không thay đổi state)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'I Am Rich',
      // Kích hoạt Material 3 theo chuẩn Flutter hiện đại
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const IAmRichPage(),
    );
  }
}

/// Màn hình chính hiển thị AppBar màu cam và ảnh kim cương ở giữa màn hình
class IAmRichPage extends StatelessWidget {
  const IAmRichPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Thanh tiêu đề phía trên với nền màu cam và chữ màu trắng
      appBar: AppBar(
        title: const Text(
          'I Am Rich',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      // Phần thân căn giữa hình ảnh kim cương lấy từ thư mục assets
      body: Center(
        child: Image.asset(
          'images/diamond.png',
          width: 260,
          height: 260,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
