import 'package:flutter_test/flutter_test.dart';
import 'package:scriptura/features/quiz/domain/question.dart';
import 'package:scriptura/features/quiz/domain/quiz_engine.dart';

void main() {
  group('QuizEngine', () {
    const engine = QuizEngine();

    group('calculateScore', () {
      test('returns 100 points before any hint', () {
        expect(engine.calculateScore(0), 100);
      });

      test('returns 80 points with 1 hint visible', () {
        expect(engine.calculateScore(1), 80);
      });

      test('returns 50 points with 2 hints visible', () {
        expect(engine.calculateScore(2), 50);
      });

      test('returns 20 points with 3+ hints visible', () {
        expect(engine.calculateScore(3), 20);
        expect(engine.calculateScore(4), 20);
        expect(engine.calculateScore(10), 20);
      });

      test('clamps negative values to 0', () {
        expect(engine.calculateScore(-1), 100);
      });
    });

    group('validateAnswer', () {
      const whoAmIQuestion = Question(
        id: 'q1',
        type: QuestionType.whoAmI,
        question: 'Who am I?',
        hints: ['Hint 1'],
        answer: 'Moise',
        acceptedAnswers: ['Moses'],
        verseReference: 'Exode 3',
        fullVerse: 'Full verse',
        explanation: 'Explanation',
        category: 'AT',
        difficulty: QuestionDifficulty.easy,
      );

      const trueFalseQuestion = Question(
        id: 'q2',
        type: QuestionType.trueFalse,
        question: 'True or false?',
        hints: [],
        answer: 'faux',
        acceptedAnswers: ['non'],
        verseReference: 'Actes 9',
        fullVerse: 'Full verse',
        explanation: 'Explanation',
        category: 'NT',
        difficulty: QuestionDifficulty.easy,
      );

      test('accepts exact answer for whoAmI', () {
        expect(engine.validateAnswer(whoAmIQuestion, 'Moise'), true);
      });

      test('accepts acceptedAnswers for whoAmI', () {
        expect(engine.validateAnswer(whoAmIQuestion, 'Moses'), true);
      });

      test('is case insensitive', () {
        expect(engine.validateAnswer(whoAmIQuestion, 'moise'), true);
        expect(engine.validateAnswer(whoAmIQuestion, 'MOISE'), true);
      });

      test('trims whitespace', () {
        expect(engine.validateAnswer(whoAmIQuestion, '  Moise  '), true);
      });

      test('rejects wrong answer for whoAmI', () {
        expect(engine.validateAnswer(whoAmIQuestion, 'David'), false);
        expect(engine.validateAnswer(whoAmIQuestion, ''), false);
      });

      test('normalizes accents', () {
        expect(engine.validateAnswer(whoAmIQuestion, 'Moisé'), true);
      });

      test('accepts true variants for true question', () {
        const trueQuestion = Question(
          id: 'q_true',
          type: QuestionType.trueFalse,
          question: 'True or false?',
          hints: [],
          answer: 'vrai',
          acceptedAnswers: ['oui'],
          verseReference: 'Ref',
          fullVerse: 'Full verse',
          explanation: 'Explanation',
          category: 'Cat',
          difficulty: QuestionDifficulty.easy,
        );
        expect(engine.validateAnswer(trueQuestion, 'vrai'), true);
        expect(engine.validateAnswer(trueQuestion, 'true'), true);
        expect(engine.validateAnswer(trueQuestion, 'oui'), true);
      });

      test('accepts faux variants for true false', () {
        expect(engine.validateAnswer(trueFalseQuestion, 'faux'), true);
        expect(engine.validateAnswer(trueFalseQuestion, 'false'), true);
        expect(engine.validateAnswer(trueFalseQuestion, 'non'), true);
      });

      test('rejects wrong boolean answer', () {
        expect(engine.validateAnswer(trueFalseQuestion, 'vrai'), false);
        expect(engine.validateAnswer(trueFalseQuestion, 'faux'), true);
      });

      test('handles completeVerse questions like whoAmI', () {
        const verseQuestion = Question(
          id: 'q3',
          type: QuestionType.completeVerse,
          question: 'Complete: "John 3:16"',
          hints: [],
          answer: 'unique',
          acceptedAnswers: ['fils unique'],
          verseReference: 'Jean 3:16',
          fullVerse: 'Full verse',
          explanation: 'Explanation',
          category: 'NT',
          difficulty: QuestionDifficulty.easy,
        );

        expect(engine.validateAnswer(verseQuestion, 'unique'), true);
        expect(engine.validateAnswer(verseQuestion, 'fils unique'), true);
        expect(engine.validateAnswer(verseQuestion, 'different'), false);
      });
    });

    group('_normalize handles all French accents', () {
      test('normalizes e accents', () {
        expect(
            engine.validateAnswer(
              const Question(
                id: 'q',
                type: QuestionType.whoAmI,
                question: 'Q?',
                hints: [],
                answer: 'test',
                acceptedAnswers: [],
                verseReference: '',
                fullVerse: '',
                explanation: '',
                category: '',
                difficulty: QuestionDifficulty.easy,
              ),
              'tést',
            ),
            true);
      });

      test('normalizes a accents', () {
        expect(
            engine.validateAnswer(
              const Question(
                id: 'q',
                type: QuestionType.whoAmI,
                question: 'Q?',
                hints: [],
                answer: 'ca',
                acceptedAnswers: [],
                verseReference: '',
                fullVerse: '',
                explanation: '',
                category: '',
                difficulty: QuestionDifficulty.easy,
              ),
              'çà',
            ),
            true);
      });
    });
  });
}
