import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  final bool isKhmer;
  const SignUpPage({super.key, this.isKhmer = false});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _isPasswordVisible = false;
  late bool isKhmer;

  @override
  void initState() {
    super.initState();
    isKhmer = widget.isKhmer;
  }

  Future<void> _handleSignUp() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty || phone.isEmpty || password.isEmpty) {
      _showSnack(
        isKhmer ? 'សូមបញ្ចូលព័ត៌មានឲ្យគ្រប់!' : 'Vui lòng nhập đủ thông tin!',
        Colors.red,
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 500));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', name);
    await prefs.setString('phone', phone);
    await prefs.setString('password', password);

    _showSnack(
      isKhmer
          ? 'ការចុះឈ្មោះបានជោគជ័យ! សូមចូលទៅទំព័រដើម។'
          : 'Đăng ký thành công! Vui lòng đăng nhập.',
      Colors.green,
    );

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      }
    });

    setState(() => _isLoading = false);
  }

  void _showSnack(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontSize: 18)),
        backgroundColor: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🌄 Hình nền Khmer có overlay trắng mờ
          Image.asset(
            'assets/images/khmer_pattern.png',
            fit: BoxFit.cover,
            color: Colors.white.withOpacity(0.85),
            colorBlendMode: BlendMode.lighten,
          ),

          // 🧱 Khung chính
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                constraints: const BoxConstraints(maxWidth: 450),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isKhmer)
                      Image.asset('assets/images/angkor.png', height: 100),
                    const SizedBox(height: 10),

                    Text(
                      isKhmer ? 'បង្កើតគណនីថ្មី' : 'Tạo tài khoản mới',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF333333),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      isKhmer
                          ? 'ចុះឈ្មោះយ៉ាងងាយស្រួលជាមួយយើង'
                          : 'Đăng ký dễ dàng cùng chúng tôi',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, color: Colors.black87),
                    ),
                    const SizedBox(height: 20),

                    TextButton.icon(
                      onPressed: () => setState(() => isKhmer = !isKhmer),
                      icon: const Icon(Icons.language, color: Colors.blue),
                      label: Text(
                        isKhmer ? 'VIỆT' : 'ខ្មែរ',
                        style: const TextStyle(fontSize: 20, color: Colors.blue),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 👤 Họ tên
                    _buildInput(
                      controller: _nameController,
                      label: isKhmer ? 'ឈ្មោះ' : 'Họ và tên',
                      hint: isKhmer
                          ? 'បញ្ចូលឈ្មោះរបស់អ្នក'
                          : 'Nhập họ và tên',
                      icon: PhosphorIcons.user(PhosphorIconsStyle.bold),
                    ),
                    const SizedBox(height: 20),

                    // 📞 Số điện thoại
                    _buildInput(
                      controller: _phoneController,
                      label: isKhmer ? 'លេខទូរស័ព្ទ' : 'Số điện thoại',
                      hint: isKhmer
                          ? 'បញ្ចូលលេខទូរស័ព្ទរបស់អ្នក'
                          : 'Ví dụ: 0901234567',
                      icon: PhosphorIcons.phone(PhosphorIconsStyle.bold),
                    ),
                    const SizedBox(height: 20),

                    // 🔒 Mật khẩu
                    _buildInput(
                      controller: _passwordController,
                      label: isKhmer ? 'ពាក្យសម្ងាត់' : 'Mật khẩu',
                      hint: isKhmer
                          ? 'បញ្ចូលពាក្យសម្ងាត់របស់អ្នក'
                          : 'Nhập mật khẩu của bạn',
                      icon: PhosphorIcons.lock(PhosphorIconsStyle.bold),
                      isPassword: true,
                    ),
                    const SizedBox(height: 30),

                    // 🟢 Nút đăng ký
                    ElevatedButton(
                      onPressed: _isLoading ? null : _handleSignUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              isKhmer ? 'ចុះឈ្មោះ' : 'ĐĂNG KÝ',
                              style: const TextStyle(
                                  fontSize: 24, color: Colors.white),
                            ),
                    ),
                    const SizedBox(height: 30),

                    // 🔵 Đã có tài khoản? Đăng nhập
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isKhmer ? 'មានគណនីរួចហើយ?' : 'Đã có tài khoản?',
                          style: const TextStyle(fontSize: 20),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginPage()),
                            );
                          },
                          child: const Text(
                            'Đăng nhập',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: isPassword && !_isPasswordVisible,
          style: const TextStyle(fontSize: 22),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.green.shade700, size: 28),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? PhosphorIcons.eyeSlash(PhosphorIconsStyle.bold)
                          : PhosphorIcons.eye(PhosphorIconsStyle.bold),
                      size: 26,
                    ),
                    onPressed: () =>
                        setState(() => _isPasswordVisible = !_isPasswordVisible),
                  )
                : null,
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 20, color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFFF8F8F8),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.green.shade700),
            ),
          ),
        ),
      ],
    );
  }
}
