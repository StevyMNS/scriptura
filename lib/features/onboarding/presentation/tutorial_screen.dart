import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/scriptura_shell.dart';
import '../../home/presentation/home_screen.dart';
import '../../quiz/presentation/quiz_screen.dart';

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  static const route = '/tutorial';

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  int _step = 0;

  static const _steps = [
    _TutorialStep(
      title: '1. Lis la question',
      body:
          'Chaque manche commence avec une question. Plus tu réponds tôt, plus le score potentiel est élevé.',
      score: '100 pts',
    ),
    _TutorialStep(
      title: '2. Observe les indices',
      body:
          'Un indice apparaît toutes les 5 secondes. Il aide à apprendre, mais réduit les points disponibles.',
      score: '80 / 50 / 20 pts',
    ),
    _TutorialStep(
      title: '3. Comprends après coup',
      body:
          'Après la partie, Scriptura affiche la bonne réponse et une explication simple pour progresser.',
      score: 'XP + niveau',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final step = _steps[_step];
    final isLast = _step == _steps.length - 1;

    return Scaffold(
      appBar: AppBar(title: const Text('Didacticiel')),
      body: ScripturaShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 240),
              child: _TutorialCard(step: step, key: ValueKey(step.title)),
            ),
            const SizedBox(height: 18),
            _FakeQuestionPreview(revealedHints: _step),
            const Spacer(),
            FilledButton(
              onPressed: () {
                if (isLast) {
                  context.go(QuizScreen.route);
                  return;
                }
                setState(() => _step++);
              },
              child: Text(isLast ? 'Faire ma première partie' : 'Suivant'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => context.go(HomeScreen.route),
              child: const Text('Retour à l’accueil'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TutorialStep {
  const _TutorialStep({
    required this.title,
    required this.body,
    required this.score,
  });

  final String title;
  final String body;
  final String score;
}

class _TutorialCard extends StatelessWidget {
  const _TutorialCard({required this.step, super.key});

  final _TutorialStep step;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outline),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            step.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            step.body,
            style: const TextStyle(color: AppColors.muted, height: 1.45),
          ),
          const SizedBox(height: 14),
          Text(
            step.score,
            style: const TextStyle(
              color: AppColors.goldSoft,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _FakeQuestionPreview extends StatelessWidget {
  const _FakeQuestionPreview({required this.revealedHints});

  final int revealedHints;

  @override
  Widget build(BuildContext context) {
    const hints = [
      'Je suis un berger devenu roi.',
      'J’ai affronté Goliath.',
      'Plusieurs psaumes me sont attribués.',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.night,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Qui suis-je ?',
            style: TextStyle(color: AppColors.goldSoft),
          ),
          const SizedBox(height: 10),
          Text(
            'J’ai été choisi par Dieu après Saul.',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < hints.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                i <= revealedHints ? hints[i] : 'Indice ${i + 1} verrouillé',
                style: TextStyle(
                  color: i <= revealedHints ? AppColors.text : AppColors.muted,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
