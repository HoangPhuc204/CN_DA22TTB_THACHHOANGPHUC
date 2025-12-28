import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:animate_do/animate_do.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';

// 🔹 Import các màn hình phụ
import 'call_family_page.dart';
import 'news_card_widget.dart';
import 'view_new_photos_page.dart';
import 'read_news_page.dart';
import 'messages_page.dart';
import 'sos_page.dart';
import 'family_page.dart';
import 'profile_page.dart';
import 'medicine_reminder_page.dart';
import 'reminders_page.dart';
import 'entertainment_page.dart';
import 'help_page.dart';

// ----------------------------
// Icons
// ----------------------------
final IconData globeIcon = PhosphorIcons.globe();
final IconData questionIcon = PhosphorIcons.question();
final IconData phoneCallIcon = PhosphorIcons.phoneCall();
final IconData churchIcon = PhosphorIcons.church();
final IconData imageIcon = PhosphorIcons.image();
final IconData speakerHighIcon = PhosphorIcons.speakerHigh();
final IconData warningIcon = PhosphorIcons.warning();
final IconData houseIcon = PhosphorIcons.house();
final IconData chatCircleDotsIcon = PhosphorIcons.chatCircleDots();
final IconData usersThreeIcon = PhosphorIcons.usersThree();
final IconData userIcon = PhosphorIcons.user();
final IconData pillIcon = PhosphorIcons.pill();
final IconData bellIcon = PhosphorIcons.bellRinging();
final IconData musicIcon = PhosphorIcons.musicNote();
final IconData mapIcon = PhosphorIcons.mapTrifold();

// ----------------------------
// HomePage
// ----------------------------
class HomePage extends StatefulWidget {
  final bool isKhmer;
  final String username;

  const HomePage({
    Key? key,
    this.isKhmer = false,
    this.username = "Người dùng",
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late bool isKhmer;
  late String username;
  int _currentBanner = 0;

  final List<String> bannerImages = [
    'assets/images/banner1.jpg',
    'assets/images/banner2.jpg',
    'assets/images/banner3.jpg',
    'assets/images/banner4.jpg',
    'assets/images/banner5.jpg',
    'assets/images/banner6.jpg',
  ];

  final List<String> bannerTextsVi = [
    'Chúc bạn một ngày an lành ❤️',
    'Luôn vui vẻ và mạnh khỏe 🌻',
    'Gia đình luôn bên bạn 💕',
    '❤️',
    '🌻',
    '💕',
  ];

  final List<String> bannerTextsKh = [
    'សូមអោយអ្នកមានថ្ងៃល្អ ❤️',
    'សូមអោយអ្នកសប្បាយចិត្ត និងមានសុខភាពល្អ 🌻',
    'គ្រួសាររបស់អ្នកនៅជិតអ្នកជានិច្ច 💕',
    '❤️',
    '🌻',
    '💕',
  ];

  @override
  void initState() {
    super.initState();
    isKhmer = widget.isKhmer;
    username = widget.username;
  }

  // 🔹 Hàm mở Google Maps tìm bệnh viện gần nhất
  Future<void> _openNearestHospitalMap() async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=hospital+near+me',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không thể mở Google Maps')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: _buildHeader(context),
      body: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFF3E0),
              Color.fromARGB(255, 225, 211, 190),
              Color(0xFFFFF8E1),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          image: DecorationImage(
            image: const AssetImage('assets/images/home_bg.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.9),
              BlendMode.lighten,
            ),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: _buildBody(context),
          ),
        ),
      ),
      floatingActionButton: _buildSosButton(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  // ----------------------------
  // AppBar
  // ----------------------------
  PreferredSizeWidget _buildHeader(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFC08600),
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 4,
      title: Text(
        isKhmer ? 'តភ្ជាប់ស្នេហា' : 'Kết Nối Yêu Thương',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
      ),
      leading: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => setState(() => isKhmer = !isKhmer),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(globeIcon, size: 22),
              const SizedBox(height: 2),
              Text(
                isKhmer ? 'Việt' : 'ខ្មែរ',
                style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(6),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HelpPage(isKhmer: isKhmer)),
              );
            },
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(questionIcon, size: 20),
                  const SizedBox(height: 1),
                  Text(
                    isKhmer ? 'ជំនួយ' : 'Trợ Giúp',
                    style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ----------------------------
  // Body
  // ----------------------------
  Widget _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          _buildAnimatedBanner(context),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage('assets/images/person1.jpg'),
                backgroundColor: Colors.transparent,
              ),
              const SizedBox(width: 12),
              Text(
                isKhmer ? 'សួស្តី $username' : 'Xin chào $username',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isKhmer ? 'តើអ្នកចង់ធ្វើអ្វី?' : 'Bạn muốn làm gì hôm nay?',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 30),

          // 🔹 Các nút dạng Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildGridButton(phoneCallIcon,
                  isKhmer ? 'ហៅគ្រួសារ' : 'Gọi Gia Đình', Colors.green.shade600, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => CallFamilyPage(isKhmer: isKhmer)));
              }),
              _buildGridButton(
                  pillIcon,
                  isKhmer ? 'នឹកថ្នាំ' : 'Uống Thuốc',
                  Colors.red.shade400, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const MedicineReminderPage()));
              }),
              _buildGridButton(
                  bellIcon,
                  isKhmer ? 'ការជូនដំណឹង' : 'Nhắc Nhở',
                  Colors.deepPurple.shade400, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const RemindersPage()));
              }),
              _buildGridButton(
                  musicIcon,
                  isKhmer ? 'កំសាន្ត' : 'Giải Trí',
                  Colors.orange.shade600, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const EntertainmentPage()));
              }),
              _buildGridButton(
                  churchIcon,
                  isKhmer ? 'ព័ត៌មានសហគមន៍' : 'Tin Cộng Đồng',
                  Colors.blue.shade600, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => NewsCardWidget(isKhmer: isKhmer)));
              }),
              _buildGridButton(
                  imageIcon,
                  isKhmer ? 'រូបថតថ្មីៗ' : 'Ảnh Mới',
                  Colors.orange.shade400, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ViewNewPhotosPage()));
              }),
              _buildGridButton(
                  speakerHighIcon,
                  isKhmer ? 'អានព័ត៌មាន' : 'Đọc Tin Nhắn',
                  Colors.grey.shade800, () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ReadNewsPage()));
              }),
              _buildGridButton(
                  mapIcon,
                  isKhmer ? 'មើលផែនទី' : 'Xem Bản Đồ',
                  Colors.teal.shade600,
                  _openNearestHospitalMap), // 🔹 Mở Maps
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGridButton(
      IconData icon, String title, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 50),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------
  // 🔸 Banner chuyển động
  // ----------------------------
  Widget _buildAnimatedBanner(BuildContext context) {
    return FadeInUp(
      duration: const Duration(milliseconds: 800),
      child: Column(
        children: [
          CarouselSlider(
            items: bannerImages.map((img) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(img),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  child: Text(
                    isKhmer
                        ? bannerTextsKh[_currentBanner]
                        : bannerTextsVi[_currentBanner],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
            options: CarouselOptions(
              height: 160,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              enlargeCenterPage: true,
              viewportFraction: 0.95,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentBanner = index;
                });
              },
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: bannerImages.asMap().entries.map((entry) {
              return Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentBanner == entry.key
                      ? const Color(0xFFC08600)
                      : Colors.grey.shade400,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ----------------------------
  // SOS button
  // ----------------------------
  Widget _buildSosButton(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const SosPage()));
      },
      child: SizedBox(
        width: 84,
        height: 84,
        child: FloatingActionButton(
          backgroundColor: Colors.red.shade700,
          onPressed: () {},
          shape: const CircleBorder(),
          elevation: 6,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(warningIcon, size: 34),
              const SizedBox(height: 2),
              Text(
                isKhmer ? 'បន្ទាន់' : 'KHẨN CẤP',
                style: const TextStyle(
                    fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------
  // Bottom bar
  // ----------------------------
  Widget _buildBottomBar(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomItem(
              icon: houseIcon,
              label: isKhmer ? 'ទំព័រដើម' : 'Trang Chủ',
              isActive: true,
              onTap: () {},
            ),
            _buildBottomItem(
              icon: chatCircleDotsIcon,
              label: isKhmer ? 'សារ' : 'Tin Nhắn',
              isActive: false,
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const MessagesPage()));
              },
            ),
            const SizedBox(width: 44),
            _buildBottomItem(
              icon: usersThreeIcon,
              label: isKhmer ? 'គ្រួសារ' : 'Gia Đình',
              isActive: false,
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const FamilyPage()));
              },
            ),
            _buildBottomItem(
              icon: userIcon,
              label: isKhmer ? 'ផ្ទាល់ខ្លួន' : 'Cá Nhân',
              isActive: false,
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const ProfilePage()));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final activeColor = const Color(0xFFC08600);
    final inactiveColor = Colors.grey.shade600;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24, color: isActive ? activeColor : inactiveColor),
              const SizedBox(height: 1),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  color: isActive ? activeColor : inactiveColor,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
