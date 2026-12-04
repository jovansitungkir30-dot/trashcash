import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../app_styles.dart';

class HeaderSection extends StatefulWidget {
  const HeaderSection({Key? key}) : super(key: key);

  @override
  State<HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends State<HeaderSection> {
  String userInitials = 'U';

  @override
  void initState() {
    super.initState();
    _loadUserInitials();
  }

  Future<void> _loadUserInitials() async {
    final prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString('user_name') ?? 'User';

    // Ambil 2 huruf pertama dari nama
    String initials = '';
    final words = userName.trim().split(' ');

    if (words.isNotEmpty) {
      // Jika ada nama
      initials = words[0].substring(0, 1).toUpperCase();

      // Jika ada nama kedua, ambil huruf pertamanya juga
      if (words.length > 1 && words[1].isNotEmpty) {
        initials += words[1].substring(0, 1).toUpperCase();
      } else if (words[0].length > 1) {
        // Jika hanya satu kata tapi lebih dari 1 huruf, ambil 2 huruf pertama
        initials += words[0].substring(1, 2).toUpperCase();
      }
    }

    if (initials.isEmpty) {
      initials = 'U'; // Default jika kosong
    }

    setState(() {
      userInitials = initials;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.screenPadding,
        right: AppSpacing.screenPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hanya logo, tanpa teks 'Selamat Pagi'
              Image.asset(
                'assets/images/Logosingle.png',
                height: 50, // Atur ukuran sesuai kebutuhan
              ),
            ],
          ),
          Row(
            children: [
              _buildActionButton(Icons.notifications_none),
              const SizedBox(width: AppSpacing.elementSpacing / 2),
              _buildProfileInitial(userInitials),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Icon(icon, color: AppColors.textPrimary),
    );
  }

  Widget _buildProfileInitial(String initial) {
    return CircleAvatar(
      backgroundColor: AppColors.darkGreen,
      child: Text(
        initial,
        style: AppTextStyles.buttonText.copyWith(fontSize: 14),
      ),
    );
  }
}
