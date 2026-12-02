import 'package:material_ui/material_ui.dart';

void main() {
  // Điểm khởi chạy ứng dụng danh thiếp cá nhân MiCard
  runApp(const MyApp());
}

/// Widget gốc cấu hình MaterialApp và giao diện Material 3
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Card',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const MiCardPage(),
    );
  }
}

/// Màn hình danh thiếp hiển thị ảnh đại diện, tên, nghề nghiệp và thẻ liên hệ
class MiCardPage extends StatelessWidget {
  const MiCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nền màu cam đậm cho toàn bộ màn hình danh thiếp
      backgroundColor: Colors.deepOrange.shade700,
      // SafeArea đảm bảo nội dung không bị che bởi tai thỏ hoặc thanh trạng thái
      body: SafeArea(
        child: Column(
          // Căn giữa toàn bộ các thành phần theo trục dọc
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ảnh đại diện hình tròn tải từ thư mục images/
            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('images/avatar.png'),
            ),
            const SizedBox(height: 12),
            // Họ tên dùng font tuỳ chỉnh SegoeScript khai báo trong pubspec.yaml
            const Text(
              'Tran Ngoc Duong',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'SegoeScript',
                fontSize: 28,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            // Dòng nghề nghiệp/học vấn in hoa bằng tiếng Anh có khoảng cách chữ (letterSpacing)
            Text(
              '4TH YEAR STUDENT AT VKU',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'SegoeUI',
                fontSize: 15,
                color: Colors.orange.shade100,
                letterSpacing: 2.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            // Đường kẻ ngang mảnh ngăn cách phần giới thiệu và thẻ thông tin liên hệ
            SizedBox(
              height: 24,
              width: 160,
              child: Divider(
                color: Colors.orange.shade100,
                thickness: 1,
              ),
            ),
            // Thẻ hiển thị số điện thoại dùng helper tái sử dụng tránh lặp code
            const _ContactCard(
              icon: Icons.phone,
              text: '+84 912 345 678',
            ),
            // Thẻ hiển thị địa chỉ email
            const _ContactCard(
              icon: Icons.email,
              text: 'duongtn.23it@vku.udn.vn',
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget thẻ liên hệ bo góc dùng Card kết hợp ListTile
class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 28),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.deepOrange.shade700,
        ),
        title: Text(
          text,
          style: TextStyle(
            fontFamily: 'SegoeUI',
            fontSize: 17,
            color: Colors.deepOrange.shade900,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
