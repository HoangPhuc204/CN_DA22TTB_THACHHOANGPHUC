import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class RemindersPage extends StatefulWidget {
  const RemindersPage({Key? key}) : super(key: key);

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  List<Map<String, dynamic>> reminders = [
    {'title': 'Uống nước', 'time': '08:00 sáng', 'done': false},
    {'title': 'Đi dạo buổi sáng', 'time': '07:00 sáng', 'done': true},
  ];

  // 📝 Thêm / sửa nhắc nhở
  void _showReminderForm({int? index}) {
    final isEdit = index != null;
    final titleController =
        TextEditingController(text: isEdit ? reminders[index]['title'] : '');
    final timeController =
        TextEditingController(text: isEdit ? reminders[index]['time'] : '');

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
                isEdit ? '✏️ Chỉnh sửa nhắc nhở' : '🕒 Thêm nhắc nhở mới',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Nội dung nhắc nhở',
                  prefixIcon: Icon(Icons.event_note),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: timeController,
                decoration: const InputDecoration(
                  labelText: 'Giờ nhắc (VD: 08:00 sáng)',
                  prefixIcon: Icon(Icons.access_time),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  final title = titleController.text.trim();
                  final time = timeController.text.trim();
                  if (title.isEmpty || time.isEmpty) return;

                  setState(() {
                    if (isEdit) {
                      reminders[index] = {
                        'title': title,
                        'time': time,
                        'done': reminders[index]['done']
                      };
                    } else {
                      reminders.add({
                        'title': title,
                        'time': time,
                        'done': false,
                      });
                    }
                  });
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.check_circle),
                label: Text(isEdit ? 'Cập nhật' : 'Thêm'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple.shade400,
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

  // 🗑 Xóa nhắc nhở
  void _deleteReminder(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('Xóa nhắc nhở'),
        content: Text('Bạn có chắc muốn xóa "${reminders[index]['title']}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy')),
          TextButton(
            onPressed: () {
              setState(() => reminders.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // ✅ Đánh dấu hoàn thành
  void _toggleDone(int index) {
    setState(() {
      reminders[index]['done'] = !reminders[index]['done'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        title: const Text(
          '⏰ Nhắc Nhở Hằng Ngày',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple.shade400,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            FadeInDown(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.shade100,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    Icon(Icons.tips_and_updates,
                        color: Colors.deepPurple, size: 32),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Giữ tinh thần vui vẻ và duy trì thói quen tốt mỗi ngày nhé!',
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: reminders.isEmpty
                  ? Center(
                      child: Text(
                        'Chưa có nhắc nhở nào\nNhấn “+” để thêm mới',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500),
                      ),
                    )
                  : ListView.builder(
                      itemCount: reminders.length,
                      itemBuilder: (context, index) {
                        final reminder = reminders[index];
                        final done = reminder['done'] as bool;
                        return FadeInUp(
                          duration:
                              Duration(milliseconds: 300 + index * 100),
                          child: Card(
                            color: done
                                ? Colors.deepPurple.shade50
                                : Colors.white,
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            margin:
                                const EdgeInsets.symmetric(vertical: 8),
                            child: ListTile(
                              leading: Checkbox(
                                value: done,
                                onChanged: (_) => _toggleDone(index),
                                activeColor: Colors.deepPurple,
                              ),
                              title: Text(
                                reminder['title'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  decoration: done
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: done
                                      ? Colors.grey
                                      : Colors.black,
                                ),
                              ),
                              subtitle: Text(
                                reminder['time'],
                                style: TextStyle(
                                  color: done
                                      ? Colors.grey.shade500
                                      : Colors.black54,
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Colors.orange),
                                    onPressed: () =>
                                        _showReminderForm(index: index),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () =>
                                        _deleteReminder(index),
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
        onPressed: () => _showReminderForm(),
        backgroundColor: Colors.deepPurple.shade400,
        icon: const Icon(Icons.add),
        label: const Text(
          'Thêm nhắc nhở',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
