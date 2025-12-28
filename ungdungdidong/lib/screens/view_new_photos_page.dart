// lib/screens/view_new_photos_page.dart
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:image_picker/image_picker.dart';

class ViewNewPhotosPage extends StatefulWidget {
  const ViewNewPhotosPage({Key? key}) : super(key: key);

  @override
  _ViewNewPhotosPageState createState() => _ViewNewPhotosPageState();
}

class _ViewNewPhotosPageState extends State<ViewNewPhotosPage> {
  final FlutterTts flutterTts = FlutterTts();
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _replyController = TextEditingController();

  List<Map<String, dynamic>> albums = [
    {
      'senderName': 'Cháu An',
      'avatar': 'https://i.pravatar.cc/150?img=1',
      'time': 'Vào sáng nay',
      'photos': List.generate(
        6,
        (i) => 'https://picsum.photos/400/300?random=${i + 1}',
      ),
      'message':
          'Ông bà ơi, hôm nay cả nhà con đi chùa, con gửi ông bà xem ảnh cho vui ạ!',
    },
    {
      'senderName': 'Cháu Bình',
      'avatar': 'https://i.pravatar.cc/150?img=2',
      'time': 'Hôm qua',
      'photos': List.generate(
        3,
        (i) => 'https://picsum.photos/400/300?random=${i + 11}',
      ),
      'message':
          'Ông bà ơi, hôm nay con đi chơi cùng bạn, gửi ông bà vài tấm ảnh nhé!',
    },
  ];

  // ================= ĐỌC TIẾNG VIỆT =================
  void _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage("vi-VN");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
  }

  // ================= UPLOAD ẢNH =================
  Future<void> _uploadMyPhoto() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    setState(() {
      albums.insert(0, {
        'senderName': 'Tôi',
        'avatar': 'https://i.pravatar.cc/150?img=10',
        'time': 'Mới gửi',
        'photos': [image.path],
        'message': 'Đây là ảnh tôi vừa gửi cho gia đình!',
        'isLocal': !kIsWeb,
      });
    });
  }

  // ================= XEM ALBUM ẢNH =================
  void _showAlbumPhotos(List<String> photos, bool isLocal) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Ảnh Trong Album',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                itemCount: photos.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (_, i) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: isLocal
                        ? Image.file(File(photos[i]), fit: BoxFit.cover)
                        : Image.network(photos[i], fit: BoxFit.cover),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= TRẢ LỜI LẠI =================
  void _replyToSender(String senderName) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text('Gửi lời nhắn cho $senderName'),
          content: TextField(
            controller: _replyController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Nhập lời nhắn của bạn...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _replyController.clear();
              },
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                final text = _replyController.text.trim();
                if (text.isNotEmpty) {
                  _speak(text);
                }
                Navigator.pop(context);
                _replyController.clear();
              },
              child: const Text('Gửi & Nghe'),
            ),
          ],
        );
      },
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, size: 32),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Ảnh Mới Từ Gia Đình',
                    style:
                        TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                ],
              ),
            ),
            const Divider(),

            // DANH SÁCH
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: albums.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return ElevatedButton.icon(
                      onPressed: _uploadMyPhoto,
                      icon: const Icon(Icons.cloud_upload, size: 28),
                      label: const Text(
                        'TẢI ẢNH CỦA TÔI LÊN',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize:
                            const Size(double.infinity, 60),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }

                  final album = albums[index - 1];
                  final photos = album['photos'] as List<String>;
                  final isLocal = album['isLocal'] ?? false;

                  return Card(
                    elevation: 6,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // INFO
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundImage:
                                    NetworkImage(album['avatar']),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  '${album['senderName']} gửi ảnh',
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // THUMBNAIL
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: isLocal
                                ? Image.file(
                                    File(photos[0]),
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  )
                                : Image.network(
                                    photos[0],
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          const SizedBox(height: 10),

                          // NGHE LỜI NHẮN
                          ElevatedButton.icon(
                            onPressed: () =>
                                _speak(album['message']),
                            icon: const Icon(Icons.volume_up),
                            label: const Text(
                              'NGHE LỜI NHẮN',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(
                                    double.infinity, 55),
                                backgroundColor: Colors.orange),
                          ),
                          const SizedBox(height: 8),

                          // XEM ALBUM
                          ElevatedButton.icon(
                            onPressed: () =>
                                _showAlbumPhotos(photos, isLocal),
                            icon: const Icon(Icons.photo_library),
                            label: const Text(
                              'Bấm để xem ảnh',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(
                                    double.infinity, 55),
                                backgroundColor:
                                    Colors.blueGrey),
                          ),
                          const SizedBox(height: 8),

                          // TRẢ LỜI
                          ElevatedButton.icon(
                            onPressed: () =>
                                _replyToSender(album['senderName']),
                            icon: const Icon(Icons.reply),
                            label: const Text(
                              'Trả lời lại',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(
                                    double.infinity, 55),
                                backgroundColor: Colors.blue),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
