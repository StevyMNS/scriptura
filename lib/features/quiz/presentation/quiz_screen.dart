import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/audio/audio_service.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/voice/speech_input_controller.dart';
import '../../../shared/widgets/scriptura_shell.dart';
import '../application/quiz_controller.dart';
import '../domain/game_session.dart';
import '../domain/question.dart';
import 'result_screen.dart';
import 'widgets/hint_list.dart';
import 'widgets/question_type_chip.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  static const route = '/quiz';

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  final _answerController = TextEditingController();

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(quizControllerProvider, (previous, next) {
      final state = next.valueOrNull;
      final lastAnswer = state?.lastAnswer;
      if (state?.isFinished == true && state?.isReviewingAnswer == false) {
        context.go(ResultScreen.route);
        return;
      }
      if (lastAnswer != null &&
          previous?.valueOrNull?.lastAnswer != lastAnswer) {
        ref.read(audioServiceProvider).play(
              lastAnswer.isCorrect ? AudioCue.correct : AudioCue.wrong,
            );
        _answerController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              lastAnswer.isCorrect
                  ? '+${lastAnswer.points} pts - Bonne réponse'
                  : 'Réponse incorrecte',
            ),
            backgroundColor:
                lastAnswer.isCorrect ? AppColors.success : AppColors.danger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
    ref.listen<SpeechInputState>(speechInputControllerProvider, (
      previous,
      next,
    ) {
      if (next.lastWords.isEmpty || next.lastWords == previous?.lastWords) {
        return;
      }
      _answerController.value = TextEditingValue(
        text: next.lastWords,
        selection: TextSelection.collapsed(offset: next.lastWords.length),
      );
    });

    final quiz = ref.watch(quizControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Solo offline'),
      ),
      body: quiz.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text('$error')),
          data: (state) {
            if (state.isReviewingAnswer && state.lastAnswer != null) {
              return ScripturaShell(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: _AnswerFeedbackPanel(
                  answer: state.lastAnswer!,
                  isLastQuestion: state.session.isFinished,
                  onContinue: () {
                    ref
                        .read(quizControllerProvider.notifier)
                        .continueAfterFeedback();
                  },
                ),
              );
            }

            final question = state.currentQuestion;
            if (question == null) {
              return const SizedBox.shrink();
            }

            return ScripturaShell(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Question ${state.session.currentQuestionIndex + 1}/${state.session.totalQuestions}',
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        _ScorePill(score: state.session.score),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (state.session.currentQuestionIndex + 1) /
                          state.session.totalQuestions,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                      backgroundColor: AppColors.elevated,
                      valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                    ),
                    const SizedBox(height: 18),
                    QuestionTypeChip(type: question.type),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.night.withValues(alpha: 0.88),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.28),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gold.withValues(alpha: 0.08),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.format_quote_rounded,
                            color: AppColors.goldSoft,
                            size: 28,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            question.question,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  height: 1.25,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    _TimerPanel(
                      visibleHintCount: state.visibleHintCount,
                      secondsUntilNextHint: state.secondsUntilNextHint,
                      totalHints: question.hints.length,
                    ),
                    const SizedBox(height: 18),
                    HintList(
                      hints: question.hints,
                      visibleCount: state.visibleHintCount,
                    ),
                    const SizedBox(height: 18),
                    _AnswerArea(
                      question: question,
                      controller: _answerController,
                      onSubmit: (answer) {
                        ref
                            .read(quizControllerProvider.notifier)
                            .submitAnswer(answer);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        ref
                            .read(quizControllerProvider.notifier)
                            .skipQuestion();
                      },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.skip_next_rounded),
                          SizedBox(width: 6),
                          Text('Passer'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }
}

class _AnswerFeedbackPanel extends StatelessWidget {
  const _AnswerFeedbackPanel({
    required this.answer,
    required this.isLastQuestion,
    required this.onContinue,
  });

  final AnswerResult answer;
  final bool isLastQuestion;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final color = answer.isCorrect ? AppColors.success : AppColors.danger;
    final title = answer.isCorrect ? 'Bonne réponse' : 'À retenir';

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.12),
                  blurRadius: 26,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      answer.isCorrect
                          ? Icons.check_circle_outline
                          : Icons.info_outline,
                      color: color,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                    Text(
                      '+${answer.points}',
                      style: const TextStyle(
                        color: AppColors.goldSoft,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  answer.question.question,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),
                _FeedbackLine(
                  label: 'Bonne réponse',
                  value: answer.question.answer,
                ),
                if (answer.userAnswer.trim().isNotEmpty)
                  _FeedbackLine(
                    label: 'Ta réponse',
                    value: answer.userAnswer,
                  ),
                _FeedbackLine(label: 'Référence', value: answer.question.verseReference),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.night,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    answer.question.fullVerse,
                    style: const TextStyle(
                      color: AppColors.goldSoft,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  answer.question.explanation,
                  style: const TextStyle(color: AppColors.muted, height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: onContinue,
            child: Text(isLastQuestion ? 'Voir les résultats' : 'Continuer'),
          ),
        ],
      ),
    );
  }
}

class _FeedbackLine extends StatelessWidget {
  const _FeedbackLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    if (value.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(
              text: '$label : ',
              style: const TextStyle(
                color: AppColors.muted,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimerPanel extends StatelessWidget {
  const _TimerPanel({
    required this.visibleHintCount,
    required this.secondsUntilNextHint,
    required this.totalHints,
  });

  final int visibleHintCount;
  final int secondsUntilNextHint;
  final int totalHints;

  @override
  Widget build(BuildContext context) {
    final hintsRemaining = totalHints - visibleHintCount;
    final progress = 1 -
        (secondsUntilNextHint / AppConstants.hintInterval.inSeconds)
            .clamp(0, 1)
            .toDouble();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  hintsRemaining > 0
                      ? 'Prochain indice dans ${secondsUntilNextHint}s'
                      : 'Tous les indices sont révélés',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                '$visibleHintCount/$totalHints',
                style: const TextStyle(color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: hintsRemaining > 0 ? progress : 1,
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
            backgroundColor: AppColors.elevated,
            valueColor: const AlwaysStoppedAnimation(AppColors.goldSoft),
          ),
        ],
      ),
    );
  }
}

class _AnswerArea extends ConsumerWidget {
  const _AnswerArea({
    required this.question,
    required this.controller,
    required this.onSubmit,
  });

  final Question question;
  final TextEditingController controller;
  final ValueChanged<String> onSubmit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (question.type == QuestionType.trueFalse) {
      return Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: () => onSubmit('vrai'),
              child: const Text('Vrai'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.tonal(
              onPressed: () => onSubmit('faux'),
              child: const Text('Faux'),
            ),
          ),
        ],
      );
    }

    final speech = ref.watch(speechInputControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: 'Ta réponse',
            helperText: speech.error,
            suffixIcon: IconButton(
              tooltip: speech.isListening
                  ? 'Arreter le micro'
                  : 'Repondre oralement',
              onPressed: () {
                ref
                    .read(speechInputControllerProvider.notifier)
                    .toggleListening();
              },
              icon: Icon(
                speech.isListening ? Icons.mic : Icons.mic_none,
                color: speech.isListening ? AppColors.gold : AppColors.muted,
              ),
            ),
          ),
          onSubmitted: onSubmit,
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () => onSubmit(controller.text),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_rounded),
              SizedBox(width: 8),
              Text('Valider'),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScorePill extends StatelessWidget {
  const _ScorePill({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.teal.withValues(alpha: 0.36)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bolt_rounded, color: AppColors.teal, size: 16),
            const SizedBox(width: 6),
            Text(
              '$score pts',
              style: const TextStyle(
                color: AppColors.teal,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
