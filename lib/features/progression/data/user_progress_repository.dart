import 'package:hive/hive.dart';

import '../../../core/storage/hive_boxes.dart';
import '../domain/user_progress.dart';
import 'user_progress_model.dart';

class UserProgressRepository {
  UserProgressRepository(this._box);

  static const _progressKey = 'current';
  final Box<UserProgressModel> _box;

  factory UserProgressRepository.fromHive() {
    return UserProgressRepository(
      Hive.box<UserProgressModel>(HiveBoxes.progress),
    );
  }

  UserProgress getProgress() {
    try {
      final progress = _box.get(_progressKey);
      if (progress != null) return progress;
      final initial = UserProgressModel.initial();
      _box.put(_progressKey, initial);
      return initial;
    } catch (e) {
      return UserProgressModel.initial();
    }
  }

  Future<void> save(UserProgress progress) async {
    try {
      await _box.put(_progressKey, UserProgressModel.fromDomain(progress));
    } catch (e) {
      // Silently fail - progress will be saved on next attempt
    }
  }
}
