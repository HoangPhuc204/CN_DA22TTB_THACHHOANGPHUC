import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class MedicineReminderPage extends StatefulWidget {
  const MedicineReminderPage({Key? key}) : super(key: key);

  @override
  State<MedicineReminderPage> createState() => _MedicineReminderPageState();
}

class _MedicineReminderPageState extends State<MedicineReminderPage> {
  // Danh sách thuốc mẫu
  List<Map<String, String>> medicines = [
    {'name': 'Paracetamol', 'dosage': '500mg', 'time': '08:00 sáng'},
    {'name': 'Vitamin C', 'dosage': '1000mg', 'time': '12:00 trưa'},
  ];

  // 🩺 Thêm / Sửa thuốc
  void _showMedicineForm({int? index}) {
    final isEdit = index != null;
    final nameController = TextEditingController(
        text: isEdit ? medicines[index]['name'] : '');
    final dosageController = TextEditingController(
        text: isEdit ? medicines[index]['dosage'] : '');
    final timeController = TextEditingController(
        text: isEdit ? medicines[index]['time'] : '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEdit ? 'Chỉnh sửa thuốc' : 'Thêm thuốc mới',
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333)),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Tên thuốc',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.medication_liquid),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dosageController,
                decoration: const InputDecoration(
                  labelText: 'Liều lượng',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.local_pharmacy),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: timeController,
                decoration: const InputDecoration(
                  labelText: 'Giờ uống',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.access_time),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  final name = nameController.text.trim();
                  final dosage = dosageController.text.trim();
                  final time = timeController.text.trim();
                  if (name.isEmpty || dosage.isEmpty || time.isEmpty) return;

                  setState(() {
                    if (isEdit) {
                      medicines[index] = {
                        'name': name,
                        'dosage': dosage,
                        'time': time
                      };
                    } else {
                      medicines
                          .add({'name': name, 'dosage': dosage, 'time': time});
                    }
                  });
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.check),
                label: Text(isEdit ? 'Cập nhật' : 'Thêm'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade400,
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🗑 Xóa thuốc
  void _deleteMedicine(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('Xóa thuốc'),
        content: Text('Bạn có chắc muốn xóa ${medicines[index]['name']}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          TextButton(
            onPressed: () {
              setState(() => medicines.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        backgroundColor: Colors.red.shade400,
        elevation: 4,
        title: const Text(
          '💊 Uống Thuốc Đúng Giờ',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            FadeInDown(
              duration: const Duration(milliseconds: 500),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.shade100,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    Icon(Icons.alarm, color: Colors.redAccent, size: 36),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Nhớ uống thuốc đúng giờ để bảo vệ sức khỏe mỗi ngày!',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: medicines.length,
                itemBuilder: (context, index) {
                  final medicine = medicines[index];
                  return FadeInUp(
                    duration: Duration(milliseconds: 300 + index * 100),
                    child: Card(
                      elevation: 5,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.red.shade100,
                          child: const Icon(Icons.medication,
                              color: Colors.redAccent, size: 30),
                        ),
                        title: Text(
                          medicine['name']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        subtitle: Text(
                          '${medicine['dosage']}  •  ${medicine['time']}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon:
                                  const Icon(Icons.edit, color: Colors.orange),
                              onPressed: () => _showMedicineForm(index: index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteMedicine(index),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showMedicineForm(),
        backgroundColor: Colors.red.shade400,
        icon: const Icon(Icons.add),
        label: const Text(
          'Thêm thuốc',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
