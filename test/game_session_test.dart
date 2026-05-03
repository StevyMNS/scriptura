import 'package:flutter_test/flutter_test.dart';
import 'package:scriptura/features/quiz/domain/game_session.dart';
import 'package:scriptura/features/quiz/domain/question.dart';

void main() {
  group('GameSession', () {
    const question1 = Question(
      id: 'q1',
      type: QuestionType.whoAmI,
      question: 'Question 1?',
      hints: ['Hint 1'],
      answer: 'Answer 1',
      acceptedAnswers: [],
      verseReference: 'Ref 1',
      fullVerse: 'Full verse 1',
      explanation: 'Explanation 1',
      category: 'Cat 1',
      difficulty: QuestionDifficulty.easy,
    );

    const question2 = Question(
      id: 'q2',
      type: QuestionType.trueFalse,
      question: 'Question 2?',
      hints: ['Hint 2'],
      answer: 'faux',
      acceptedAnswers: ['non'],
      verseReference: 'Ref 2',
      fullVerse: 'Full verse 2',
      explanation: 'Explanation 2',
      category: 'Cat 2',
      difficulty: QuestionDifficulty.medium,
    );

    test('initializes with default values', () {
      const session = GameSession(questions: [question1]);

      expect(session.score, 0);
      expect(session.currentQuestionIndex, 0);
      expect(session.correctAnswers, 0);
      expect(session.answers, isEmpty);
      expect(session.totalQuestions, 1);
      expect(session.isFinished, false);
    });

    test('currentQuestion returns first question', () {
      const session = GameSession(questions: [question1, question2]);

      expect(session.currentQuestion, question1);
    });

    test('currentQuestion returns null when finished', () {
      const session = GameSession(
        questions: [question1],
        currentQuestionIndex: 1,
      );

      expect(session.currentQuestion, isNull);
    });

    test('isFinished is true when index exceeds total', () {
      const session = GameSession(
        questions: [question1],
        currentQuestionIndex: 1,
      );

      expect(session.isFinished, true);
    });

    group('stars', () {
      test('returns 0 stars when no correct answers', () {
        const session = GameSession(
          questions: [question1, question2],
          correctAnswers: 0,
        );

        expect(session.stars, 0);
      });

      test('returns 1 star when ratio > 0 and < 0.65', () {
        const session = GameSession(
          questions: [question1, question2, question1, question2],
          correctAnswers: 1,
        );

        expect(session.stars, 1);
      });

      test('returns 2 stars when ratio >= 0.65 and < 0.9', () {
        const session = GameSession(
          questions: [question1, question1, question1, question1],
          correctAnswers: 3,
        );

        expect(session.stars, 2);
      });

      test('returns 3 stars when ratio >= 0.9', () {
        const session = GameSession(
          questions: [question1, question1, question1, question1, question1],
          correctAnswers: 5,
        );

        expect(session.stars, 3);
      });

      test('returns 0 stars when totalQuestions is 0', () {
        const session = GameSession(
          questions: [],
          correctAnswers: 0,
        );

        expect(session.stars, 0);
      });
    });

    group('answerCurrent', () {
      test('records correct answer and updates score', () {
        const session = GameSession(questions: [question1]);

        final next = session.answerCurrent(
          userAnswer: 'Answer 1',
          isCorrect: true,
          points: 100,
          visibleHintCount: 0,
        );

        expect(next.score, 100);
        expect(next.correctAnswers, 1);
        expect(next.currentQuestionIndex, 1);
        expect(next.answers.length, 1);
        expect(next.answers.first.isCorrect, true);
        expect(next.answers.first.points, 100);
      });

      test('records incorrect answer without points', () {
        const session = GameSession(questions: [question1]);

        final next = session.answerCurrent(
          userAnswer: 'Wrong',
          isCorrect: false,
          points: 0,
          visibleHintCount: 2,
        );

        expect(next.score, 0);
        expect(next.correctAnswers, 0);
        expect(next.answers.first.isCorrect, false);
        expect(next.answers.first.points, 0);
      });

      test('does not mutate original session', () {
        const session = GameSession(questions: [question1]);

        session.answerCurrent(
          userAnswer: 'Answer 1',
          isCorrect: true,
          points: 100,
          visibleHintCount: 0,
        );

        expect(session.score, 0);
        expect(session.currentQuestionIndex, 0);
      });

      test('returns same session when currentQuestion is null', () {
        const session = GameSession(
          questions: [question1],
          currentQuestionIndex: 1,
        );

        final next = session.answerCurrent(
          userAnswer: 'Any',
          isCorrect: true,
          points: 100,
          visibleHintCount: 0,
        );

        expect(identical(next, session), true);
      });
    });
  });

  group('AnswerResult', () {
    const question = Question(
      id: 'q1',
      type: QuestionType.whoAmI,
      question: 'Question?',
      hints: ['Hint'],
      answer: 'Answer',
      acceptedAnswers: [],
      verseReference: 'Ref',
      fullVerse: 'Full verse',
      explanation: 'Explanation',
      category: 'Cat',
      difficulty: QuestionDifficulty.easy,
    );

    test('stores all properties correctly', () {
      const result = AnswerResult(
        question: question,
        userAnswer: 'My answer',
        isCorrect: true,
        points: 80,
        visibleHintCount: 1,
      );

      expect(result.question, question);
      expect(result.userAnswer, 'My answer');
      expect(result.isCorrect, true);
      expect(result.points, 80);
      expect(result.visibleHintCount, 1);
    });
  });
}