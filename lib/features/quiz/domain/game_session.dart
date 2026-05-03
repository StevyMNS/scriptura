import 'question.dart';

class AnswerResult {
  const AnswerResult({
    required this.question,
    required this.userAnswer,
    required this.isCorrect,
    required this.points,
    required this.visibleHintCount,
  });

  final Question question;
  final String userAnswer;
  final bool isCorrect;
  final int points;
  final int visibleHintCount;
}

class GameSession {
  const GameSession({
    required this.questions,
    this.score = 0,
    this.currentQuestionIndex = 0,
    this.correctAnswers = 0,
    this.answers = const [],
  });

  final List<Question> questions;
  final int score;
  final int currentQuestionIndex;
  final int correctAnswers;
  final List<AnswerResult> answers;

  int get totalQuestions => questions.length;
  bool get isFinished => currentQuestionIndex >= totalQuestions;
  Question? get currentQuestion =>
      isFinished ? null : questions[currentQuestionIndex];
  int get stars {
    if (totalQuestions == 0) return 0;
    final ratio = correctAnswers / totalQuestions;
    if (ratio >= 0.9) return 3;
    if (ratio >= 0.65) return 2;
    if (ratio > 0) return 1;
    return 0;
  }

  GameSession answerCurrent({
    required String userAnswer,
    required bool isCorrect,
    required int points,
    required int visibleHintCount,
  }) {
    final question = currentQuestion;
    if (question == null) return this;

    final result = AnswerResult(
      question: question,
      userAnswer: userAnswer,
      isCorrect: isCorrect,
      points: points,
      visibleHintCount: visibleHintCount,
    );

    return GameSession(
      questions: questions,
      score: score + points,
      currentQuestionIndex: currentQuestionIndex + 1,
      correctAnswers: correctAnswers + (isCorrect ? 1 : 0),
      answers: [...answers, result],
    );
  }
}
