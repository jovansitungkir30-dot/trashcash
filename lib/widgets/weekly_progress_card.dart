import 'package:flutter/material.dart';
import '../app_styles.dart';

class WeeklyProgressCard extends StatelessWidget {
  const WeeklyProgressCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // --- DATA DUMMY ---
    double progress = 0.85; // 85%
    int currentItems = 17;
    int targetItems = 20;

    return Container(
      margin: const EdgeInsets.all(AppSpacing.screenPadding),
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.lightGreenBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Weekly Progress", style: AppTextStyles.cardTitle),
              Row(
                children: [
                  const Icon(Icons.show_chart, color: AppColors.textPrimary, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    "${(progress * 100).toInt()}%",
                    style: AppTextStyles.cardTitle.copyWith(color: AppColors.textPrimary),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.elementSpacing),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: AppColors.progressBackground,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.progressIndicator),
            ),
          ),
          const SizedBox(height: AppSpacing.elementSpacing / 2),
          Text(
            "$currentItems of $targetItems target items reached",
            style: AppTextStyles.bodyText,
          ),
        ],
      ),
    );
  }
}