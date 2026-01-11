import 'package:hive/hive.dart';

part 'activity.adapter.dart';

@HiveType(typeId: 1)
class Activity extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String categoryId;

  @HiveField(2)
  final int durationMinutes;

  @HiveField(3)
  final int pointsEarned;

  @HiveField(4)
  final DateTime timestamp;

  @HiveField(5)
  final String? notes;

  Activity({
    required this.id,
    required this.categoryId,
    required this.durationMinutes,
    required this.pointsEarned,
    required this.timestamp,
    this.notes,
  });

  /// Calculate points based on duration
  static int calculatePoints(int durationMinutes, {double streakMultiplier = 1.0}) {
    int basePoints;
    if (durationMinutes < 15) {
      basePoints = 1;
    } else if (durationMinutes < 30) {
      basePoints = 2;
    } else if (durationMinutes < 60) {
      basePoints = 3;
    } else {
      basePoints = 4;
    }
    return (basePoints * streakMultiplier).round();
  }

  Activity copyWith({
    String? id,
    String? categoryId,
    int? durationMinutes,
    int? pointsEarned,
    DateTime? timestamp,
    String? notes,
  }) {
    return Activity(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      pointsEarned: pointsEarned ?? this.pointsEarned,
      timestamp: timestamp ?? this.timestamp,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'categoryId': categoryId,
      'durationMinutes': durationMinutes,
      'pointsEarned': pointsEarned,
      'timestamp': timestamp.toIso8601String(),
      'notes': notes,
    };
  }

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      durationMinutes: json['durationMinutes'] as int,
      pointsEarned: json['pointsEarned'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
      notes: json['notes'] as String?,
    );
  }
}
