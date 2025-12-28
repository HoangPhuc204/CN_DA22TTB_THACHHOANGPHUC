import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:url_launcher/url_launcher.dart';

class SosPage extends StatelessWidget {
  const SosPage({super.key});

  // 📞 Danh sách người thân
  static final List<Map<String, String>> emergencyContacts = [
    {"name": "Con trai", "phone": "0987654321"},
    {"name": "Con gái", "phone": "0912345678"},
    {"name": "Cháu", "phone": "0901122334"},
  ];

  // 🔴 BẬT / TẮT gọi giả lập
  final bool fakeCall = true; // đổi thành false nếu muốn gọi thật

  // 📞 Hàm gọi điện
  Future<void> _callNumber(BuildContext context, String number) async {
    if (fakeCall) {
      _showFakeCallScreen(context, number);
    } else {
      final Uri uri = Uri(scheme: 'tel', path: number);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  // 📱 Màn hình giả lập cuộc gọi
  void _showFakeCallScreen(BuildContext context, String number) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          height: 400,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.call, color: Colors.green, size: 80),
              const SizedBox(height: 20),
              const Text(
                "Đang gọi...",
                style: TextStyle(fontSize: 28, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                number,
                style: const TextStyle(fontSize: 22, color: Colors.white70),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Kết thúc",
                    style: TextStyle(fontSize: 22)),
              )
            ],
          ),
        ),
      ),
    );
  }

  // 👨‍👩‍👧‍👦 Hiện danh sách người thân
  void _showEmergencyContacts(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "📞 GỌI NGƯỜI THÂN",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...emergencyContacts.map((contact) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.phone, size: 32),
                      title: Text(contact["name"]!,
                          style: const TextStyle(fontSize: 20)),
                      subtitle: Text(contact["phone"]!,
                          style: const TextStyle(fontSize: 18)),
                      onTap: () {
                        Navigator.pop(context);
                        _callNumber(context, contact["phone"]!);
                      },
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  // 🩺 Sơ cứu
  void _showFirstAid(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: Container(
          padding: const EdgeInsets.all(16),
          height: 360,
          child: Column(
            children: const [
              Text("🩺 HƯỚNG DẪN SƠ CỨU",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      FirstAidItem(
                        title: "💓 Đau tim",
                        content:
                            "• Ngồi xuống nghỉ\n• Không vận động mạnh\n• Gọi 115 ngay",
                      ),
                      FirstAidItem(
                        title: "🧠 Đột quỵ",
                        content:
                            "• Nằm nghiêng\n• Không ăn uống\n• Gọi cấp cứu",
                      ),
                      FirstAidItem(
                        title: "🩸 Chảy máu",
                        content:
                            "• Ấn chặt vết thương\n• Dùng khăn sạch\n• Nâng cao vùng bị thương",
                      ),
                      FirstAidItem(
                        title: "🔥 Bỏng",
                        content:
                            "• Xả nước mát 10 phút\n• Không bôi dầu\n• Che sạch lại",
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: const Text("⚠️ NÚT KHẨN CẤP"),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FadeInUp(
                        child: _buildSosButton(
                          color: Colors.red.shade700,
                          icon: Icons.local_hospital,
                          title: "GỌI CẤP CỨU 115",
                          subtitle: "Hỗ trợ y tế khẩn",
                          onTap: () => _callNumber(context, "115"),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FadeInUp(
                        child: _buildSosButton(
                          color: Colors.orange.shade700,
                          icon: Icons.people,
                          title: "GỌI NGƯỜI THÂN",
                          subtitle: "Con, cháu, người nhà",
                          onTap: () => _showEmergencyContacts(context),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FadeInUp(
                        child: _buildSosButton(
                          color: Colors.green.shade700,
                          icon: Icons.health_and_safety,
                          title: "SƠ CỨU NHANH",
                          subtitle: "Xem cách xử lý",
                          onTap: () => _showFirstAid(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSosButton({
    required Color color,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 6),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 16, color: Colors.white70)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// 🩺 Item sơ cứu
class FirstAidItem extends StatelessWidget {
  final String title;
  final String content;

  const FirstAidItem({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(content, style: const TextStyle(fontSize: 16)),
          const Divider(),
        ],
      ),
    );
  }
}
