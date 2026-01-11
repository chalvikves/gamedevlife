import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/achievement.dart';
import '../data/services/storage_service.dart';

final achievementsProvider = StateNotifierProvider<AchievementsNotifier, List<Achievement>>((ref) {
  return AchievementsNotifier();
});

class AchievementsNotifier extends StateNotifier<List<Achievement>> {
  AchievementsNotifier() : super([]) {
    _loadAchievements();
  }

  void _loadAchievements() {
    state = StorageService.getAllAchievements();
  }

  Future<void> checkAchievements() async {
    final userStats = StorageService.getUserStats();
    final activities = StorageService.getAllActivities();
    final characterLevel = StorageService.getCharacterLevel();

    // First activity
    if (activities.isNotEmpty) {
      await _unlock('first_activity');
    }

    // Streak achievements
    if (userStats.currentStreak >= 3) {
      await _unlock('streak_3');
    }
    if (userStats.currentStreak >= 7) {
      await _unlock('streak_7');
    }
    if (userStats.currentStreak >= 30) {
      await _unlock('streak_30');
    }

    // Level achievements
    if (characterLevel >= 5) {
      await _unlock('level_5');
    }
    if (characterLevel >= 10) {
      await _unlock('level_10');
    }

    // Activity count achievements
    if (userStats.totalActivities >= 10) {
      await _unlock('activities_10');
    }
    if (userStats.totalActivities >= 50) {
      await _unlock('activities_50');
    }
    if (userStats.totalActivities >= 100) {
      await _unlock('activities_100');
    }

    // All categories achievement
    final defaultCategoryIds = ['fitness', 'meditation', 'journaling', 'work'];
    final usedCategories = activities.map((a) => a.categoryId).toSet();
    if (defaultCategoryIds.every((id) => usedCategories.contains(id))) {
      await _unlock('all_categories');
    }

    _loadAchievements();
  }

  Future<void> _unlock(String id) async {
    await StorageService.unlockAchievement(id);
  }

  int get unlockedCount => state.where((a) => a.unlocked).length;
  int get totalCount => state.length;

  void refresh() {
    _loadAchievements();
  }
}
