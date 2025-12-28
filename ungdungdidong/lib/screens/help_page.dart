import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class HelpPage extends StatelessWidget {
  final bool isKhmer;
  const HelpPage({super.key, required this.isKhmer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFC08600),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
        title: Text(
          isKhmer ? 'ជំនួយ' : 'Trợ Giúp',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.orange.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            Icon(PhosphorIcons.info(), size: 80, color: Colors.orange.shade700),
            const SizedBox(height: 16),
            Center(
              child: Text(
                isKhmer
                    ? 'សូមស្វាគមន៍មកកាន់ទំព័រជំនួយ!'
                    : 'Chào mừng bạn đến trang Trợ Giúp!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isKhmer
                  ? 'នៅទីនេះ អ្នកអាចស្វែងរកព័ត៌មានអំពីវិធីប្រើកម្មវិធី និងទំនាក់ទំនងសម្រាប់ជំនួយ។'
                  : 'Tại đây, bạn có thể xem hướng dẫn sử dụng và cách liên hệ để được hỗ trợ.',
              style: const TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // 🔹 Mục 1: Hướng dẫn sử dụng
            _buildHelpCard(
              icon: PhosphorIcons.handPointing(),
              title: isKhmer ? 'របៀបប្រើកម្មវិធី' : 'Cách sử dụng ứng dụng',
              content: isKhmer
                  ? 'ចុចលើប៊ូតុងមួយដើម្បីធ្វើសកម្មភាព។ ឧទាហរណ៍៖ “ហៅគ្រួសារ”, “ផឹកថ្នាំ”, “មើលរូបថត”។'
                  : 'Chạm vào các nút lớn trên màn hình chính để thực hiện hành động, ví dụ: “Gọi Gia Đình”, “Uống Thuốc”, “Xem Ảnh”.',
            ),

            // 🔹 Mục 2: Nút SOS
            _buildHelpCard(
              icon: PhosphorIcons.warning(),
              title: isKhmer ? 'ប៊ូតុងបន្ទាន់ (SOS)' : 'Nút Khẩn Cấp (SOS)',
              content: isKhmer
                  ? 'ចុចយូរ​លើ​ប៊ូតុង​ពណ៌​ក្រហម​នៅផ្នែកក្រោម ដើម្បី​ផ្ញើសារឬហៅជំនួយបន្ទាន់។'
                  : 'Nhấn giữ nút đỏ “KHẨN CẤP” để gọi người thân hoặc trung tâm hỗ trợ.',
            ),

            // 🔹 Mục 3: Liên hệ hỗ trợ
            _buildHelpCard(
              icon: PhosphorIcons.headphones(),
              title: isKhmer ? 'ទំនាក់ទំនងជំនួយ' : 'Liên hệ hỗ trợ',
              content: isKhmer
                  ? 'ប្រសិនបើអ្នកត្រូវការជំនួយ សូមទាក់ទងលេខទូរស័ព្ទ 1800-2025 ឬអ៊ីមែល support@example.com។'
                  : 'Nếu cần hỗ trợ, hãy gọi 1800-2025 hoặc gửi email đến hoangphuc@gmail.com.',
            ),

            const SizedBox(height: 30),

            // 🔹 Nút gọi nhanh
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.phone, color: Colors.white),
                label: Text(
                  isKhmer ? 'ទាក់ទងឥឡូវនេះ' : 'Gọi hỗ trợ ngay',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC08600),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isKhmer
                          ? 'កំពុងទាក់ទងទៅកាន់មជ្ឈមណ្ឌលជំនួយ...'
                          : 'Đang gọi đến tổng đài hỗ trợ...'),
                    ),
                  );
                  // Có thể tích hợp url_launcher để gọi thật nếu muốn
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFFC08600), size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      )),
                  const SizedBox(height: 8),
                  Text(
                    content,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
