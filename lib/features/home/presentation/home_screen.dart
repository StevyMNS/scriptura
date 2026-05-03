import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/scriptura_shell.dart';
import '../../../shared/widgets/stat_tile.dart';
import '../../progression/application/progression_providers.dart';
import '../../onboarding/presentation/tutorial_screen.dart';
import '../../quiz/presentation/quiz_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const route = '/home';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(userProgressControllerProvider);

    return Scaffold(
      body: ScripturaShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.outline),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.08),
                    blurRadius: 28,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HomeBadge(),
                  const SizedBox(height: 18),
                  Text(
                    AppConstants.appName,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Apprends la Bible par sessions courtes, gagne de l’XP et progresse même hors ligne.',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 16,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Niveau',
                    value: '${progress.level}',
                    icon: Icons.workspace_premium_outlined,
                    accentColor: AppColors.teal,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'Score total',
                    value: '${progress.totalScore}',
                    icon: Icons.bolt_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.night.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.trending_up_rounded,
                        color: AppColors.goldSoft,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Progression du niveau',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                        ),
                      ),
                      Text(
                        '${progress.xp % AppConstants.xpPerLevel}/${AppConstants.xpPerLevel} XP',
                        style: const TextStyle(
                          color: AppColors.goldSoft,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    minHeight: 9,
                    borderRadius: BorderRadius.circular(8),
                    value: (progress.xp % AppConstants.xpPerLevel) /
                        AppConstants.xpPerLevel,
                    backgroundColor: AppColors.elevated,
                    valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                  ),
                ],
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () => context.go(QuizScreen.route),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow_rounded),
                  SizedBox(width: 8),
                  Text('Jouer'),
                ],
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => context.go(TutorialScreen.route),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school_outlined),
                  SizedBox(width: 8),
                  Text('Revoir le didacticiel'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeBadge extends StatelessWidget {
  const _HomeBadge();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.36)),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.menu_book_rounded, color: AppColors.goldSoft, size: 18),
            SizedBox(width: 8),
            Text(
              'Quiz biblique offline',
              style: TextStyle(
                color: AppColors.goldSoft,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
