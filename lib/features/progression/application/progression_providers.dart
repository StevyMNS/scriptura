import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../data/user_progress_repository.dart';
import '../domain/user_progress.dart';

final userProgressRepositoryProvider = Provider<UserProgressRepository>((ref) {
  return UserProgressRepository.fromHive();
});

final userProgressControllerProvider =
    NotifierProvider<UserProgressController, UserProgress>(
  UserProgressController.new,
);

const _categoryUnlockLevels = {
  1: ['Ancien Testament', 'Nouveau Testament', 'Psaumes'],
  3: ['Genese'],
  5: ['Evangiles'],
  7: ['Prophetes'],
  10: ['Epîtres'],
  13: ['Rois', 'Juges'],
  15: ['Actes'],
};

class UserProgressController extends Notifier<UserProgress> {
  @override
  UserProgress build() {
    return ref.read(userProgressRepositoryProvider).getProgress();
  }

  Set<String> _calculateUnlockedCategories(int level) {
    final unlocked = <String>{};
    for (final entry in _categoryUnlockLevels.entries) {
      if (level >= entry.key) {
        unlocked.addAll(entry.value);
      }
    }
    return unlocked;
  }

  Future<void> applySession({
    required int correctAnswers,
    required int score,
  }) async {
    final gainedXp = correctAnswers * AppConstants.xpPerCorrectAnswer;
    final totalXp = state.xp + gainedXp;
    final level = 1 + (totalXp ~/ AppConstants.xpPerLevel);
    final newUnlockedCategories = _calculateUnlockedCategories(level).toList();

    state = state.copyWith(
      xp: totalXp,
      level: level,
      totalScore: state.totalScore + score,
      unlockedCategories: newUnlockedCategories,
    );
    await ref.read(userProgressRepositoryProvider).save(state);
  }
}
