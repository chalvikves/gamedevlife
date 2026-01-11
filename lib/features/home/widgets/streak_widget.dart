import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/user_stats.dart';

class StreakWidget extends StatelessWidget {
  final UserStats stats;

  const StreakWidget({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    final hasStreak = stats.currentStreak > 0;
    final bonusActive = stats.streakMultiplier > 1.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: hasStreak
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.local_fire_department,
              color: hasStreak ? AppColors.primary : AppColors.iconInactive,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${stats.currentStreak} Day Streak',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (bonusActive)
                  Text(
                    '+${((stats.streakMultiplier - 1) * 100).toInt()}% bonus points',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.success,
                        ),
                  )
                else
                  Text(
                    'Keep going to earn bonus points!',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Best',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                '${stats.longestStreak}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
