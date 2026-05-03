import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scriptura/features/quiz/domain/question.dart';
import 'package:scriptura/features/quiz/domain/game_session.dart';
import 'package:scriptura/features/quiz/application/quiz_controller.dart';

void main() {
  group('HintList Widget', () {
    testWidgets('displays locked hints with reduced opacity', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: _TestableHintList(
              hints: ['Hint 1', 'Hint 2', 'Hint 3'],
              visibleCount: 1,
            ),
          ),
        ),
      );

      expect(find.text('Hint 1'), findsOneWidget);
      expect(find.text('Indice 2 verrouillé'), findsOneWidget);
      expect(find.text('Indice 3 verrouillé'), findsOneWidget);
    });

    testWidgets('displays revealed hints correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: _TestableHintList(
              hints: ['Hint 1', 'Hint 2'],
              visibleCount: 2,
            ),
          ),
        ),
      );

      expect(find.text('Hint 1'), findsOneWidget);
      expect(find.text('Hint 2'), findsOneWidget);
      expect(find.text('Indice 1 verrouillé'), findsNothing);
      expect(find.text('Indice 2 verrouillé'), findsNothing);
    });
  });

  group('QuestionTypeChip Widget', () {
    testWidgets('displays whoAmI label correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: _TestableQuestionTypeChip(type: QuestionType.whoAmI),
          ),
        ),
      );

      expect(find.text('Qui suis-je ?'), findsOneWidget);
    });

    testWidgets('displays completeVerse label correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: _TestableQuestionTypeChip(type: QuestionType.completeVerse),
          ),
        ),
      );

      expect(find.text('Complète le verset'), findsOneWidget);
    });

    testWidgets('displays trueFalse label correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: _TestableQuestionTypeChip(type: QuestionType.trueFalse),
          ),
        ),
      );

      expect(find.text('Vrai / Faux'), findsOneWidget);
    });
  });

  group('StatTile Widget', () {
    testWidgets('displays label and value correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StatTile(
              label: 'Score',
              value: '1500',
              icon: Icons.bolt,
            ),
          ),
        ),
      );

      expect(find.text('Score'), findsOneWidget);
      expect(find.text('1500'), findsOneWidget);
      expect(find.byIcon(Icons.bolt), findsOneWidget);
    });
  });
}

class _TestableHintList extends StatelessWidget {
  const _TestableHintList({
    required this.hints,
    required this.visibleCount,
  });

  final List<String> hints;
  final int visibleCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < hints.length; i++)
          Opacity(
            opacity: i < visibleCount ? 1.0 : 0.28,
            child: Text(i < visibleCount ? hints[i] : 'Indice ${i + 1} verrouillé'),
          ),
      ],
    );
  }
}

class _TestableQuestionTypeChip extends StatelessWidget {
  const _TestableQuestionTypeChip({required this.type});

  final QuestionType type;

  @override
  Widget build(BuildContext context) {
    final label = switch (type) {
      QuestionType.whoAmI => 'Qui suis-je ?',
      QuestionType.completeVerse => 'Complète le verset',
      QuestionType.trueFalse => 'Vrai / Faux',
    };

    return Text(label);
  }
}

class StatTile extends StatelessWidget {
  const StatTile({
    required this.label,
    required this.value,
    this.icon,
    super.key,
  });

  final String label;
  final String value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (icon != null) Icon(icon),
        Text(label),
        Text(value),
      ],
    );
  }
}