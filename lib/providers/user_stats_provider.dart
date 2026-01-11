import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/user_stats.dart';
import '../data/services/storage_service.dart';

final userStatsProvider = StateNotifierProvider<UserStatsNotifier, UserStats>((ref) {
  return UserStatsNotifier();
});

class UserStatsNotifier extends StateNotifier<UserStats> {
  UserStatsNotifier() : super(UserStats()) {
    _loadStats();
  }

  void _loadStats() {
    state = StorageService.getUserStats();
  }

  Future<void> recordActivity(DateTime activityDate) async {
    final updatedStats = state.updateStreak(activityDate);
    await StorageService.updateUserStats(updatedStats);
    state = updatedStats;
  }

  void refresh() {
    _loadStats();
  }
}
