import 'package:hive/hive.dart';

import '../storage/hive_boxes.dart';

class AppPreferencesRepository {
  AppPreferencesRepository(this._box);

  static const _onboardingCompletedKey = 'onboardingCompleted';
  final Box<dynamic> _box;

  factory AppPreferencesRepository.fromHive() {
    return AppPreferencesRepository(Hive.box<dynamic>(HiveBoxes.meta));
  }

  bool get isOnboardingCompleted {
    return (_box.get(_onboardingCompletedKey) as bool?) ?? false;
  }

  Future<void> completeOnboarding() {
    return _box.put(_onboardingCompletedKey, true);
  }
}
