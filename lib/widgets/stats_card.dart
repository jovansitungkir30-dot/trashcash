import 'package:flutter/material.dart';
import '../app_styles.dart';

class StatsCard extends StatelessWidget {
  const StatsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ganti dengan SVG icon Anda jika ada
    const String activityIcon = 'assets/icons/activity.svg';
    const String calendarIcon = 'assets/icons/calendar.svg';

    return Container(
      margin: const EdgeInsets.all(AppSpacing.screenPadding),
      padding: const EdgeInsets.all(AppSpacing.cardPadding * 1.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [AppColors.statsCardStart, AppColors.statsCardEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGreen.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem("Total Points", "220"),
              Container(
                height: 60,
                width: 1,
                color: Colors.white.withOpacity(0.3),
              ),
              _buildStatItem("Items Scanned", "127"),
            ],
          ),
          const SizedBox(height: AppSpacing.elementSpacing * 1.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSubStatItem(Icons.trending_up, "+6 activities"),
              _buildSubStatItem(Icons.calendar_today_outlined, "This month"),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.statsLabel),
        const SizedBox(height: AppSpacing.elementSpacing / 2),
        Text(value, style: AppTextStyles.statsValue),
      ],
    );
  }

  Widget _buildSubStatItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textWhite, size: 16),
        const SizedBox(width: AppSpacing.elementSpacing / 2),
        Text(
          text,
          style: AppTextStyles.statsLabel.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
