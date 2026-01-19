import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/life_rule.dart';
import '../data/services/storage_service.dart';

final lifeRulesProvider =
    StateNotifierProvider<LifeRulesNotifier, List<LifeRule>>((ref) {
  return LifeRulesNotifier();
});

class LifeRulesNotifier extends StateNotifier<List<LifeRule>> {
  LifeRulesNotifier() : super([]) {
    _loadLifeRules();
  }

  void _loadLifeRules() {
    state = StorageService.getAllLifeRules();
  }

  Future<void> checkAndUnlockRules() async {
    await StorageService.checkAndUnlockRules();
    _loadLifeRules();
  }

  List<LifeRule> get unlockedRules => state.where((r) => r.unlocked).toList();

  List<LifeRule> get lockedRules => state.where((r) => !r.unlocked).toList();

  int get unlockedCount => unlockedRules.length;

  int get totalCount => state.length;

  LifeRule? get randomUnlockedRule {
    final unlocked = unlockedRules;
    if (unlocked.isEmpty) return null;
    unlocked.shuffle();
    return unlocked.first;
  }

  void refresh() {
    _loadLifeRules();
  }
}
