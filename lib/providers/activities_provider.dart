import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../data/models/activity.dart';
import '../data/services/storage_service.dart';
import 'skills_provider.dart';
import 'user_stats_provider.dart';
import 'achievements_provider.dart';

final activitiesProvider = StateNotifierProvider<ActivitiesNotifier, List<Activity>>((ref) {
  return ActivitiesNotifier(ref);
});

final todayActivitiesProvider = Provider<List<Activity>>((ref) {
  final activities = ref.watch(activitiesProvider);
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  final endOfDay = startOfDay.add(const Duration(days: 1));

  return activities.where((a) =>
    a.timestamp.isAfter(startOfDay) && a.timestamp.isBefore(endOfDay)
  ).toList();
});

class ActivitiesNotifier extends StateNotifier<List<Activity>> {
  final Ref _ref;
  static const _uuid = Uuid();

  ActivitiesNotifier(this._ref) : super([]) {
    _loadActivities();
  }

  void _loadActivities() {
    state = StorageService.getAllActivities();
  }

  Future<void> addActivity({
    required String categoryId,
    required int durationMinutes,
    String? notes,
  }) async {
    // Get streak multiplier
    final userStats = _ref.read(userStatsProvider);
    final streakMultiplier = userStats.streakMultiplier;

    // Calculate points
    final points = Activity.calculatePoints(
      durationMinutes,
      streakMultiplier: streakMultiplier,
    );

    // Create activity
    final activity = Activity(
      id: _uuid.v4(),
      categoryId: categoryId,
      durationMinutes: durationMinutes,
      pointsEarned: points,
      timestamp: DateTime.now(),
      notes: notes,
    );

    // Save activity
    await StorageService.saveActivity(activity);

    // Update skill points
    await _ref.read(skillsProvider.notifier).addPoints(categoryId, points);

    // Update user stats (streak)
    await _ref.read(userStatsProvider.notifier).recordActivity(activity.timestamp);

    // Check achievements
    _ref.read(achievementsProvider.notifier).checkAchievements();

    // Refresh state
    _loadActivities();
  }

  List<Activity> getActivitiesForCategory(String categoryId) {
    return state.where((a) => a.categoryId == categoryId).toList();
  }

  void refresh() {
    _loadActivities();
  }
}
