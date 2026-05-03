import 'question.dart';

class QuizEngine {
  const QuizEngine();

  int calculateScore(int visibleHintCount) {
    return switch (visibleHintCount.clamp(0, 3)) {
      0 => 100,
      1 => 80,
      2 => 50,
      _ => 20,
    };
  }

  bool validateAnswer(Question question, String rawAnswer) {
    if (question.type == QuestionType.trueFalse) {
      return _normalizeBoolean(rawAnswer) == _normalizeBoolean(question.answer);
    }
    final normalizedAnswer = _normalize(rawAnswer);
    final acceptedAnswers = {
      question.answer,
      ...question.acceptedAnswers,
    }.map(_normalize);
    return acceptedAnswers.contains(normalizedAnswer);
  }

  String _normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(RegExp(r'[éèêë]'), 'e')
        .replaceAll(RegExp(r'[àâä]'), 'a')
        .replaceAll(RegExp(r'[ïî]'), 'i')
        .replaceAll(RegExp(r'[ôö]'), 'o')
        .replaceAll(RegExp(r'[ûüù]'), 'u')
        .replaceAll('ÿ', 'y')
        .replaceAll('æ', 'ae')
        .replaceAll('œ', 'oe')
        .replaceAll('ç', 'c');
  }

  String _normalizeBoolean(String value) {
    final normalized = _normalize(value);
    if (normalized == 'vrai' || normalized == 'true' || normalized == 'oui') {
      return 'true';
    }
    if (normalized == 'faux' || normalized == 'false' || normalized == 'non') {
      return 'false';
    }
    return normalized;
  }
}
