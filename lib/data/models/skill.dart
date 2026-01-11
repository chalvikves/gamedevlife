import 'dart:math';
import 'package:hive/hive.dart';

part 'skill.adapter.dart';

@HiveType(typeId: 2)
class Skill extends HiveObject {
  @HiveField(0)
  final String categoryId;

  @HiveField(1)
  final int totalPoints;

  Skill({
    required this.categoryId,
    this.totalPoints = 0,
  });

  /// Calculate level from points
  /// Formula: pointsRequired = 10 * (1.5 ^ (level - 1))
  /// Level thresholds: Lv1=10, Lv2=25, Lv3=50, Lv4=100, Lv5=200...
  int get level {
    if (totalPoints < 10) return 0;
    // Inverse of points formula to get level
    // totalPoints = 10 * (1.5^(level-1) - 1) / (1.5 - 1) approximately
    // Simplified: level = 1 + log(totalPoints/10 + 1) / log(1.5)
    return 1 + (log(totalPoints / 10 + 1) / log(1.5)).floor();
  }

  /// Points required for current level
  int get pointsForCurrentLevel {
    if (level == 0) return 0;
    return _pointsRequiredForLevel(level);
  }

  /// Points required for next level
  int get pointsForNextLevel {
    return _pointsRequiredForLevel(level + 1);
  }

  /// Progress to next level (0.0 to 1.0)
  double get progressToNextLevel {
    final currentLevelPoints = pointsForCurrentLevel;
    final nextLevelPoints = pointsForNextLevel;
    final pointsIntoLevel = totalPoints - currentLevelPoints;
    final pointsNeeded = nextLevelPoints - currentLevelPoints;
    return pointsNeeded > 0 ? (pointsIntoLevel / pointsNeeded).clamp(0.0, 1.0) : 0.0;
  }

  /// Calculate points required for a given level
  static int _pointsRequiredForLevel(int level) {
    if (level <= 0) return 0;
    if (level == 1) return 10;
    // Cumulative points: sum of 10 * 1.5^(i-1) for i from 1 to level-1
    // = 10 * (1.5^(level-1) - 1) / (1.5 - 1)
    return (10 * (pow(1.5, level - 1) - 1) / 0.5).round();
  }

  Skill copyWith({
    String? categoryId,
    int? totalPoints,
  }) {
    return Skill(
      categoryId: categoryId ?? this.categoryId,
      totalPoints: totalPoints ?? this.totalPoints,
    );
  }

  Skill addPoints(int points) {
    return copyWith(totalPoints: totalPoints + points);
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'totalPoints': totalPoints,
    };
  }

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      categoryId: json['categoryId'] as String,
      totalPoints: json['totalPoints'] as int? ?? 0,
    );
  }
}
