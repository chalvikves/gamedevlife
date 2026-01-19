import 'package:hive_flutter/hive_flutter.dart';
import '../models/activity.dart';
import '../models/activity_category.dart';
import '../models/skill.dart';
import '../models/user_stats.dart';
import '../models/achievement.dart';
import '../models/life_rule.dart';

class StorageService {
  static const String activitiesBox = 'activities';
  static const String categoriesBox = 'categories';
  static const String skillsBox = 'skills';
  static const String userStatsBox = 'userStats';
  static const String achievementsBox = 'achievements';
  static const String lifeRulesBox = 'lifeRules';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(ActivityAdapter());
    Hive.registerAdapter(ActivityCategoryAdapter());
    Hive.registerAdapter(SkillAdapter());
    Hive.registerAdapter(UserStatsAdapter());
    Hive.registerAdapter(AchievementAdapter());
    Hive.registerAdapter(LifeRuleAdapter());

    // Open boxes
    await Hive.openBox<Activity>(activitiesBox);
    await Hive.openBox<ActivityCategory>(categoriesBox);
    await Hive.openBox<Skill>(skillsBox);
    await Hive.openBox<UserStats>(userStatsBox);
    await Hive.openBox<Achievement>(achievementsBox);
    await Hive.openBox<LifeRule>(lifeRulesBox);

    // Initialize default data if needed
    await _initializeDefaults();
  }

  static Future<void> _initializeDefaults() async {
    // Initialize default categories
    final categoriesBox = Hive.box<ActivityCategory>(StorageService.categoriesBox);
    if (categoriesBox.isEmpty) {
      for (final category in ActivityCategory.defaults) {
        await categoriesBox.put(category.id, category);
      }
    }

    // Initialize default achievements
    final achievementsBox = Hive.box<Achievement>(StorageService.achievementsBox);
    if (achievementsBox.isEmpty) {
      for (final achievement in Achievement.defaults) {
        await achievementsBox.put(achievement.id, achievement);
      }
    }

    // Initialize user stats if needed
    final userStatsBox = Hive.box<UserStats>(StorageService.userStatsBox);
    if (userStatsBox.isEmpty) {
      await userStatsBox.put('stats', UserStats());
    }

    // Initialize skills for default categories
    final skillsBox = Hive.box<Skill>(StorageService.skillsBox);
    if (skillsBox.isEmpty) {
      for (final category in ActivityCategory.defaults) {
        await skillsBox.put(category.id, Skill(categoryId: category.id));
      }
    }

    // Initialize life rules
    final lifeRulesBox = Hive.box<LifeRule>(StorageService.lifeRulesBox);
    if (lifeRulesBox.isEmpty) {
      for (final rule in LifeRule.defaults) {
        await lifeRulesBox.put(rule.id, rule);
      }
    }
  }

  // Activities
  static Box<Activity> getActivitiesBox() => Hive.box<Activity>(activitiesBox);

  static Future<void> saveActivity(Activity activity) async {
    final box = getActivitiesBox();
    await box.put(activity.id, activity);
  }

  static List<Activity> getAllActivities() {
    return getActivitiesBox().values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  static List<Activity> getActivitiesForDate(DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return getAllActivities().where((a) =>
      a.timestamp.isAfter(startOfDay) && a.timestamp.isBefore(endOfDay)
    ).toList();
  }

  // Categories
  static Box<ActivityCategory> getCategoriesBox() => Hive.box<ActivityCategory>(categoriesBox);

  static List<ActivityCategory> getAllCategories() {
    return getCategoriesBox().values.where((c) => c.isActive).toList();
  }

  static ActivityCategory? getCategory(String id) {
    return getCategoriesBox().get(id);
  }

  // Skills
  static Box<Skill> getSkillsBox() => Hive.box<Skill>(skillsBox);

  static List<Skill> getAllSkills() {
    return getSkillsBox().values.toList();
  }

  static Skill? getSkill(String categoryId) {
    return getSkillsBox().get(categoryId);
  }

  static Future<void> updateSkill(Skill skill) async {
    await getSkillsBox().put(skill.categoryId, skill);
  }

  // User Stats
  static Box<UserStats> getUserStatsBox() => Hive.box<UserStats>(userStatsBox);

  static UserStats getUserStats() {
    return getUserStatsBox().get('stats') ?? UserStats();
  }

  static Future<void> updateUserStats(UserStats stats) async {
    await getUserStatsBox().put('stats', stats);
  }

  // Achievements
  static Box<Achievement> getAchievementsBox() => Hive.box<Achievement>(achievementsBox);

  static List<Achievement> getAllAchievements() {
    return getAchievementsBox().values.toList();
  }

  static Future<void> unlockAchievement(String id) async {
    final box = getAchievementsBox();
    final achievement = box.get(id);
    if (achievement != null && !achievement.unlocked) {
      await box.put(id, achievement.unlock());
    }
  }

  // Calculate overall character level
  static int getCharacterLevel() {
    final skills = getAllSkills();
    if (skills.isEmpty) return 0;
    final totalLevels = skills.fold<int>(0, (sum, s) => sum + s.level);
    return totalLevels ~/ skills.length;
  }

  // Life Rules
  static Box<LifeRule> getLifeRulesBox() => Hive.box<LifeRule>(lifeRulesBox);

  static List<LifeRule> getAllLifeRules() {
    return getLifeRulesBox().values.toList()
      ..sort((a, b) => a.number.compareTo(b.number));
  }

  static List<LifeRule> getUnlockedLifeRules() {
    return getAllLifeRules().where((r) => r.unlocked).toList();
  }

  static LifeRule? getRandomUnlockedRule() {
    final unlocked = getUnlockedLifeRules();
    if (unlocked.isEmpty) return null;
    unlocked.shuffle();
    return unlocked.first;
  }

  static Future<void> unlockLifeRule(String id) async {
    final box = getLifeRulesBox();
    final rule = box.get(id);
    if (rule != null && !rule.unlocked) {
      await box.put(id, rule.unlock());
    }
  }

  static Future<void> checkAndUnlockRules() async {
    final level = getCharacterLevel();
    final box = getLifeRulesBox();
    for (final rule in box.values) {
      if (!rule.unlocked && rule.unlockLevel <= level) {
        await box.put(rule.id, rule.unlock());
      }
    }
  }
}
