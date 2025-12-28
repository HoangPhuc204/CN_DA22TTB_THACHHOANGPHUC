import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';
import 'settings_page.dart';
import 'about_page.dart';

class ProfilePage extends StatefulWidget {
  final bool isKhmer;
  const ProfilePage({super.key, this.isKhmer = false});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late bool isKhmer;
  String username = "";
  String? avatarPath;

  @override
  void initState() {
    super.initState();
    isKhmer = widget.isKhmer;
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? "Người dùng";
      avatarPath = prefs.getString('avatar');
    });
  }

  Future<void> _handleLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('avatar', picked.path);
      setState(() => avatarPath = picked.path);
    }
  }

  Future<void> _editNameDialog() async {
    final controller = TextEditingController(text: username);

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isKhmer ? 'កែប្រែឈ្មោះ' : 'Đổi tên người dùng'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: isKhmer ? 'បញ្ចូលឈ្មោះថ្មី' : 'Nhập tên mới',
              border: const OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(isKhmer ? 'បោះបង់' : 'Hủy'),
            ),
            ElevatedButton(
              onPressed: () async {
                final newName = controller.text.trim();
                if (newName.isNotEmpty) {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setString('username', newName);
                  setState(() => username = newName);
                }
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(isKhmer ? 'រក្សាទុក' : 'Lưu'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const khmerYellow = Color(0xFFC08600);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: khmerYellow,
        centerTitle: true,
        title: Text(
          isKhmer ? 'គណនីផ្ទាល់ខ្លួន' : 'Tài Khoản Cá Nhân',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: Colors.white),
            onPressed: () => setState(() => isKhmer = !isKhmer),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFFFFF8E1),
              const Color(0xFFFFF3E0),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          image: DecorationImage(
            image: const AssetImage('assets/images/khmer_pattern.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.9),
              BlendMode.lighten,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: avatarPath != null
                        ? FileImage(File(avatarPath!))
                        : const AssetImage('assets/images/person1.jpg')
                            as ImageProvider,
                    backgroundColor: Colors.grey.shade300,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: InkWell(
                      onTap: _pickImage,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.camera_alt,
                            color: khmerYellow, size: 22),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Text(
                username,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              TextButton.icon(
                onPressed: _editNameDialog,
                icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                label: Text(
                  isKhmer ? 'កែប្រែឈ្មោះ' : 'Chỉnh sửa tên',
                  style: const TextStyle(fontSize: 16, color: Colors.blue),
                ),
              ),
              const SizedBox(height: 30),

              _buildSettingItem(
                icon: PhosphorIcons.gear(PhosphorIconsStyle.bold),
                text: isKhmer ? 'ការកំណត់' : 'Cài đặt chung',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingsPage(isKhmer: isKhmer),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _buildSettingItem(
                icon: PhosphorIcons.info(PhosphorIconsStyle.bold),
                text: isKhmer ? 'អំពីកម្មវិធី' : 'Giới thiệu ứng dụng',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AboutPage(isKhmer: isKhmer),
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _handleLogout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade600,
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.logout, color: Colors.white),
                label: Text(
                  isKhmer ? 'ចេញពីគណនី' : 'Đăng xuất',
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFC08600), size: 30),
      title: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
      tileColor: Colors.white.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
