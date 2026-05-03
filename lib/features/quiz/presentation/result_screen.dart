import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/scriptura_shell.dart';
import '../../../shared/widgets/stat_tile.dart';
import '../../home/presentation/home_screen.dart';
import '../../progression/application/progression_providers.dart';
import '../application/quiz_controller.dart';

class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key});

  static const route = '/result';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quiz = ref.watch(quizControllerProvider).valueOrNull;
    final session = quiz?.session;
    final progress = ref.watch(userProgressControllerProvider);
    final gainedXp =
        (session?.correctAnswers ?? 0) * AppConstants.xpPerCorrectAnswer;

    return Scaffold(
      appBar: AppBar(title: const Text('Résultats')),
      body: ScripturaShell(
        child: session == null
            ? const Center(child: Text('Aucune partie terminée'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: StatTile(
                          label: 'Score',
                          value: '${session.score}',
                          icon: Icons.bolt_outlined,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatTile(
                          label: 'Bonnes réponses',
                          value:
                              '${session.correctAnswers}/${session.totalQuestions}',
                          icon: Icons.check_circle_outline_rounded,
                          accentColor: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.night.withValues(alpha: 0.86),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.gold.withValues(alpha: 0.32),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.gold.withValues(alpha: 0.08),
                          blurRadius: 24,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(child: _Stars(count: session.stars)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '+$gainedXp XP',
                              style: const TextStyle(
                                color: AppColors.goldSoft,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Niveau ${progress.level}',
                              style: const TextStyle(color: AppColors.muted),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Explications',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: session.answers.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final answer = session.answers[index];
                        return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                            color: AppColors.surface.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: answer.isCorrect
                                  ? AppColors.success
                                  : AppColors.danger,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    answer.isCorrect
                                        ? Icons.check_circle_outline_rounded
                                        : Icons.info_outline_rounded,
                                    color: answer.isCorrect
                                        ? AppColors.success
                                        : AppColors.danger,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    answer.isCorrect
                                        ? '+${answer.points} pts'
                                        : 'À revoir',
                                    style: TextStyle(
                                      color: answer.isCorrect
                                          ? AppColors.success
                                          : AppColors.danger,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                answer.question.question,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text('Réponse : ${answer.question.answer}'),
                              const SizedBox(height: 6),
                              Text(
                                answer.question.explanation,
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {
                      ref.read(quizControllerProvider.notifier).restart();
                      context.go(HomeScreen.route);
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.home_outlined),
                        SizedBox(width: 8),
                        Text('Retour à l’accueil'),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < 3; index++)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Icon(
              index < count ? Icons.star_rounded : Icons.star_outline_rounded,
              color: AppColors.gold,
              size: 34,
            ),
          ),
      ],
    );
  }
}
