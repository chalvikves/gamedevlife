import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/activity_category.dart';
import '../data/services/storage_service.dart';

final categoriesProvider = StateNotifierProvider<CategoriesNotifier, List<ActivityCategory>>((ref) {
  return CategoriesNotifier();
});

class CategoriesNotifier extends StateNotifier<List<ActivityCategory>> {
  CategoriesNotifier() : super([]) {
    _loadCategories();
  }

  void _loadCategories() {
    state = StorageService.getAllCategories();
  }

  ActivityCategory? getCategory(String id) {
    try {
      return state.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  void refresh() {
    _loadCategories();
  }
}
