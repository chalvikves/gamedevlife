import 'package:hive/hive.dart';

part 'user_stats.adapter.dart';

@HiveType(typeId: 3)
class UserStats extends HiveObject {
  @HiveField(0)
  final int currentStreak;

  @HiveField(1)
  final int longestStreak;

  @HiveField(2)
  final DateTime? lastActivityDate;

  @HiveField(3)
  final int totalActivities;

  UserStats({
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastActivityDate,
    this.totalActivities = 0,
  });

  /// Calculate streak multiplier based on current streak
  /// +25% after 3+ days, max +50% at 7+ days
  double get streakMultiplier {
    if (currentStreak < 3) return 1.0;
    if (currentStreak >= 7) return 1.5;
    // Linear interpolation from 1.25 at day 3 to 1.5 at day 7
    return 1.25 + (currentStreak - 3) * 0.0625;
  }

  /// Check if we should continue the streak or reset it
  UserStats updateStreak(DateTime activityDate) {
    final today = DateTime(activityDate.year, activityDate.month, activityDate.day);

    if (lastActivityDate == null) {
      return copyWith(
        currentStreak: 1,
        longestStreak: longestStreak > 1 ? longestStreak : 1,
        lastActivityDate: today,
        totalActivities: totalActivities + 1,
      );
    }

    final lastDate = DateTime(
      lastActivityDate!.year,
      lastActivityDate!.month,
      lastActivityDate!.day,
    );

    final difference = today.difference(lastDate).inDays;

    if (difference == 0) {
      // Same day, don't update streak
      return copyWith(totalActivities: totalActivities + 1);
    } else if (difference == 1) {
      // Next day, continue streak
      final newStreak = currentStreak + 1;
      return copyWith(
        currentStreak: newStreak,
        longestStreak: newStreak > longestStreak ? newStreak : longestStreak,
        lastActivityDate: today,
        totalActivities: totalActivities + 1,
      );
    } else {
      // Streak broken, reset
      return copyWith(
        currentStreak: 1,
        lastActivityDate: today,
        totalActivities: totalActivities + 1,
      );
    }
  }

  UserStats copyWith({
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActivityDate,
    int? totalActivities,
  }) {
    return UserStats(
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActivityDate: lastActivityDate ?? this.lastActivityDate,
      totalActivities: totalActivities ?? this.totalActivities,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'lastActivityDate': lastActivityDate?.toIso8601String(),
      'totalActivities': totalActivities,
    };
  }

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      currentStreak: json['currentStreak'] as int? ?? 0,
      longestStreak: json['longestStreak'] as int? ?? 0,
      lastActivityDate: json['lastActivityDate'] != null
          ? DateTime.parse(json['lastActivityDate'] as String)
          : null,
      totalActivities: json['totalActivities'] as int? ?? 0,
    );
  }
}
