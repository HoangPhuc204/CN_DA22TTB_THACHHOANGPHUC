import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class EntertainmentPage extends StatefulWidget {
  const EntertainmentPage({Key? key}) : super(key: key);

  @override
  State<EntertainmentPage> createState() => _EntertainmentPageState();
}

class _EntertainmentPageState extends State<EntertainmentPage> {
  final List<Map<String, String>> allContent = [
    {
      'title': 'Xem Phim Hài Hước',
      'subtitle': 'Bộ phim vui nhộn cho cả gia đình',
      'image': 'https://picsum.photos/200/200?random=11',
    },
    {
      'title': 'Nhạc Thư Giãn',
      'subtitle': 'Playlist nhạc nhẹ nhàng cho buổi sáng',
      'image': 'https://picsum.photos/200/200?random=12',
    },
    {
      'title': 'Tin Văn Hóa',
      'subtitle': 'Cập nhật tin tức văn hóa mới nhất',
      'image': 'https://picsum.photos/200/200?random=13',
    },
    {
      'title': 'Truyện Ngắn Hay',
      'subtitle': 'Các truyện ngắn thú vị để đọc lúc rảnh',
      'image': 'https://picsum.photos/200/200?random=14',
    },
    {
    'title': 'Xem Phim Hài Hước',
    'subtitle': 'Bộ phim vui nhộn cho cả gia đình',
    'image': 'https://picsum.photos/200/200?random=1',
  },
  {
    'title': 'Nhạc Thư Giãn',
    'subtitle': 'Playlist nhạc nhẹ nhàng cho buổi sáng',
    'image': 'https://picsum.photos/200/200?random=2',
  },
  {
    'title': 'Tin Văn Hóa',
    'subtitle': 'Cập nhật tin tức văn hóa mới nhất',
    'image': 'https://picsum.photos/200/200?random=3',
  },
  {
    'title': 'Truyện Ngắn Hay',
    'subtitle': 'Các truyện ngắn thú vị để đọc lúc rảnh',
    'image': 'https://picsum.photos/200/200?random=4',
  },
  {
    'title': 'Phim Tình Cảm Lãng Mạn',
    'subtitle': 'Câu chuyện cảm động, lãng mạn',
    'image': 'https://picsum.photos/200/200?random=5',
  },
  {
    'title': 'Nhạc Pop Việt',
    'subtitle': 'Top nhạc Việt hiện đại và nổi bật',
    'image': 'https://picsum.photos/200/200?random=6',
  },
  {
    'title': 'Phim Hành Động',
    'subtitle': 'Phim gay cấn, kịch tính',
    'image': 'https://picsum.photos/200/200?random=7',
  },
  {
    'title': 'Nhạc Trữ Tình',
    'subtitle': 'Những giai điệu nhẹ nhàng, sâu lắng',
    'image': 'https://picsum.photos/200/200?random=8',
  },
  {
    'title': 'Phim Hoạt Hình',
    'subtitle': 'Cho cả trẻ em và người lớn',
    'image': 'https://picsum.photos/200/200?random=9',
  },
  {
    'title': 'Nhạc Rock',
    'subtitle': 'Sôi động, mạnh mẽ, đầy năng lượng',
    'image': 'https://picsum.photos/200/200?random=10',
  },
  {
    'title': 'Phim Kinh Dị',
    'subtitle': 'Cho những ai thích cảm giác mạnh',
    'image': 'https://picsum.photos/200/200?random=11',
  },
  {
    'title': 'Nhạc Jazz',
    'subtitle': 'Âm nhạc tinh tế, nhẹ nhàng',
    'image': 'https://picsum.photos/200/200?random=12',
  },
  {
    'title': 'Truyện Dài Nổi Tiếng',
    'subtitle': 'Những tác phẩm văn học được yêu thích',
    'image': 'https://picsum.photos/200/200?random=13',
  },
  {
    'title': 'Phim Phiêu Lưu',
    'subtitle': 'Những chuyến hành trình thú vị và ly kỳ',
    'image': 'https://picsum.photos/200/200?random=14',
  },
  {
    'title': 'Nhạc Cổ Điển',
    'subtitle': 'Giai điệu kinh điển, thư giãn tinh thần',
    'image': 'https://picsum.photos/200/200?random=15',
  },
];


  List<Map<String, String>> displayedContent = [];

  @override
  void initState() {
    super.initState();
    displayedContent = List.from(allContent);
  }

  void _showContentDetail(Map<String, String> content) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(content['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeInImage.assetNetwork(
              placeholder: 'assets/placeholder.png',
              image: content['image']!,
              width: 180,
              height: 180,
              fit: BoxFit.cover,
              imageErrorBuilder: (_, __, ___) => Container(
                width: 180,
                height: 180,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image_not_supported, size: 60),
              ),
            ),
            const SizedBox(height: 12),
            Text(content['subtitle']!, style: const TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Đóng', style: TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  void _filterContent(String query) {
    final filtered = allContent.where((content) {
      final titleLower = content['title']!.toLowerCase();
      final subtitleLower = content['subtitle']!.toLowerCase();
      final searchLower = query.toLowerCase();
      return titleLower.contains(searchLower) || subtitleLower.contains(searchLower);
    }).toList();

    setState(() {
      displayedContent = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: const Text('🎵 Văn Hóa & Giải Trí'),
        backgroundColor: Colors.orange.shade600,
        elevation: 4,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: _filterContent,
              decoration: InputDecoration(
                hintText: 'Tìm kiếm phim, nhạc, truyện...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: displayedContent.isEmpty
                ? Center(
                    child: Text(
                      'Không tìm thấy nội dung nào.',
                      style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: displayedContent.length,
                    itemBuilder: (context, index) {
                      final content = displayedContent[index];
                      return FadeInUp(
                        duration: Duration(milliseconds: 200 + index * 100),
                        child: Card(
                          elevation: 4,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: FadeInImage.assetNetwork(
                                placeholder: 'assets/placeholder.png',
                                image: content['image']!,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                imageErrorBuilder: (_, __, ___) => Container(
                                  width: 60,
                                  height: 60,
                                  color: Colors.grey.shade300,
                                  child: const Icon(Icons.image_not_supported),
                                ),
                              ),
                            ),
                            title: Text(content['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text(content['subtitle']!, style: const TextStyle(color: Colors.black87)),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.orange),
                            onTap: () => _showContentDetail(content),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
