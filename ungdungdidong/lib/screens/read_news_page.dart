// lib/screens/read_news_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ReadNewsPage extends StatefulWidget {
  const ReadNewsPage({Key? key}) : super(key: key);

  @override
  State<ReadNewsPage> createState() => _ReadNewsPageState();
}

class _ReadNewsPageState extends State<ReadNewsPage> {
  final FlutterTts flutterTts = FlutterTts();

  int? currentPlayingIndex;
  bool isPlaying = false;

  List<Map<String, dynamic>> audios = [
    {
      'sender': 'Cháu An',
      'avatar': 'https://i.pravatar.cc/150?img=1',
      'time': '10 phút trước',
      'description': 'Đã gửi một lời nhắn thoại',
      'heard': false,
    },
    {
      'sender': 'Tin Từ Chùa',
      'avatar': '',
      'time': '30 phút trước',
      'description': 'Tin tức: Lễ hội Ok Om Bok',
      'heard': false,
    },
    {
      'sender': 'Cháu Bình',
      'avatar': 'https://i.pravatar.cc/150?img=2',
      'time': 'Hôm qua',
      'description': 'Đã gửi một lời nhắn thoại',
      'heard': false,
    },
  ];

  Future<void> _speakAudio(int index) async {
    if (currentPlayingIndex == index && isPlaying) {
      await flutterTts.stop();
      setState(() {
        isPlaying = false;
      });
      return;
    }

    await flutterTts.stop();
    setState(() {
      currentPlayingIndex = index;
      isPlaying = true;
    });

    await flutterTts.setLanguage("vi-VN");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(audios[index]['description']);

    flutterTts.setCompletionHandler(() {
      setState(() {
        audios[index]['heard'] = true;
        isPlaying = false;
        currentPlayingIndex = null;
      });
    });

    flutterTts.setErrorHandler((msg) {
      setState(() {
        isPlaying = false;
        currentPlayingIndex = null;
      });
    });
  }

  Future<void> _playAll() async {
    for (int i = 0; i < audios.length; i++) {
      await _speakAudio(i);
      while (isPlaying) {
        await Future.delayed(const Duration(milliseconds: 200));
      }
    }
  }

  void _speakHelp() async {
    await flutterTts.speak(
        "Đây là nơi ông bà nghe tất cả âm thanh. Hãy bấm vào nút PHÁT màu xanh lá để nghe. Tin nào nghe rồi sẽ bị mờ đi.");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ===== Header =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, size: 32, color: Colors.black),
                    label: const Text(
                      'Quay Lại',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Spacer(),
                  const Expanded(
                    flex: 2,
                    child: Text(
                      'Hộp Thư Thoại',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.help_outline, size: 32),
                    onPressed: _speakHelp,
                  ),
                ],
              ),
            ),
            const Divider(),
            // ===== Nút PHÁT TẤT CẢ =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ElevatedButton.icon(
                onPressed: _playAll,
                icon: Icon(PhosphorIcons.playCircle(), size: 28, color: Colors.black),
                label: const Text(
                  'PHÁT TẤT CẢ TIN MỚI',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60),
                  backgroundColor: Colors.amber,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            // ===== Danh sách Audio =====
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: audios.length,
                itemBuilder: (context, index) {
                  final audio = audios[index];
                  final heard = audio['heard'] as bool;
                  final isCurrent = currentPlayingIndex == index && isPlaying;

                  return Opacity(
                    opacity: heard ? 0.5 : 1.0,
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage:
                                  audio['avatar'] != '' ? NetworkImage(audio['avatar']) : null,
                              child: audio['avatar'] == ''
                                  ? PhosphorIcon(PhosphorIcons.church(), size: 32)
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    audio['sender'],
                                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(audio['time'], style: const TextStyle(fontSize: 14, color: Colors.grey)),
                                  const SizedBox(height: 8),
                                  Text(audio['description'], style: const TextStyle(fontSize: 16)),
                                  const SizedBox(height: 8),
                                  if (isCurrent)
                                    const LinearProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation(Colors.green),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () => _speakAudio(index),
                              style: ElevatedButton.styleFrom(
                                shape: const CircleBorder(),
                                backgroundColor: Colors.green,
                                minimumSize: const Size(60, 60),
                              ),
                              child: Icon(
                                isCurrent ? Icons.pause : Icons.play_arrow,
                                size: 32,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (heard)
                              PhosphorIcon(PhosphorIcons.check(), color: Colors.green, size: 28),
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
    );
  }
}
