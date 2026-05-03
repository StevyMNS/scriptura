import 'package:hive/hive.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/storage/hive_boxes.dart';
import '../domain/question.dart';
import 'question_model.dart';

class QuestionRepository {
  QuestionRepository(this._box);

  final Box<QuestionModel> _box;

  factory QuestionRepository.fromHive() {
    return QuestionRepository(Hive.box<QuestionModel>(HiveBoxes.questions));
  }

  Future<List<Question>> getQuestions() async {
    try {
      final questions = _box.values.toList(growable: true)..shuffle();
      return questions.take(AppConstants.questionsPerSession).toList();
    } catch (e) {
      return [];
    }
  }
}
