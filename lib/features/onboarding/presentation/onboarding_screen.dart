import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/preferences/preferences_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/scriptura_shell.dart';
import '../../home/presentation/home_screen.dart';
import 'tutorial_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  static const route = '/onboarding';

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  static const _pages = [
    _OnboardingPageData(
      title: 'Apprends en jouant',
      body:
          'Scriptura transforme les questions bibliques en sessions courtes, claires et mémorisables.',
    ),
    _OnboardingPageData(
      title: 'Les indices changent tout',
      body:
          'Tu peux répondre immédiatement pour 100 points, ou attendre des indices avec moins de points.',
    ),
    _OnboardingPageData(
      title: '100% offline en MVP',
      body:
          'Tes questions, ton score, ton niveau et ta progression restent disponibles sans connexion.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _pages.length - 1;

    return Scaffold(
      body: ScripturaShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _finish,
                child: const Text('Passer'),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (value) => setState(() => _index = value),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return _OnboardingPage(page: page, index: index);
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pages.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: i == _index ? 24 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: i == _index ? AppColors.gold : AppColors.elevated,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: isLast ? _openTutorial : _next,
              child: Text(isLast ? 'Voir le didacticiel' : 'Continuer'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: _finish,
              child: const Text('Commencer directement'),
            ),
          ],
        ),
      ),
    );
  }

  void _next() {
    _controller.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _openTutorial() async {
    await ref.read(appPreferencesRepositoryProvider).completeOnboarding();
    if (mounted) context.go(TutorialScreen.route);
  }

  Future<void> _finish() async {
    await ref.read(appPreferencesRepositoryProvider).completeOnboarding();
    if (mounted) context.go(HomeScreen.route);
  }
}

class _OnboardingPageData {
  const _OnboardingPageData({required this.title, required this.body});

  final String title;
  final String body;
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.page, required this.index});

  final _OnboardingPageData page;
  final int index;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: Column(
        key: ValueKey(page.title),
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 112,
            height: 112,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.65)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: 0.1),
                  blurRadius: 24,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  switch (index) {
                    0 => Icons.menu_book_rounded,
                    1 => Icons.lightbulb_outline_rounded,
                    _ => Icons.offline_bolt_outlined,
                  },
                  color: AppColors.goldSoft,
                  size: 34,
                ),
                const SizedBox(height: 6),
                Text(
                  '0${index + 1}',
                  style: const TextStyle(
                    color: AppColors.gold,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 14),
          Text(
            page.body,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
