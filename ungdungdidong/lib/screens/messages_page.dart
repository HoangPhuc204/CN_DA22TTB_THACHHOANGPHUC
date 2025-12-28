import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({Key? key}) : super(key: key);

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  final FlutterTts flutterTts = FlutterTts();
  final TextEditingController messageController = TextEditingController();

  List<Map<String, dynamic>> messages = [
    {
      'sender': 'Cháu An',
      'avatar': Icons.person,
      'time': '09:10',
      'content_vi': 'Cháu đã mua thuốc cho ông rồi.',
      'content_km': 'ខ្ញុំបានទិញថ្នាំអោយលោកហើយ។',
      'isKhmer': false,
      'replies': [],
    },
    {
      'sender': 'Bác Hùng',
      'avatar': Icons.person,
      'time': '09:30',
      'content_vi': 'Nhớ uống thuốc sau khi ăn nhé.',
      'content_km': 'សូមភ្លេចញ៉ាំថ្នាំបន្ទាប់ពីញ៉ាំបាយ។',
      'isKhmer': false,
      'replies': [],
    },
    {
      'sender': 'Cháu Bình',
      'avatar': Icons.person,
      'time': '10:05',
      'content_vi': 'Hôm nay cháu không qua được.',
      'content_km': 'ថ្ងៃនេះខ្ញុំមិនអាចមកបានទេ។',
      'isKhmer': false,
      'replies': [],
    },
    {
      'sender': 'Con gái',
      'avatar': Icons.person,
      'time': '10:45',
      'content_vi': 'Ba nhớ ăn sáng đầy đủ nha.',
      'content_km': 'សូមឪពុកញ៉ាំអាហារពេលព្រឹកអោយគ្រប់។',
      'isKhmer': false,
      'replies': [],
    },
    {
      'sender': 'Y tế phường',
      'avatar': Icons.local_hospital,
      'time': '11:00',
      'content_vi': 'Ông nhớ đi tái khám chiều nay.',
      'content_km': 'សូមលោកមកពន្លត់ពិនិត្យសុខភាពម្តងទៀត។',
      'isKhmer': false,
      'replies': [],
    },
  ];

  void _toggleLanguage(int index) {
    setState(() {
      messages[index]['isKhmer'] = !messages[index]['isKhmer'];
    });
  }

  Future<void> _speakText(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage("vi-VN");
    await flutterTts.setSpeechRate(0.45);
    await flutterTts.speak(text);
  }

  // Trả lời tin nhắn
  void _replyMessage(int index) {
    final TextEditingController replyController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Trả lời ${messages[index]['sender']}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: replyController,
              decoration: const InputDecoration(
                labelText: 'Nhập tin nhắn trả lời',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final replyText = replyController.text.trim();
                if (replyText.isEmpty) return;

                setState(() {
                  messages[index]['replies'].add({
                    'sender': 'Bạn',
                    'content_vi': replyText,
                    'content_km': replyText,
                    'isKhmer': false,
                  });
                });

                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
              ),
              child: const Text('Gửi', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildReplies(List replies) {
    return Column(
      children: replies.map((reply) {
        return Container(
          margin: const EdgeInsets.only(left: 50, top: 8),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.blueGrey,
                child: const Icon(Icons.person, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  reply['isKhmer'] ? reply['content_km'] : reply['content_vi'],
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up, color: Colors.green),
                onPressed: () => _speakText(reply['isKhmer'] ? reply['content_km'] : reply['content_vi']),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _sendNewMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.insert(0, {
        'sender': 'Bạn',
        'avatar': Icons.person,
        'time': 'Vừa xong',
        'content_vi': text,
        'content_km': text,
        'isKhmer': false,
        'replies': [],
      });
    });

    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('📩 Tin Nhắn', style: TextStyle(fontSize: 24)),
        centerTitle: true,
        backgroundColor: const Color(0xFFC08600),
      ),
      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final content = msg['isKhmer'] ? msg['content_km'] : msg['content_vi'];

                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 6,
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.blueGrey,
                              child: Icon(msg['avatar'], color: Colors.white, size: 30),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(msg['sender'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                                Text(msg['time'], style: const TextStyle(fontSize: 14, color: Colors.grey)),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Nội dung
                        Text(content, style: const TextStyle(fontSize: 20)),

                        const SizedBox(height: 12),

                        // Nút chức năng
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () => _toggleLanguage(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                              ),
                              child: Text(msg['isKhmer'] ? "Việt" : "Khmer", style: const TextStyle(fontSize: 16)),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton.icon(
                              onPressed: () => _speakText(content),
                              icon: const Icon(Icons.volume_up),
                              label: const Text("Nghe"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton.icon(
                              onPressed: () => _replyMessage(index),
                              icon: const Icon(Icons.reply),
                              label: const Text("Trả lời"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                            ),
                          ],
                        ),

                        // Replies
                        if (msg['replies'].isNotEmpty)
                          _buildReplies(msg['replies']),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Ô nhập gửi tin nhắn
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      hintText: "Nhập tin nhắn...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    maxLines: 2,
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _sendNewMessage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.all(16),
                    shape: const CircleBorder(),
                  ),
                  child: const Icon(Icons.send, size: 26, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
