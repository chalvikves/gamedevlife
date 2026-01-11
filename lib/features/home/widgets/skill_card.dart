import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/icon_helper.dart';
import '../../../data/models/skill.dart';
import '../../../data/models/activity_category.dart';

class SkillCard extends StatelessWidget {
  final Skill skill;
  final ActivityCategory category;

  const SkillCard({
    super.key,
    required this.skill,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: category.color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  IconHelper.getIcon(category.icon),
                  color: category.color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      'Level ${skill.level}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: category.color,
                          ),
                    ),
                  ],
                ),
              ),
              Text(
                '${skill.totalPoints} pts',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: skill.progressToNextLevel,
              minHeight: 6,
              backgroundColor: AppColors.surfaceElevated,
              valueColor: AlwaysStoppedAnimation<Color>(category.color),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${skill.totalPoints - skill.pointsForCurrentLevel}/${skill.pointsForNextLevel - skill.pointsForCurrentLevel} to Level ${skill.level + 1}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                ),
          ),
        ],
      ),
    );
  }
}
