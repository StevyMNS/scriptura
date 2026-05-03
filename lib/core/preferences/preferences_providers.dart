import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_preferences_repository.dart';

final appPreferencesRepositoryProvider =
    Provider<AppPreferencesRepository>((ref) {
  return AppPreferencesRepository.fromHive();
});
