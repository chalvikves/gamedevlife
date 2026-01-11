import 'package:flutter/material.dart';

class IconHelper {
  static IconData getIcon(String iconName) {
    switch (iconName) {
      case 'fitness_center':
        return Icons.fitness_center;
      case 'self_improvement':
        return Icons.self_improvement;
      case 'book':
        return Icons.book;
      case 'work':
        return Icons.work;
      case 'play_arrow':
        return Icons.play_arrow;
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'whatshot':
        return Icons.whatshot;
      case 'emoji_events':
        return Icons.emoji_events;
      case 'star':
        return Icons.star;
      case 'star_half':
        return Icons.star_half;
      case 'all_inclusive':
        return Icons.all_inclusive;
      case 'looks_one':
        return Icons.looks_one;
      case 'trending_up':
        return Icons.trending_up;
      case 'military_tech':
        return Icons.military_tech;
      default:
        return Icons.circle;
    }
  }
}
