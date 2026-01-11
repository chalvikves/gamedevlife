import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'activity_category.adapter.dart';

@HiveType(typeId: 0)
class ActivityCategory extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String icon;

  @HiveField(3)
  final int colorValue;

  @HiveField(4)
  final bool isDefault;

  @HiveField(5)
  final bool isActive;

  ActivityCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorValue,
    this.isDefault = false,
    this.isActive = true,
  });

  Color get color => Color(colorValue);

  ActivityCategory copyWith({
    String? id,
    String? name,
    String? icon,
    int? colorValue,
    bool? isDefault,
    bool? isActive,
  }) {
    return ActivityCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorValue: colorValue ?? this.colorValue,
      isDefault: isDefault ?? this.isDefault,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'colorValue': colorValue,
      'isDefault': isDefault,
      'isActive': isActive,
    };
  }

  factory ActivityCategory.fromJson(Map<String, dynamic> json) {
    return ActivityCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      colorValue: json['colorValue'] as int,
      isDefault: json['isDefault'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  // Default categories
  static List<ActivityCategory> get defaults => [
        ActivityCategory(
          id: 'fitness',
          name: 'Fitness',
          icon: 'fitness_center',
          colorValue: 0xFFFF8C00,
          isDefault: true,
        ),
        ActivityCategory(
          id: 'meditation',
          name: 'Meditation',
          icon: 'self_improvement',
          colorValue: 0xFF26A69A,
          isDefault: true,
        ),
        ActivityCategory(
          id: 'journaling',
          name: 'Journaling',
          icon: 'book',
          colorValue: 0xFFD4A574,
          isDefault: true,
        ),
        ActivityCategory(
          id: 'work',
          name: 'Work',
          icon: 'work',
          colorValue: 0xFF5C7C99,
          isDefault: true,
        ),
      ];
}
