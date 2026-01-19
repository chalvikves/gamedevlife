import 'package:hive/hive.dart';

part 'life_rule.adapter.dart';

@HiveType(typeId: 5)
class LifeRule extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int number;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final String icon;

  @HiveField(5)
  final int unlockLevel;

  @HiveField(6)
  final bool unlocked;

  LifeRule({
    required this.id,
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    this.unlockLevel = 1,
    this.unlocked = false,
  });

  LifeRule unlock() {
    return copyWith(unlocked: true);
  }

  LifeRule copyWith({
    String? id,
    int? number,
    String? title,
    String? description,
    String? icon,
    int? unlockLevel,
    bool? unlocked,
  }) {
    return LifeRule(
      id: id ?? this.id,
      number: number ?? this.number,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      unlockLevel: unlockLevel ?? this.unlockLevel,
      unlocked: unlocked ?? this.unlocked,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'number': number,
      'title': title,
      'description': description,
      'icon': icon,
      'unlockLevel': unlockLevel,
      'unlocked': unlocked,
    };
  }

  factory LifeRule.fromJson(Map<String, dynamic> json) {
    return LifeRule(
      id: json['id'] as String,
      number: json['number'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      unlockLevel: json['unlockLevel'] as int? ?? 1,
      unlocked: json['unlocked'] as bool? ?? false,
    );
  }

  // The 10 Rules of Life
  static List<LifeRule> get defaults => [
        LifeRule(
          id: 'rule_default_quest',
          number: 1,
          title: 'The Default Questline',
          description:
              "If you don't choose a main quest, the system auto-assigns one. Default questline: school → 9 to 5 → marriage → mortgage → retire. Most players never open the quest log.",
          icon: 'auto_mode',
          unlockLevel: 1,
          unlocked: true,
        ),
        LifeRule(
          id: 'rule_spawn_rng',
          number: 2,
          title: 'Spawn Point RNG',
          description:
              "Your spawn point is pure Random Number Generator. Some players start with more gold. Others roll higher INT, CHA, or luck. Complaining doesn't reroll your character.",
          icon: 'casino',
          unlockLevel: 1,
          unlocked: true,
        ),
        LifeRule(
          id: 'rule_base_stats',
          number: 3,
          title: 'Fixed Base Stats',
          description:
              'Your base stats are fixed at character creation. You roll them once. High INT? Lean into knowledge. High STR? Build something with your strength. Forcing the wrong class drains stamina faster.',
          icon: 'psychology',
          unlockLevel: 2,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_skill_trees',
          number: 4,
          title: 'Customizable Build',
          description:
              'Your build is fully customizable. Base stats are locked. Skill trees are not. You can respec careers, habits and identity, but it costs time, gold and a bit of ego.',
          icon: 'account_tree',
          unlockLevel: 3,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_xp_reps',
          number: 5,
          title: 'XP From Reps Only',
          description:
              'XP only comes from reps. Watching guides ≠ XP. Planning ≠ XP. Only action fills the experience bar.',
          icon: 'fitness_center',
          unlockLevel: 4,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_grinding',
          number: 6,
          title: 'Grinding Beats Talent',
          description:
              'Grinding beats talent builds. Talent is a passive buff. Consistency is a legendary item. Most players quit before the payout.',
          icon: 'repeat',
          unlockLevel: 5,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_multiplayer',
          number: 7,
          title: 'Single-Player Campaign',
          description:
              'This is a single-player campaign with multiplayer modes. You experience the game through your own POV. But guilds, mentors and parties stack powerful buffs if you choose them wisely.',
          icon: 'groups',
          unlockLevel: 6,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_side_quests',
          number: 8,
          title: 'Hidden Perks',
          description:
              "Side quests unlock hidden perks. Health, relationships, curiosity and play don't look productive, but they boost long-term stats and unlock late-game content.",
          icon: 'explore',
          unlockLevel: 7,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_comparison',
          number: 9,
          title: 'Comparison Debuff',
          description:
              'Comparison applies a permanent debuff. Different spawns. Different maps. Different difficulty settings. Focus on your own run.',
          icon: 'visibility_off',
          unlockLevel: 8,
          unlocked: false,
        ),
        LifeRule(
          id: 'rule_win_condition',
          number: 10,
          title: 'Choose Your Ending',
          description:
              'You choose the win condition. There is no global leaderboard. Creative freedom. Mastery. Peace. Pick your ending before the credits roll.',
          icon: 'emoji_events',
          unlockLevel: 10,
          unlocked: false,
        ),
      ];
}
