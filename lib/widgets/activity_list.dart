import 'package:flutter/material.dart';
import '../app_styles.dart';

class ActivityList extends StatelessWidget {
  const ActivityList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // --- DATA DUMMY ---
    // Ganti dengan data asli dari API/database Anda
    final activities = [
      {
        'icon': Icons.repartition,
        'iconColor': AppColors.plastic,
        'title': 'Plastic Bottle Scanned',
        'subtitle': 'Recyclable • 2 hours ago',
        'tag': 'Plastic',
        'tagColor': AppColors.plastic,
        'points': '+15',
      },
      {
        'icon': Icons.emoji_events_outlined,
        'iconColor': AppColors.achievement,
        'title': 'Weekly Challenge Completed',
        'subtitle': '5 items recycled - Yesterday',
        'tag': 'Achievement',
        'tagColor': AppColors.achievement,
        'points': '+50',
      },
      {
        'icon': Icons.wine_bar_outlined,
        'iconColor': AppColors.glass,
        'title': 'Glass Jar Identified',
        'subtitle': 'Recyclable • 2 days ago',
        'tag': 'Glass',
        'tagColor': AppColors.glass,
        'points': '+20',
      },
      {
        'icon': Icons.article_outlined,
        'iconColor': AppColors.paper,
        'title': 'Paper Waste Sorted',
        'subtitle': 'Recyclable • 3 days ago',
        'tag': 'Paper',
        'tagColor': AppColors.paper,
        'points': '+10',
      },
      {
        'icon': Icons.star_border_outlined,
        'iconColor': AppColors.milestone,
        'title': '100 Items Milestone',
        'subtitle': 'Total items scanned • 1 week ago',
        'tag': 'Milestone',
        'tagColor': AppColors.milestone,
        'points': '+100',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Recent Activity",
                  style: AppTextStyles.headline2.copyWith(fontSize: 18)),
              TextButton(
                onPressed: () {},
                child: Text(
                  "See All",
                  style: AppTextStyles.bodyText.copyWith(
                      color: AppColors.primaryGreen,
                      fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
          const SizedBox(height: AppSpacing.elementSpacing),
          ListView.separated(
            itemCount: activities.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) =>
                const SizedBox(height: AppSpacing.elementSpacing),
            itemBuilder: (context, index) {
              final activity = activities[index];
              return _buildActivityItem(
                activity['icon'] as IconData,
                activity['iconColor'] as Color,
                activity['title'] as String,
                activity['subtitle'] as String,
                activity['tag'] as String,
                activity['tagColor'] as Color,
                activity['points'] as String,
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildActivityItem(IconData icon, Color iconBgColor, String title,
      String subtitle, String tag, Color tagColor, String points) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200, width: 1)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconBgColor),
          ),
          const SizedBox(width: AppSpacing.elementSpacing),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppTextStyles.cardTitle.copyWith(fontSize: 14)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: AppTextStyles.bodyText.copyWith(fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.elementSpacing),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(points,
                  style: AppTextStyles.cardTitle
                      .copyWith(color: AppColors.darkGreen)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.check_circle,
                      color: AppColors.darkGreen, size: 14),
                  const SizedBox(width: 4),
                  Text("Completed",
                      style: AppTextStyles.bodyText
                          .copyWith(color: AppColors.darkGreen, fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
