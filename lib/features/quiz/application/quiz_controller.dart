import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../progression/application/progression_providers.dart';
import '../data/question_repository.dart';
import '../domain/game_session.dart';
import '../domain/hint_engine.dart';
import '../domain/quiz_engine.dart';
import '../domain/question.dart';

final quizEngineProvider = Provider<QuizEngine>((ref) => const QuizEngine());

final questionRepositoryProvider = Provider<QuestionRepository>((ref) {
  return QuestionRepository.fromHive();
});

final quizControllerProvider =
    AsyncNotifierProvider<QuizController, QuizState>(QuizController.new);

class QuizState {
  const QuizState({
    required this.session,
    this.visibleHintCount = 0,
    this.secondsUntilNextHint = 5,
    this.lastAnswer,
    this.isReviewingAnswer = false,
    this.sessionAppliedToProgress = false,
  });

  final GameSession session;
  final int visibleHintCount;
  final int secondsUntilNextHint;
  final AnswerResult? lastAnswer;
  final bool isReviewingAnswer;
  final bool sessionAppliedToProgress;

  Question? get currentQuestion => session.currentQuestion;
  bool get isFinished => session.isFinished;

  QuizState copyWith({
    GameSession? session,
    int? visibleHintCount,
    int? secondsUntilNextHint,
    AnswerResult? lastAnswer,
    bool? isReviewingAnswer,
    bool? sessionAppliedToProgress,
    bool clearLastAnswer = false,
  }) {
    return QuizState(
      session: session ?? this.session,
      visibleHintCount: visibleHintCount ?? this.visibleHintCount,
      secondsUntilNextHint: secondsUntilNextHint ?? this.secondsUntilNextHint,
      lastAnswer: clearLastAnswer ? null : lastAnswer ?? this.lastAnswer,
      isReviewingAnswer: isReviewingAnswer ?? this.isReviewingAnswer,
      sessionAppliedToProgress:
          sessionAppliedToProgress ?? this.sessionAppliedToProgress,
    );
  }
}

class QuizController extends AsyncNotifier<QuizState> {
  Timer? _timer;
  final _hintEngine = const HintEngine(maxHints: 3);

  @override
  Future<QuizState> build() async {
    ref.onDispose(() => _timer?.cancel());
    final questions = await ref.read(questionRepositoryProvider).getQuestions();
    final session = GameSession(questions: questions);
    _startTimer();
    return QuizState(session: session);
  }

  void submitAnswer(String answer) {
    final trimmedAnswer = answer.trim();
    final current = state.valueOrNull;
    final question = current?.currentQuestion;
    if (current == null || question == null) return;

    final engine = ref.read(quizEngineProvider);
    final isCorrect = engine.validateAnswer(question, trimmedAnswer);
    final points =
        isCorrect ? engine.calculateScore(current.visibleHintCount) : 0;
    final nextSession = current.session.answerCurrent(
      userAnswer: trimmedAnswer,
      isCorrect: isCorrect,
      points: points,
      visibleHintCount: current.visibleHintCount,
    );
    final lastAnswer = nextSession.answers.last;

    _timer?.cancel();
    if (nextSession.isFinished) {
      ref.read(userProgressControllerProvider.notifier).applySession(
            correctAnswers: nextSession.correctAnswers,
            score: nextSession.score,
          );
    }

    state = AsyncData(
      current.copyWith(
        session: nextSession,
        visibleHintCount: 0,
        secondsUntilNextHint: AppConstants.hintInterval.inSeconds,
        lastAnswer: lastAnswer,
        isReviewingAnswer: true,
        sessionAppliedToProgress: nextSession.isFinished,
      ),
    );
  }

  void skipQuestion() => submitAnswer('');

  void continueAfterFeedback() {
    final current = state.valueOrNull;
    if (current == null) return;

    if (current.session.isFinished) {
      state = AsyncData(current.copyWith(isReviewingAnswer: false));
      return;
    }

    _restartTimer();
    state = AsyncData(
      current.copyWith(
        isReviewingAnswer: false,
        clearLastAnswer: true,
        visibleHintCount: 0,
        secondsUntilNextHint: AppConstants.hintInterval.inSeconds,
      ),
    );
  }

  void restart() {
    final current = state.valueOrNull;
    if (current == null) return;
    _restartTimer();
    state = AsyncData(
      QuizState(
        session: GameSession(questions: current.session.questions),
      ),
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final current = state.valueOrNull;
      final question = current?.currentQuestion;
      if (current == null || question == null) return;
      if (current.isReviewingAnswer) return;

      if (current.visibleHintCount >= question.hints.length) return;

      final remaining = current.secondsUntilNextHint - 1;
      if (remaining > 0) {
        state = AsyncData(current.copyWith(secondsUntilNextHint: remaining));
        return;
      }

      state = AsyncData(
        current.copyWith(
          visibleHintCount: _hintEngine.visibleHintCountAfterTick(
            current.visibleHintCount,
          ),
          secondsUntilNextHint: AppConstants.hintInterval.inSeconds,
        ),
      );
    });
  }

  void _restartTimer() => _startTimer();
}
