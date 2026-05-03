import 'package:hive_flutter/hive_flutter.dart';

import '../../features/progression/data/user_progress_model.dart';
import '../../features/quiz/data/local/mock_questions.dart';
import '../../features/quiz/data/question_model.dart';
import '../constants/app_constants.dart';
import 'hive_boxes.dart';

class HiveBootstrap {
  const HiveBootstrap._();

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(QuestionTypeAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(QuestionDifficultyAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(QuestionModelAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(UserProgressModelAdapter());
    }

    final metaBox = await Hive.openBox<dynamic>(HiveBoxes.meta);
    final questionBox = await Hive.openBox<QuestionModel>(HiveBoxes.questions);
    await Hive.openBox<UserProgressModel>(HiveBoxes.progress);

    final currentVersion = metaBox.get('questionPackVersion') as int?;
    if (currentVersion != AppConstants.questionPackVersion ||
        questionBox.isEmpty) {
      await questionBox.clear();
      await questionBox.addAll(mockQuestions);
      await metaBox.put(
        'questionPackVersion',
        AppConstants.questionPackVersion,
      );
    }
  }
}
