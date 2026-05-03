class UserProgress {
  const UserProgress({
    required this.level,
    required this.xp,
    required this.unlockedCategories,
    required this.totalScore,
  });

  final int level;
  final int xp;
  final List<String> unlockedCategories;
  final int totalScore;

  UserProgress copyWith({
    int? level,
    int? xp,
    List<String>? unlockedCategories,
    int? totalScore,
  }) {
    return UserProgress(
      level: level ?? this.level,
      xp: xp ?? this.xp,
      unlockedCategories: unlockedCategories ?? this.unlockedCategories,
      totalScore: totalScore ?? this.totalScore,
    );
  }
}
