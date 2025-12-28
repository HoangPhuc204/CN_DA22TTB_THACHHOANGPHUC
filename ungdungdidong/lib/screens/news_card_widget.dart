import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class NewsCardWidget extends StatefulWidget {
  final bool isKhmer;
  const NewsCardWidget({Key? key, this.isKhmer = false}) : super(key: key);

  @override
  State<NewsCardWidget> createState() => _NewsCardWidgetState();
}

class _NewsCardWidgetState extends State<NewsCardWidget> {
  String selectedFilter = 'chua';
  late FlutterTts flutterTts;

  @override
  void initState() {
    super.initState();
    flutterTts = FlutterTts();
    _initTts();
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("vi-VN");
    await flutterTts.setSpeechRate(0.45);
    await flutterTts.setPitch(1.0);
    await flutterTts.awaitSpeakCompletion(true);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await flutterTts.stop();
    await flutterTts.setLanguage(widget.isKhmer ? "km-KH" : "vi-VN");
    await flutterTts.speak(text);
  }

  // ======================= DATA =======================
  final List<Map<String, String>> chuaNews = [
    {
      'title': 'Lễ Cầu An Tại Chùa Phước Lâm',
      'source': 'Chùa Phước Lâm • Hôm nay',
      'image': 'assets/images/chua1.jpg',
      'content': 'Sáng nay, chùa Phước Lâm tổ chức lễ cầu an đầu năm.'
    },
    {
      'title': 'Phát Cháo Từ Thiện',
      'source': 'Chùa Long An',
      'image': 'assets/images/chua2.jpg',
      'content': 'Các sư thầy phát cháo cho người già neo đơn.'
    },
    {
      'title': 'Lễ kết giới sima chùa Giữa ',
      'source': 'Chùa khmer • Hôm nay',
      'image': 'assets/images/chua4.jpg',
      'content': 'Nguyện cho lễ kết giới Sīmā này được diễn ra trong an lành, hòa hợp và tràn đầy phước lành của Tam Bảo.'
    },
    {
      'title': 'khóa tu mùa hè',
      'source': 'Chùa Long An',
      'image': 'assets/images/chua3.jpg',
      'content': 'Nguyện cho các bạn trẻ nhận được nhiều lợi ích và an lạc từ khóa tu mùa hè này.'
    },
    {
      'title': 'Lễ tấm phật',
      'source': 'Chùa Khmer',
      'image': 'assets/images/chua5.jpg',
      'content': 'Lễ Tắm Phật là nghi lễ thanh tịnh, giúp nuôi dưỡng tâm trong sạch và an lạc trong cuộc sống.'
    },
  ];

  final List<Map<String, String>> xaNews = [
    {
      'title': 'Khám Bệnh Miễn Phí',
      'source': 'UBND Xã',
      'image': 'assets/images/xa1.jpg',
      'content': 'Khám bệnh miễn phí cho người cao tuổi.'
    },
    {
      'title': 'Họp Mặt Cộng Đồng',
      'source': 'UBND Xã',
      'image': 'assets/images/xa2.jpg',
      'content': 'Họp mặt cộng đồng để thảo luận về các vấn đề xã hội.'
    },
    {
      'title': 'trao tặng quà cho bà con nghèo',
      'source': 'UBND Xã',
      'image': 'assets/images/xa5.jpg',
      'content': 'Chương trình trao tặng quà cho bà con nghèo nhân dịp lễ hội đầu năm.'
    },
    {
      'title': 'Xã Nguyệt Hóa, huyện Châu Thành – Quy hoạch – Bản đồ – Tổng quan',
      'source': 'UBND Xã',
      'image': 'assets/images/xa3.jpg',
      'content': 'Bản đồ quy hoạch sử dụng đất xã Nguyệt Hóa, huyện Châu Thành.'
    },
    {
      'title': 'Nguyệt hóa đón nhận danh hiệu xã đạt chuẩn nông thôn mới',
      'source': 'UBND Xã',
      'image': 'assets/images/xa4.jpg',
      'content': 'Xã Nguyệt Hóa vừa long trọng tổ chức lễ đón nhận danh hiệu xã đạt chuẩn nông thôn mới năm 2025.'
    },
  ];

  final List<Map<String, String>> khacNews = [
    {
      'title': 'Khuyến cáo phòng bệnh mùa nắng nóng',
      'source': 'Bộ Y Tế',
      'image': 'assets/images/khac1.jpg',
      'content': 'Trong mùa nắng nóng, người dân cần uống đủ nước, tránh ra ngoài vào giờ trưa, đội mũ khi đi nắng và nghỉ ngơi hợp lý để phòng ngừa say nắng, kiệt sức và các bệnh liên quan đến nhiệt độ cao.'
    },
    {
      'title': 'Cảnh Báo Lừa Đảo',
      'source': 'Công An Huyện',
      'image': 'assets/images/khac2.jpg',
      'content': 'Cảnh giác các cuộc gọi lừa đảo.'
    },
    {
      'title': 'Tin Tức Mới Nhất',
      'source': 'Tin Tức 24h',
      'image': 'assets/images/khac3.jpg',
      'content': 'Tin Tức 24h mới nhất ITin Nóng Chính Trị Việt Nam và Thế Giới✈#THỜISỰTV24 , 00:30 Tin tức, 05:25 Tin tuc, 10:25 Thoi su, 15:15 Thời sự, Chào mừng mọi người đến với kênh YouTube "THỜI SỰ TV24"!'
    },
    {
      'title': 'Thủ Đoạn bắt Cóc Trẻ Em',
      'source': 'Công An Tỉnh',
      'image': 'assets/images/khac4.jpg',
      'content': 'Cảnh giác các cuộc gọi bắt cóc trẻ em.',
    },
    {
      'title': 'Tin Tức Chính Trị',
      'source': 'Tin Chính Trị',
      'image': 'assets/images/khac5.jpg',
      'content': 'Củng cố niềm tin của nhân dân vào sự lãnh đạo của Đảng Cộng sản Việt Nam.'
    },
  ];

  List<Map<String, String>> get filteredNews {
    switch (selectedFilter) {
      case 'chua':
        return chuaNews;
      case 'xa':
        return xaNews;
      case 'khac':
        return khacNews;
      default:
        return chuaNews;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tin Cộng Đồng',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          // ===== FILTER =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _filterButton('Tin Từ Chùa', Icons.temple_buddhist, 'chua'),
                  const SizedBox(width: 12),
                  _filterButton('Tin Khác', Icons.campaign, 'khac'),
                  const SizedBox(width: 12),
                  _filterButton('Tin Từ Xã', Icons.location_city, 'xa'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredNews.length,
              itemBuilder: (context, index) {
                return _buildNewsCard(filteredNews[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterButton(String text, IconData icon, String type) {
    final isSelected = selectedFilter == type;

    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: isSelected ? Colors.amber : Colors.grey[300],
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextButton.icon(
        onPressed: () => setState(() => selectedFilter = type),
        icon: Icon(icon, color: Colors.black),
        label: Text(text, style: const TextStyle(color: Colors.black)),
      ),
    );
  }

  // ======================= CARD =======================
  Widget _buildNewsCard(Map<String, String> news) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            news['image']!,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              news['title']!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              news['source']!,
              style: const TextStyle(color: Colors.grey),
            ),
          ),

          // ===== NÚT + ICON =====
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _speak(news['content']!),
                    icon: const Icon(Icons.volume_up),
                    label: const Text(
                      "Nghe Tin",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                IconButton(
                  icon: const Icon(Icons.thumb_up_alt_outlined, size: 30),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.comment_outlined, size: 30),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.share_outlined, size: 30),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
