import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../providers/activities_provider.dart';
import '../../../providers/categories_provider.dart';
import '../../../providers/skills_provider.dart';
import '../../../providers/user_stats_provider.dart';
import '../widgets/level_card.dart';
import '../widgets/streak_widget.dart';
import '../widgets/skill_card.dart';
import '../widgets/today_summary.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skills = ref.watch(skillsProvider);
    final categories = ref.watch(categoriesProvider);
    final userStats = ref.watch(userStatsProvider);
    final todayActivities = ref.watch(todayActivitiesProvider);
    final characterLevel = ref.read(skillsProvider.notifier).characterLevel;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              backgroundColor: AppColors.background,
              title: const Text('GameDevLife'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.emoji_events_outlined),
                  onPressed: () {
                    // Navigate to achievements
                  },
                ),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Character Level Card
                  LevelCard(
                    characterLevel: characterLevel,
                    skills: skills,
                  ),
                  const SizedBox(height: 16),

                  // Streak Widget
                  StreakWidget(stats: userStats),
                  const SizedBox(height: 16),

                  // Today's Summary
                  TodaySummary(
                    activities: todayActivities,
                    categories: categories,
                  ),
                  const SizedBox(height: 24),

                  // Skills Section
                  Text(
                    'Skills',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),

                  // Skills Grid
                  ...skills.map((skill) {
                    final category = categories.cast<dynamic>().firstWhere(
                      (c) => c.id == skill.categoryId,
                      orElse: () => null,
                    );
                    if (category == null) return const SizedBox.shrink();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: SkillCard(
                        skill: skill,
                        category: category,
                      ),
                    );
                  }),

                  const SizedBox(height: 80), // Space for FAB
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
