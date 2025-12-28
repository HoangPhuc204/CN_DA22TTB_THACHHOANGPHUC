import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});

  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  final FlutterTts flutterTts = FlutterTts();

  List<Map<String, String>> familyMembers = [
    {
      'name': 'Cháu An',
      'relation': 'Cháu ngoại',
      'phone': '0901234567',
    },
    {
      'name': 'Con Gái',
      'relation': 'Con',
      'phone': '0923456789',
    },
  ];

  /// 🔊 Nói hướng dẫn
  void _speakHelp() async {
    await flutterTts.speak(
      "Đây là danh bạ gia đình. Bấm nút màu xanh để gọi. "
      "Bấm hình micro để gửi tin nhắn thoại. "
      "Bấm dấu cộng để thêm người mới."
    );
  }

  /// 📞 Gọi giả lập
  void _callMember(String name, String phone) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.call, size: 80, color: Colors.green),
              const SizedBox(height: 10),
              Text("Đang gọi", style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 8),
              Text(name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              Text(phone, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 16)),
                onPressed: () => Navigator.pop(context),
                child: const Text("Kết thúc", style: TextStyle(fontSize: 20)),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// 🎤 Gửi tin nhắn thoại
  void _sendVoiceMessage(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("🎤 Gửi tin nhắn thoại cho $name"),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// ➕ Thêm / Sửa thành viên
  void _showMemberForm({int? index}) {
    final bool isEdit = index != null;

    final nameController =
        TextEditingController(text: isEdit ? familyMembers[index]['name'] : '');
    final relationController = TextEditingController(
        text: isEdit ? familyMembers[index]['relation'] : '');
    final phoneController = TextEditingController(
        text: isEdit ? familyMembers[index]['phone'] : '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isEdit ? "Chỉnh sửa người thân" : "Thêm người thân",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildInput("Tên", nameController),
            const SizedBox(height: 10),
            _buildInput("Quan hệ", relationController),
            const SizedBox(height: 10),
            _buildInput("Số điện thoại", phoneController,
                keyboardType: TextInputType.phone),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final relation = relationController.text.trim();
                final phone = phoneController.text.trim();
                if (name.isEmpty || relation.isEmpty || phone.isEmpty) return;

                setState(() {
                  if (isEdit) {
                    familyMembers[index] = {
                      'name': name,
                      'relation': relation,
                      'phone': phone
                    };
                  } else {
                    familyMembers.add({
                      'name': name,
                      'relation': relation,
                      'phone': phone
                    });
                  }
                });

                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(
                isEdit ? "Cập nhật" : "Thêm người",
                style: const TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// 🧩 Input đẹp
  Widget _buildInput(String label, TextEditingController controller,
      {TextInputType? keyboardType}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 20),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 18),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  /// 🧍 Thẻ người thân
  Widget _personCard(Map<String, String> member, int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(member['name']!,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            Text(member['relation']!,
                style: const TextStyle(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(member['phone']!,
                style: const TextStyle(fontSize: 18, color: Colors.blueGrey)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _circleButton(
                    icon: Icons.phone,
                    color: Colors.green,
                    label: "Gọi",
                    onTap: () =>
                        _callMember(member['name']!, member['phone']!)),
                _circleButton(
                    icon: Icons.mic,
                    color: Colors.blue,
                    label: "Nhắn",
                    onTap: () => _sendVoiceMessage(member['name']!)),
                _circleButton(
                    icon: Icons.edit,
                    color: Colors.orange,
                    label: "Sửa",
                    onTap: () => _showMemberForm(index: index)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(
      {required IconData icon,
      required Color color,
      required String label,
      required VoidCallback onTap}) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: color,
            child: Icon(icon, size: 28, color: Colors.white),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 16)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        backgroundColor: Colors.orange.shade700,
        title: const Text("👨‍👩‍👧‍👦 Gia đình của tôi"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: _speakHelp,
              icon: const Icon(Icons.volume_up, size: 28))
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange.shade700,
        onPressed: () => _showMemberForm(),
        child: const Icon(Icons.person_add, size: 30),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: familyMembers.isEmpty
            ? const Center(
                child: Text("Chưa có người thân. Nhấn + để thêm.",
                    style: TextStyle(fontSize: 20)))
            : ListView.builder(
                itemCount: familyMembers.length,
                itemBuilder: (context, index) =>
                    _personCard(familyMembers[index], index),
              ),
      ),
    );
  }
}
