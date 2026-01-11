import 'package:flutter/material.dart';

/// App color palette - Orange accent theme
class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF0D0D0D);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color surfaceElevated = Color(0xFF252525);

  // Primary accent
  static const Color primary = Color(0xFFFF8C00);
  static const Color primaryLight = Color(0xFFFFB347);

  // Icons
  static const Color iconInactive = Color(0xFF6B6B6B);
  static const Color iconActive = Color(0xFFB0B0B0);

  // Text
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFF9E9E9E);

  // Status colors
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFFB300);

  // Activity category colors
  static const Color fitness = Color(0xFFFF8C00);
  static const Color meditation = Color(0xFF26A69A);
  static const Color journaling = Color(0xFFD4A574);
  static const Color work = Color(0xFF5C7C99);

  // Get category color by name
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'fitness':
      case 'training':
        return fitness;
      case 'meditation':
      case 'mindfulness':
        return meditation;
      case 'journaling':
      case 'reflection':
        return journaling;
      case 'work':
      case 'productivity':
        return work;
      default:
        return primary;
    }
  }
}
