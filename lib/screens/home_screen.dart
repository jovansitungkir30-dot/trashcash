import 'package:flutter/material.dart';
import '../utils/image_utils.dart';
import 'package:gunadarma_hackathon/app_styles.dart';
import 'package:gunadarma_hackathon/widgets/header_section.dart';
import 'package:gunadarma_hackathon/widgets/stats_card.dart';
import 'package:gunadarma_hackathon/widgets/activity_list.dart';
import 'package:gunadarma_hackathon/widgets/weekly_progress_card.dart';
import 'package:gunadarma_hackathon/widgets/welcome_section.dart';
import 'package:gunadarma_hackathon/widgets/user_stats_section.dart';
import 'package:gunadarma_hackathon/widgets/recent_offers_section.dart';
import 'package:gunadarma_hackathon/widgets/camera_modal.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gunadarma_hackathon/halaman_login.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:gunadarma_hackathon/screens/chat_detail_screen.dart';
import 'package:gunadarma_hackathon/screens/transaction_history_screen.dart';
import 'package:gunadarma_hackathon/screens/faq_screen.dart';
import 'package:gunadarma_hackathon/screens/edit_profile_screen.dart';
import 'package:gunadarma_hackathon/screens/settings_screen.dart';
import 'package:gunadarma_hackathon/screens/marketplace_screen.dart';
import 'package:gunadarma_hackathon/screens/enhanced_community_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String userName = 'User';
  String userEmail = 'user@example.com';
  String? userProfileImage;

  // Contoh lokasi sampah di sekitar Jakarta/Bogor
  static const List<_TrashSpot> _spots = [
    _TrashSpot('Cardboard - 5kg', 'Mrs. Sari - Negotiable',
        LatLng(-6.4025, 106.7942), Colors.orange),
    _TrashSpot('Plastic Bottles - 2 sacks', 'Mr. Budi - Rp 15,000',
        LatLng(-6.4521, 106.7336), Colors.blue),
    _TrashSpot('Used Paper - 3kg', 'Mrs. Ani - Negotiable',
        LatLng(-6.5971, 106.8060), Colors.green),
    _TrashSpot('Cans - 1kg', 'Mr. Ahmad - Rp 12,000',
        LatLng(-6.4058, 106.8142), Colors.red),
  ];

  Widget _buildMap() {
    return FlutterMap(
      options: const MapOptions(
        initialCenter: LatLng(-6.4500, 106.7800),
        initialZoom: 10.5,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.trashcash.web',
        ),
        MarkerLayer(
          markers: [
            for (final spot in _spots)
              Marker(
                point: spot.position,
                width: 44,
                height: 44,
                child: Tooltip(
                  message: '${spot.title}\n${spot.subtitle}',
                  triggerMode: TooltipTriggerMode.tap,
                  showDuration: const Duration(seconds: 3),
                  child: Icon(Icons.location_on, color: spot.color, size: 40),
                ),
              ),
          ],
        ),
        const RichAttributionWidget(
          attributions: [
            TextSourceAttribution('© OpenStreetMap contributors'),
          ],
        ),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('user_name') ?? 'User';
      userEmail = prefs.getString('user_email') ?? 'user@example.com';
      userProfileImage = prefs.getString('user_profile_image');
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (Route<dynamic> route) => false,
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _logout();
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  void _showCameraModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (context) => const CameraModal(),
    );
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _getSelectedContent() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return _buildSearchContent();
      case 2:
        return const MarketplaceScreen();
      case 3:
        return _isWide(context)
            ? Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: const CommunityScreen(),
                ),
              )
            : const CommunityScreen();
      case 4:
        return _buildChatContent();
      case 5:
        return _buildProfileContent();
      default:
        return _buildHomeContent();
    }
  }

  Widget _buildHomeContent() {
    final wide = _isWide(context);

    const left = <Widget>[
      HeaderSection(),
      WelcomeSection(),
      UserStatsSection(),
    ];

    final scanCards = <Widget>[
      const SizedBox(height: AppSpacing.elementSpacing),
      const StatsCard(),
      _buildScanButton(),
    ];

    const right = <Widget>[
      RecentOffersSection(),
      SizedBox(height: AppSpacing.elementSpacing),
      ActivityList(),
      WeeklyProgressCard(),
    ];

    if (wide) {
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [...left, ...scanCards],
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: right,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...left,
          ...scanCards,
          const SizedBox(height: AppSpacing.elementSpacing * 1.5),
          ...right,
        ],
      ),
    );
  }

  Widget _buildSearchContent() {
    final wide = _isWide(context);
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Header with search and filter
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Find Waste',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search waste type...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.tune),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.tune, size: 18),
                      label: const Text('Filter'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryGreen,
                        side: const BorderSide(color: AppColors.primaryGreen),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.map, size: 18),
                        label: const Text('Map'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGreen,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.list, size: 18),
                        label: const Text('List'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black54,
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (wide)
            Expanded(
              child: Row(
                children: [
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[100],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _buildMap(),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  _buildTrashItem(
                    'lib/assets/images/kardus1.jpeg',
                    'Cardboard',
                    '5 kg',
                    'Negotiable',
                    'Ciseeng, 0.8 km',
                    'Mrs. Sari',
                    4.8,
                    false,
                  ),
                  const SizedBox(height: 12),
                  _buildTrashItem(
                    'lib/assets/images/botolplastik1.jpg',
                    'Plastic Bottles',
                    '2 sacks',
                    'Rp 15.000',
                    'Parung, 1.2 km',
                    'Mr. Budi',
                    4.6,
                    true,
                  ),
                  const SizedBox(height: 12),
                  _buildTrashItem(
                    'lib/assets/images/kertasbekas1.jpg',
                    'Used Paper',
                    '3 kg',
                    'Negotiable',
                    'Bogor, 2.1 km',
                    'Mrs. Ani',
                    4.9,
                    false,
                  ),
                ],
              ),
            ),
          ),
                ],
              ),
            )
          else ...[
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[100],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _buildMap(),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  _buildTrashItem(
                    'lib/assets/images/kardus1.jpeg',
                    'Cardboard',
                    '5 kg',
                    'Negotiable',
                    'Ciseeng, 0.8 km',
                    'Mrs. Sari',
                    4.8,
                    false,
                  ),
                  const SizedBox(height: 12),
                  _buildTrashItem(
                    'lib/assets/images/botolplastik1.jpg',
                    'Plastic Bottles',
                    '2 sacks',
                    'Rp 15.000',
                    'Parung, 1.2 km',
                    'Mr. Budi',
                    4.6,
                    true,
                  ),
                  const SizedBox(height: 12),
                  _buildTrashItem(
                    'lib/assets/images/kertasbekas1.jpg',
                    'Used Paper',
                    '3 kg',
                    'Negotiable',
                    'Bogor, 2.1 km',
                    'Mrs. Ani',
                    4.9,
                    false,
                  ),
                ],
              ),
            ),
          ),
          ],
          // Floating sell button
        ],
      ),
    );
  }

  Widget _buildChatContent() {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chat & Messages',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return _buildChatItem(
                  'Buyer ${index + 1}',
                  'Hi, is the plastic waste still available?',
                  '2 hours ago',
                  index == 0,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent() {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Profile',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primaryGreen,
                    backgroundImage: userProfileImage != null
                        ? profileImageProvider(userProfileImage)
                        : null,
                    child: profileImageProvider(userProfileImage) == null
                        ? const Icon(Icons.person,
                            size: 50, color: Colors.white)
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    userName,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    userEmail,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildProfileItem(Icons.person, 'Edit Profile', onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfileScreen(),
                ),
              );
              // Reload user data if changes were made
              if (result == true) {
                _loadUserData();
              }
            }),
            _buildProfileItem(Icons.history, 'Transaction History', onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TransactionHistoryScreen(),
                ),
              );
            }),
            _buildProfileItem(Icons.settings, 'Settings', onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            }),
            _buildProfileItem(Icons.help, 'Help', onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FAQScreen(),
                ),
              );
            }),
            _buildProfileItem(Icons.logout, 'Log Out', onTap: _showLogoutDialog),
          ],
        ),
      ),
    );
  }

  Widget _buildChatItem(String name, String message, String time, bool unread) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryGreen,
          child: Text(name[0], style: const TextStyle(color: Colors.white)),
        ),
        title: Text(
          name,
          style: TextStyle(
            fontWeight: unread ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        subtitle: Text(
          message,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(time,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            if (unread)
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatDetailScreen(
                contactName: name,
                contactImage: '',
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, {VoidCallback? onTap}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primaryGreen),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  static bool _isWide(BuildContext context) =>
      MediaQuery.of(context).size.width >= 900;

  @override
  Widget build(BuildContext context) {
    if (_isWide(context)) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F7F5),
        body: Row(
          children: [
            _buildSidebar(),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: _getSelectedContent(),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _getSelectedContent(),
      ),
      // Bagian 9: Bottom Navigation Bar dengan fungsi baru
      bottomNavigationBar: _buildBottomNavBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCameraModal,
        backgroundColor: AppColors.primaryGreen,
        elevation: 4.0,
        child: const Icon(Icons.camera_alt, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildSidebar() {
    Widget item(IconData icon, String label, int index) {
      final active = _selectedIndex == index;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Material(
          color: active
              ? AppColors.primaryGreen.withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _onNavItemTapped(index),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(icon,
                      color: active
                          ? AppColors.primaryGreen
                          : AppColors.textSecondary),
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                      color: active
                          ? const Color(0xFF1A4D2E)
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      width: 250,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Image.asset('lib/assets/images/Logosingle.png',
                  width: 36, height: 36),
              const SizedBox(width: 10),
              const Text(
                'TrashCash',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A4D2E)),
              ),
            ],
          ),
          const SizedBox(height: 28),
          item(Icons.home_outlined, 'Home', 0),
          item(Icons.search_outlined, 'Find Waste', 1),
          item(Icons.storefront_outlined, 'Market', 2),
          item(Icons.groups_outlined, 'Community', 3),
          item(Icons.chat_outlined, 'Chat', 4),
          item(Icons.person_outline, 'Profile', 5),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _showCameraModal,
            icon: const Icon(Icons.camera_alt, color: Colors.white),
            label: const Text('Scan Waste',
                style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const Spacer(),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryGreen,
              backgroundImage: profileImageProvider(userProfileImage),
              child: profileImageProvider(userProfileImage) == null
                  ? const Icon(Icons.person, color: Colors.white)
                  : null,
            ),
            title: Text(userName,
                maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(userEmail,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12)),
            trailing: IconButton(
              tooltip: 'Log Out',
              icon: const Icon(Icons.logout, size: 20),
              onPressed: _showLogoutDialog,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.pushNamed(context, '/community');
        },
        icon: const Icon(Icons.groups, color: Colors.white),
        label: Text("COMMUNITY", style: AppTextStyles.buttonText),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.scanButton,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(vertical: 16),
          elevation: 5,
          shadowColor: Colors.green.withOpacity(0.3),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: SizedBox(
        height: 60,
        child: Row(
          children: <Widget>[
            _buildNavItem(Icons.home_outlined, "Home", _selectedIndex == 0,
                () => _onNavItemTapped(0)),
            _buildNavItem(Icons.search_outlined, "Search", _selectedIndex == 1,
                () => _onNavItemTapped(1)),
            _buildNavItem(Icons.storefront_outlined, "Market",
                _selectedIndex == 2, () => _onNavItemTapped(2)),
            const SizedBox(width: 56), // ruang untuk tombol kamera
            _buildNavItem(Icons.groups_outlined, "Community",
                _selectedIndex == 3, () => _onNavItemTapped(3)),
            _buildNavItem(Icons.chat_outlined, "Chat", _selectedIndex == 4,
                () => _onNavItemTapped(4)),
            _buildNavItem(Icons.person_outline, "Profile", _selectedIndex == 5,
                () => _onNavItemTapped(5)),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
      IconData icon, String label, bool isActive, VoidCallback onTap) {
    return Expanded(
        child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primaryGreen : AppColors.textSecondary,
          ),
          Text(
            label,
            style: AppTextStyles.bodyText.copyWith(
              fontSize: 10,
              color:
                  isActive ? AppColors.primaryGreen : AppColors.textSecondary,
            ),
          )
        ],
      ),
    ));
  }

  Widget _buildTrashItem(
    String imagePath,
    String title,
    String weight,
    String price,
    String location,
    String seller,
    double rating,
    bool isHighlighted,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHighlighted ? AppColors.primaryGreen : Colors.grey[300]!,
          width: isHighlighted ? 2 : 1,
        ),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image/Icon section
          Container(
            width: double.infinity,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              color: Colors.grey[100],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[100],
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported,
                        size: 48,
                        color: Colors.grey[400],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // Content section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isHighlighted)
                      const Icon(
                        Icons.verified,
                        color: Colors.green,
                        size: 16,
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  weight,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: price.contains('Rp') ? Colors.green : Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    price,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: Colors.pink[400],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      location,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.grey[300],
                      child: const Icon(
                        Icons.person,
                        size: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      seller,
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.star,
                      size: 12,
                      color: Colors.amber[600],
                    ),
                    const SizedBox(width: 2),
                    Text(
                      rating.toString(),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrashSpot {
  final String title;
  final String subtitle;
  final LatLng position;
  final Color color;
  const _TrashSpot(this.title, this.subtitle, this.position, this.color);
}
