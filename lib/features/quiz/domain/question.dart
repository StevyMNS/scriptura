enum QuestionType {
  whoAmI,
  completeVerse,
  trueFalse,
}

enum QuestionDifficulty {
  easy,
  medium,
  hard,
}

class Question {
  const Question({
    required this.id,
    required this.type,
    required this.question,
    required this.hints,
    required this.answer,
    required this.acceptedAnswers,
    required this.verseReference,
    required this.fullVerse,
    required this.explanation,
    required this.category,
    required this.difficulty,
  });

  final String id;
  final QuestionType type;
  final String question;
  final List<String> hints;
  final String answer;
  final List<String> acceptedAnswers;
  final String verseReference;
  final String fullVerse;
  final String explanation;
  final String category;
  final QuestionDifficulty difficulty;
}
