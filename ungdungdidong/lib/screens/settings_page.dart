import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  final bool isKhmer;
  const SettingsPage({super.key, this.isKhmer = false});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool isKhmer;
  bool notificationsEnabled = true;
  bool darkMode = false;

  @override
  void initState() {
    super.initState();
    isKhmer = widget.isKhmer;
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notificationsEnabled = prefs.getBool('notifications') ?? true;
      darkMode = prefs.getBool('darkMode') ?? false;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications', notificationsEnabled);
    await prefs.setBool('darkMode', darkMode);
  }

  @override
  Widget build(BuildContext context) {
    const khmerYellow = Color(0xFFC08600);

    return Scaffold(
      backgroundColor: darkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: khmerYellow,
        title: Text(isKhmer ? 'ការកំណត់' : 'Cài đặt chung'),
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: Colors.white),
            onPressed: () => setState(() => isKhmer = !isKhmer),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/khmer_pattern.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withAlpha((darkMode ? 0.1 : 0.9 * 255).round()),
              BlendMode.lighten,
            ),
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildSectionTitle(isKhmer ? 'ការជូនដំណឹង' : 'Thông báo'),
            SwitchListTile(
              title: Text(
                isKhmer ? 'ទទួលការជូនដំណឹង' : 'Nhận thông báo',
                style: TextStyle(
                    color: darkMode ? Colors.white : Colors.black, fontSize: 16),
              ),
              value: notificationsEnabled,
              activeThumbColor: khmerYellow,
              onChanged: (val) {
                setState(() => notificationsEnabled = val);
                _saveSettings();
              },
            ),
            const Divider(),

            _buildSectionTitle(isKhmer ? 'រចនាបថ & ភាសា' : 'Giao diện & Ngôn ngữ'),
            SwitchListTile(
              title: Text(
                isKhmer ? 'រចនាបថងងឹត' : 'Chế độ tối (Dark Mode)',
                style: TextStyle(
                    color: darkMode ? Colors.white : Colors.black, fontSize: 16),
              ),
              value: darkMode,
              activeThumbColor: khmerYellow,
              onChanged: (val) {
                setState(() => darkMode = val);
                _saveSettings();
              },
            ),
            ListTile(
              leading: const Icon(Icons.language, color: khmerYellow),
              title: Text(
                isKhmer ? 'ប្ដូរភាសា' : 'Thay đổi ngôn ngữ',
                style: TextStyle(color: darkMode ? Colors.white : Colors.black),
              ),
              trailing: Text(isKhmer ? 'ខ្មែរ' : 'Việt',
                  style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.bold)),
              onTap: () {
                setState(() => isKhmer = !isKhmer);
              },
            ),
            const Divider(),

            _buildSectionTitle(isKhmer ? 'សុវត្ថិភាព' : 'Bảo mật'),
            ListTile(
              leading: const Icon(Icons.lock, color: khmerYellow),
              title: Text(
                isKhmer ? 'ផ្លាស់ប្ដូរពាក្យសម្ងាត់' : 'Đổi mật khẩu',
                style: TextStyle(color: darkMode ? Colors.white : Colors.black),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: _showChangePasswordDialog,
            ),
            const Divider(),

            _buildSectionTitle(isKhmer ? 'ផ្សេងទៀត' : 'Khác'),
            ListTile(
              leading: const Icon(Icons.feedback_outlined, color: khmerYellow),
              title: Text(
                isKhmer ? 'ផ្ញើមតិយោបល់' : 'Gửi góp ý',
                style: TextStyle(color: darkMode ? Colors.white : Colors.black),
              ),
              onTap: _showFeedbackDialog,
            ),
            ListTile(
              leading: const Icon(Icons.info_outline, color: khmerYellow),
              title: Text(
                isKhmer ? 'កំណែកម្មវិធី' : 'Phiên bản ứng dụng',
                style: TextStyle(color: darkMode ? Colors.white : Colors.black),
              ),
              trailing: const Text("v1.0.0",
                  style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 4),
      child: Text(
        title,
        style: const TextStyle(
            fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFFC08600)),
      ),
    );
  }

  void _showChangePasswordDialog() {
    final currentController = TextEditingController();
    final newController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isKhmer ? 'ផ្លាស់ប្ដូរពាក្យសម្ងាត់' : 'Đổi mật khẩu'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentController,
                decoration: InputDecoration(
                  labelText: isKhmer ? 'ពាក្យសម្ងាត់បច្ចុប្បន្ន' : 'Mật khẩu hiện tại',
                ),
                obscureText: true,
              ),
              TextField(
                controller: newController,
                decoration: InputDecoration(
                  labelText: isKhmer ? 'ពាក្យសម្ងាត់ថ្មី' : 'Mật khẩu mới',
                ),
                obscureText: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(isKhmer ? 'បោះបង់' : 'Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isKhmer
                        ? 'បានផ្លាស់ប្ដូរពាក្យសម្ងាត់ជោគជ័យ!'
                        : 'Đổi mật khẩu thành công!'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC08600)),
              child: Text(isKhmer ? 'រក្សាទុក' : 'Lưu'),
            ),
          ],
        );
      },
    );
  }

  void _showFeedbackDialog() {
    final feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isKhmer ? 'ផ្ញើមតិយោបល់' : 'Gửi góp ý'),
          content: TextField(
            controller: feedbackController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: isKhmer
                  ? 'សូមវាយបញ្ចូលមតិយោបល់របស់អ្នក...'
                  : 'Nhập góp ý của bạn...',
              border: const OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(isKhmer ? 'បោះបង់' : 'Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isKhmer
                        ? 'សូមអរគុណសម្រាប់មតិយោបល់របស់អ្នក!'
                        : 'Cảm ơn bạn đã gửi góp ý!'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC08600)),
              child: Text(isKhmer ? 'ផ្ញើ' : 'Gửi'),
            ),
          ],
        );
      },
    );
  }
}
