import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/skill.dart';
import '../data/services/storage_service.dart';

final skillsProvider = StateNotifierProvider<SkillsNotifier, List<Skill>>((ref) {
  return SkillsNotifier();
});

class SkillsNotifier extends StateNotifier<List<Skill>> {
  SkillsNotifier() : super([]) {
    _loadSkills();
  }

  void _loadSkills() {
    state = StorageService.getAllSkills();
  }

  Skill? getSkill(String categoryId) {
    try {
      return state.firstWhere((s) => s.categoryId == categoryId);
    } catch (_) {
      return null;
    }
  }

  Future<void> addPoints(String categoryId, int points) async {
    final skill = getSkill(categoryId);
    if (skill != null) {
      final updatedSkill = skill.addPoints(points);
      await StorageService.updateSkill(updatedSkill);
      _loadSkills();
    }
  }

  int get characterLevel => StorageService.getCharacterLevel();

  void refresh() {
    _loadSkills();
  }
}
