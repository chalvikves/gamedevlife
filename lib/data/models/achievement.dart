import 'package:hive/hive.dart';

part 'achievement.adapter.dart';

@HiveType(typeId: 4)
class Achievement extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String icon;

  @HiveField(4)
  final bool unlocked;

  @HiveField(5)
  final DateTime? unlockedAt;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.unlocked = false,
    this.unlockedAt,
  });

  Achievement unlock() {
    return copyWith(
      unlocked: true,
      unlockedAt: DateTime.now(),
    );
  }

  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    String? icon,
    bool? unlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      unlocked: unlocked ?? this.unlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'unlocked': unlocked,
      'unlockedAt': unlockedAt?.toIso8601String(),
    };
  }

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      unlocked: json['unlocked'] as bool? ?? false,
      unlockedAt: json['unlockedAt'] != null
          ? DateTime.parse(json['unlockedAt'] as String)
          : null,
    );
  }

  // Default achievements
  static List<Achievement> get defaults => [
        Achievement(
          id: 'first_activity',
          title: 'First Step',
          description: 'Complete your first activity',
          icon: 'play_arrow',
        ),
        Achievement(
          id: 'streak_3',
          title: 'Consistent',
          description: 'Maintain a 3-day streak',
          icon: 'local_fire_department',
        ),
        Achievement(
          id: 'streak_7',
          title: 'On Fire',
          description: 'Maintain a 7-day streak',
          icon: 'whatshot',
        ),
        Achievement(
          id: 'streak_30',
          title: 'Unstoppable',
          description: 'Maintain a 30-day streak',
          icon: 'emoji_events',
        ),
        Achievement(
          id: 'level_5',
          title: 'Rising Star',
          description: 'Reach character level 5',
          icon: 'star',
        ),
        Achievement(
          id: 'level_10',
          title: 'Dedicated',
          description: 'Reach character level 10',
          icon: 'star_half',
        ),
        Achievement(
          id: 'all_categories',
          title: 'Well Rounded',
          description: 'Log activities in all default categories',
          icon: 'all_inclusive',
        ),
        Achievement(
          id: 'activities_10',
          title: 'Getting Started',
          description: 'Complete 10 activities',
          icon: 'looks_one',
        ),
        Achievement(
          id: 'activities_50',
          title: 'Making Progress',
          description: 'Complete 50 activities',
          icon: 'trending_up',
        ),
        Achievement(
          id: 'activities_100',
          title: 'Centurion',
          description: 'Complete 100 activities',
          icon: 'military_tech',
        ),
      ];
}
