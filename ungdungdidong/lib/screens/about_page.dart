import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  final bool isKhmer;
  const AboutPage({super.key, this.isKhmer = false});

  @override
  Widget build(BuildContext context) {
    const khmerYellow = Color(0xFFC08600);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: khmerYellow,
        title: Text(isKhmer ? 'អំពីកម្មវិធី' : 'Giới thiệu ứng dụng'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/khmer_pattern.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.9),
              BlendMode.lighten,
            ),
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),

              // Logo ứng dụng
              Image.asset('assets/images/app_logo.png', height: 120),
              const SizedBox(height: 16),

              // Tên ứng dụng
              Text(
                isKhmer ? 'កម្មវិធីខ្មែរ​អ៊ីនហ្វូ' : 'Ứng dụng kết nối xã hội cho người Khmer cao tuổi',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: khmerYellow,
                ),
              ),
              const SizedBox(height: 8),

              // Slogan
              Text(
                isKhmer
                    ? 'បង្កើតឡើងដើម្បីការសិក្សា និងចែករំលែកព័ត៌មានឯកទេស។'
                    : 'Ứng dụng kết nối người Khmer cao tuổi với gia đình và cộng đồng.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 30),

              // Mô tả chi tiết
              Text(
                isKhmer
                    ? 'កម្មវិធីនេះត្រូវបានអភិវឌ្ឍដោយក្រុមសិស្ស/និស្សិតក្នុងគោលបំណងរៀនសូត្រអំពីបច្ចេកវិទ្យា Flutter និងការរចនាបទពិសោធន៍អ្នកប្រើ។ វាមានគោលបំណងជួយអ្នកប្រើឱ្យអាចប្តូរភាសា, ត្រួតពិនិត្យការកំណត់ និងស្វែងយល់អំពីវប្បធម៌ខ្មែរ។'
                    : 'Ứng dụng này được phát triển bởi nhóm sinh viên nhằm mục đích học tập công nghệ Flutter và thiết kế trải nghiệm người dùng. Ứng dụng cho phép thay đổi ngôn ngữ, quản lý cài đặt, và khám phá văn hóa Khmer một cách thân thiện và trực quan.',
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 17, height: 1.5),
              ),
              const SizedBox(height: 30),

              // Thông tin công nghệ
              _buildSectionTitle(
                  isKhmer ? 'បច្ចេកវិទ្យាដែលប្រើប្រាស់' : 'Công nghệ sử dụng'),
              const SizedBox(height: 10),
              _buildTechItem(Icons.flutter_dash, 'Flutter Framework'),
              _buildTechItem(Icons.code, 'Dart Language'),
              _buildTechItem(Icons.storage_rounded, 'Firebase / SharedPreferences'),
              _buildTechItem(Icons.design_services, 'Material Design 3 UI'),
              const SizedBox(height: 30),

              // Nhóm phát triển
              _buildSectionTitle(
                  isKhmer ? 'ក្រុម​អ្នកអភិវឌ្ឍន៍' : 'Nhóm phát triển'),
              const SizedBox(height: 10),
              const Text(
                'Sinh viên ngành CNTT Thạch Hoàng Phúc',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                isKhmer
                    ? 'សាកលវិទ្យាល័យព័ត៌មានវិទ្យា និងបច្ចេកវិទ្យា'
                    : 'Trường Kỹ thuật và công nghệ',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 25),

              // Liên hệ / Contact
              _buildSectionTitle(
                  isKhmer ? 'ទំនាក់ទំនង' : 'Liên hệ hỗ trợ'),
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.email, color: khmerYellow),
                title: const Text('110122141@st.tvu.edu.vn'),
                onTap: () => _launchURL('mailto:110122141@st.tvu.edu.vn'),
              ),
              ListTile(
                leading: const Icon(Icons.language, color: khmerYellow),
                title: const Text('www.ketnoixahoikhmer.app'),
                onTap: () => _launchURL('https://www.ketnoixahoikhmer.app'),
              ),
              const SizedBox(height: 30),

              // Phiên bản
              Text(
                'Version 1.0.0',
                style: TextStyle(
                    color: Colors.grey.shade700,
                    fontStyle: FontStyle.italic,
                    fontSize: 16),
              ),
              const SizedBox(height: 20),

              // Bản quyền
              Text(
                isKhmer
                    ? '© 2025 ក្រុម Khmer Info. រក្សាសិទ្ធិគ្រប់យ៉ាង។'
                    : '© 2025 Nhóm Khmer Info. Mọi quyền được bảo lưu.',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: Color(0xFFC08600)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC08600)),
        ),
      ],
    );
  }

  Widget _buildTechItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade800),
      title: Text(title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      dense: true,
      visualDensity: VisualDensity.compact,
    );
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Không thể mở $url';
    }
  }
}
