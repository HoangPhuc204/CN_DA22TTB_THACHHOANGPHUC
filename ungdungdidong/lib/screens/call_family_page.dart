import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ContactModel {
  String name;
  String image;

  ContactModel({required this.name, required this.image});
}

class CallFamilyPage extends StatefulWidget {
  final bool isKhmer;
  const CallFamilyPage({super.key, required this.isKhmer});

  @override
  State<CallFamilyPage> createState() => _CallFamilyPageState();
}

class _CallFamilyPageState extends State<CallFamilyPage> {
  List<ContactModel> contacts = [
    ContactModel(name: "Cháu An", image: "assets/images/person1.jpg"),
    ContactModel(name: "Con Trai Cả", image: "assets/images/person2.jpg"),
    ContactModel(name: "Con Gái", image: "assets/images/person3.jpg"),
    ContactModel(name: "Chú Minh", image: "assets/images/person4.jpg"),
    ContactModel(name: "Cô Hoa", image: "assets/images/person5.jpg"),
    ContactModel(name: "Bạn Thân", image: "assets/images/person6.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF0),
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: GridView.builder(
          itemCount: contacts.length + 1,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 18,
            crossAxisSpacing: 18,
            childAspectRatio: 0.82,
          ),
          itemBuilder: (context, index) {
            if (index == contacts.length) {
              return _buildAddCard();
            }
            return _buildContactCard(index);
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      elevation: 5,
      backgroundColor: const Color(0xFFC08600),
      centerTitle: true,
      title: Text(
        widget.isKhmer ? 'ហៅគ្រួសារ' : 'Gọi Gia Đình',
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 1,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline, color: Colors.white, size: 28),
          onPressed: () {},
        ),
      ],
    );
  }

  // -----------------------
  // CONTACT CARD
  // -----------------------
  Widget _buildContactCard(int index) {
    final contact = contacts[index];

    return GestureDetector(
      onLongPress: () => _showEditOptions(index),
      onTap: () => _showCallDialog(contact),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              child: Image.asset(
                contact.image,
                fit: BoxFit.cover,
                height: 140,
                width: double.infinity,
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  contact.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF503000),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // -----------------------
  // ADD NEW CONTACT CARD
  // -----------------------
  Widget _buildAddCard() {
    return GestureDetector(
      onTap: () => _showAddEditDialog(),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1C4),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFC08600), width: 2),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_add_alt_1, size: 62, color: Color(0xFFC08600)),
              SizedBox(height: 10),
              Text(
                "Thêm Người",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF704800),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------
  // CALL DIALOG
  // -----------------------
  void _showCallDialog(ContactModel contact) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: Image.asset(contact.image, width: 110, height: 110),
              ),
              const SizedBox(height: 16),
              Text(
                contact.name,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF503000)),
              ),
              const SizedBox(height: 20),

              const Text("Bạn muốn gọi bằng cách nào?",
                  style: TextStyle(fontSize: 16)),

              const SizedBox(height: 20),

              _buildActionButton(
                icon: PhosphorIcons.phone(),
                text: "GỌI TIẾNG",
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Cuộc gọi tiếng (giả lập)...")),
                  );
                },
              ),
              const SizedBox(height: 14),
              _buildActionButton(
                icon: PhosphorIcons.videoCamera(),
                text: "GỌI HÌNH",
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Cuộc gọi hình (giả lập)...")),
                  );
                },
              ),

              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Đóng"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 26),
            const SizedBox(width: 10),
            Text(text,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ],
        ),
      ),
    );
  }

  // -----------------------
  // EDIT OPTIONS (LONG PRESS)
  // -----------------------
  void _showEditOptions(int index) {
    final contact = contacts[index];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.orange),
              title: const Text("Sửa liên hệ"),
              onTap: () {
                Navigator.pop(context);
                _showAddEditDialog(contact: contact, index: index);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text("Xóa liên hệ"),
              onTap: () {
                Navigator.pop(context);
                setState(() => contacts.removeAt(index));
              },
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------
  // ADD / EDIT CONTACT DIALOG
  // -----------------------
  void _showAddEditDialog({ContactModel? contact, int? index}) {
    final controller = TextEditingController(text: contact?.name ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(contact == null ? "Thêm Liên Hệ" : "Sửa Liên Hệ"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: "Tên liên hệ"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text("Hủy")),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;

              if (contact == null) {
                contacts.add(ContactModel(
                    name: controller.text.trim(),
                    image: "assets/images/person1.jpg"));
              } else {
                contacts[index!] =
                    ContactModel(name: controller.text.trim(), image: contact.image);
              }

              setState(() {});
              Navigator.pop(context);
            },
            child: const Text("Lưu"),
          )
        ],
      ),
    );
  }
}
