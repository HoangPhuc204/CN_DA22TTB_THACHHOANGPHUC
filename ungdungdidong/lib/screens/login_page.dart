import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool isKhmer = false;

  Future<void> _handleLogin() async {
    setState(() => _isLoading = true);
    final prefs = await SharedPreferences.getInstance();
    final savedPhone = prefs.getString('phone');
    final savedPassword = prefs.getString('password');
    final savedName = prefs.getString('username') ?? "Người dùng";

    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    await Future.delayed(const Duration(milliseconds: 500));

    if (phone.isEmpty || password.isEmpty) {
      _showSnack(isKhmer ? 'សូមបញ្ចូលព័ត៌មានឲ្យគ្រប់!' : 'Vui lòng nhập đủ thông tin!', Colors.red);
    } else if (savedPhone == null || savedPassword == null) {
      _showSnack(
          isKhmer ? 'គណនីមិនមានទេ! សូមចុះឈ្មោះជាមុន។' : 'Tài khoản chưa tồn tại! Vui lòng đăng ký trước.',
          Colors.orange);
    } else if (phone == savedPhone && password == savedPassword) {
      _showSnack(isKhmer ? 'ការចូលបានជោគជ័យ!' : 'Đăng nhập thành công!', Colors.green);
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomePage(isKhmer: isKhmer, username: savedName)),
        );
      });
    } else {
      _showSnack(
          isKhmer ? 'ពាក្យសម្ងាត់ ឬ លេខទូរស័ព្ទមិនត្រឹមត្រូវ!' : 'Số điện thoại hoặc mật khẩu không đúng!',
          Colors.red);
    }

    setState(() => _isLoading = false);
  }

  void _showSnack(String text, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text, style: const TextStyle(fontSize: 18)), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final containerWidth = screenWidth > 450 ? 450.0 : screenWidth * 0.95;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🌄 Nền hình nhẹ nhàng
          Image.asset(
            'assets/images/khmer_pattern.png',
            fit: BoxFit.cover,
            color: Colors.white.withOpacity(0.85),
            colorBlendMode: BlendMode.lighten,
          ),

          // 📱 Nội dung chính
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Container(
                width: containerWidth,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isKhmer) Image.asset('assets/images/angkor.png', height: 100),
                    const SizedBox(height: 10),

                    Text(
                      isKhmer ? 'សូមស្វាគមន៍!' : 'Chào mừng!',
                      style: const TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      isKhmer ? 'ចូលប្រើកម្មវិធីយ៉ាងងាយស្រួល' : 'Đăng nhập dễ dàng cùng chúng tôi',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, color: Colors.black87),
                    ),
                    const SizedBox(height: 20),

                    TextButton.icon(
                      onPressed: () => setState(() => isKhmer = !isKhmer),
                      icon: const Icon(Icons.language, color: Colors.blue),
                      label: Text(isKhmer ? 'VIỆT' : 'ខ្មែរ',
                          style: const TextStyle(fontSize: 20, color: Colors.blue)),
                    ),
                    const SizedBox(height: 20),

                    _buildInput(
                      controller: _phoneController,
                      label: isKhmer ? 'លេខទូរស័ព្ទ' : 'Số điện thoại',
                      icon: PhosphorIcons.phone(PhosphorIconsStyle.bold),
                      hint: isKhmer ? 'បញ្ចូលលេខទូរស័ព្ទរបស់អ្នក' : 'Ví dụ: 0901234567',
                    ),
                    const SizedBox(height: 20),

                    _buildInput(
                      controller: _passwordController,
                      label: isKhmer ? 'ពាក្យសម្ងាត់' : 'Mật khẩu',
                      icon: PhosphorIcons.lock(PhosphorIconsStyle.bold),
                      hint: isKhmer ? 'បញ្ចូលពាក្យសម្ងាត់របស់អ្នក' : 'Nhập mật khẩu của bạn',
                      isPassword: true,
                    ),
                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: _isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              isKhmer ? 'ចូល' : 'ĐĂNG NHẬP',
                              style: const TextStyle(fontSize: 24, color: Colors.white),
                            ),
                    ),

                    const SizedBox(height: 30),

                    TextButton(
                      onPressed: () {
                        _showSnack(
                          isKhmer
                              ? 'ត្រូវការជំនួយ? សូមស្នើសុំជំនួយពីកូនចៅ!'
                              : 'Cần trợ giúp? Hãy nhờ con cháu giúp!',
                          Colors.orange,
                        );
                      },
                      child: Text(
                        isKhmer
                            ? 'ភ្លេចពាក្យសម្ងាត់ ឬ ត្រូវការជំនួយ?'
                            : 'Quên mật khẩu hoặc cần trợ giúp?',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
                      ),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isKhmer ? 'មិនទាន់មានគណនី?' : 'Chưa có tài khoản?',
                          style: const TextStyle(fontSize: 20),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => SignUpPage(isKhmer: isKhmer)),
                            );
                          },
                          child: const Text(
                            'Đăng ký',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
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
    required IconData icon,
    required String hint,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.w600, color: Colors.black87)),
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
                    onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                  )
                : null,
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 20, color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFFF8F8F8),
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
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
