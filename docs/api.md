# API Reference

## Providers

### Quiz Providers

```dart
// QuizEngine - validation et scoring
final quizEngineProvider = Provider<QuizEngine>((ref) => const QuizEngine());

// Repository pour questions
final questionRepositoryProvider = Provider<QuestionRepository>((ref) {
  return QuestionRepository.fromHive();
});

// Controller principal du quiz
final quizControllerProvider = AsyncNotifierProvider<QuizController, QuizState>(
  QuizController.new,
);
```

### Progression Providers

```dart
// Repository pour progression
final userProgressRepositoryProvider = Provider<UserProgressRepository>((ref) {
  return UserProgressRepository.fromHive();
});

// Controller de progression
final userProgressControllerProvider = NotifierProvider<UserProgressController, UserProgress>(
  UserProgressController.new,
);
```

### Audio & Voice Providers

```dart
final audioServiceProvider = Provider<AudioService>((ref) => AudioService());

final speechInputControllerProvider = NotifierProvider<SpeechInputController, SpeechInputState>(
  SpeechInputController.new,
);
```

### Preferences Provider

```dart
final appPreferencesRepositoryProvider = Provider<AppPreferencesRepository>((ref) {
  return AppPreferencesRepository.fromHive();
});
```

---

## Classes

### QuizEngine

```dart
class QuizEngine {
  const QuizEngine();

  /// Calcule le score basé sur le nombre d'indices révélés
  /// 0 hints = 100, 1 = 80, 2 = 50, 3+ = 20
  int calculateScore(int visibleHintCount);

  /// Valide une réponse utilisateur
  /// Gère normalisation, accents, boolean answers
  bool validateAnswer(Question question, String rawAnswer);
}
```

### HintEngine

```dart
class HintEngine {
  const HintEngine({required this.maxHints});

  final int maxHints;

  /// Incrémente le nombre de hints visibles
  int visibleHintCountAfterTick(int currentCount);

  /// Calcule la progression vers le prochain hint (0.0 - 1.0)
  double progressToNextHint(Duration elapsed, Duration interval);
}
```

### GameSession

```dart
class GameSession {
  const GameSession({
    required this.questions,
    this.score = 0,
    this.currentQuestionIndex = 0,
    this.correctAnswers = 0,
    this.answers = const [],
  });

  // Getters
  int get totalQuestions;
  bool get isFinished;
  Question? get currentQuestion;
  int get stars; // 0-3

  // Méthodes
  GameSession answerCurrent({
    required String userAnswer,
    required bool isCorrect,
    required int points,
    required int visibleHintCount,
  });
}
```

### Question

```dart
enum QuestionType { whoAmI, completeVerse, trueFalse }
enum QuestionDifficulty { easy, medium, hard }

class Question {
  const Question({
    required this.id,
    required this.type,
    required this.question,
    required this.hints,
    required this.answer,
    required this.acceptedAnswers,
    required this.verseReference,
    required this.fullVerse,
    required this.explanation,
    required this.category,
    required this.difficulty,
  });

  final String id;
  final QuestionType type;
  final String question;
  final List<String> hints;
  final String answer;
  final List<String> acceptedAnswers;
  final String verseReference;
  final String fullVerse;
  final String explanation;
  final String category;
  final QuestionDifficulty difficulty;
}
```

### AnswerResult

```dart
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
```

### UserProgress

```dart
class UserProgress {
  const UserProgress({
    required this.level,
    required this.xp,
    required this.unlockedCategories,
    required this.totalScore,
  });

  final int level;
  final int xp;
  final List<String> unlockedCategories;
  final int totalScore;

  UserProgress copyWith({
    int? level,
    int? xp,
    List<String>? unlockedCategories,
    int? totalScore,
  });
}
```

### QuizState

```dart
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

  Question? get currentQuestion;
  bool get isFinished;

  QuizState copyWith({ ... });
}
```

---

## Repositories

### QuestionRepository

```dart
class QuestionRepository {
  QuestionRepository(this._box);
  final Box<QuestionModel> _box;

  /// Factory depuis Hive
  factory QuestionRepository.fromHive();

  /// Retourne 10 questions mélangées
  /// Fallback: [] si erreur
  Future<List<Question>> getQuestions();
}
```

### UserProgressRepository

```dart
class UserProgressRepository {
  UserProgressRepository(this._box);
  final Box<UserProgressModel> _box;

  /// Factory depuis Hive
  factory UserProgressRepository.fromHive();

  /// Récupère la progression ou retourne initial()
  /// Fallback: UserProgressModel.initial() si erreur
  UserProgress getProgress();

  /// Sauvegarde la progression
  /// Silencieux si échec
  Future<void> save(UserProgress progress);
}
```

### AppPreferencesRepository

```dart
class AppPreferencesRepository {
  AppPreferencesRepository(this._box);
  final Box<dynamic> _box;

  /// Factory depuis Hive
  factory AppPreferencesRepository.fromHive();

  /// Check si onboarding complété
  bool get isOnboardingCompleted;

  /// Marque onboarding comme complété
  Future<void> completeOnboarding();
}
```

---

## Hive Boxes

```dart
class HiveBoxes {
  const HiveBoxes._();

  static const questions = 'questions_v1';
  static const progress = 'progress_v1';
  static const meta = 'meta_v1';
}
```

---

## Constants

```dart
class AppConstants {
  const AppConstants._();

  static const appName = 'Scriptura';
  static const questionPackVersion = 2;
  static const hintInterval = Duration(seconds: 5);
  static const xpPerCorrectAnswer = 12;
  static const xpPerLevel = 100;
  static const questionsPerSession = 10;
}
```

---

## Audio

```dart
enum AudioCue { correct, wrong, ambience }

class AudioService {
  /// Joue un son (correct, wrong, ou ambience)
  /// Silencieux si échec
  Future<void> play(AudioCue cue);

  /// Stop l'ambience
  Future<void> stopAmbience();
}
```

---

## Speech

```dart
const _defaultLocaleId = 'fr_FR';

class SpeechInputState {
  const SpeechInputState({
    this.isInitialized = false,
    this.isAvailable = false,
    this.isListening = false,
    this.lastWords = '',
    this.error,
  });

  final bool isInitialized;
  final bool isAvailable;
  final bool isListening;
  final String lastWords;
  final String? error;
}

class SpeechInputController extends Notifier<SpeechInputState> {
  /// Toggle listening on/off
  Future<void> toggleListening();

  /// Start listening
  Future<void> start();

  /// Stop listening
  Future<void> stop();

  /// Clear transcript
  void clearTranscript();
}
```

---

## Navigation Routes

```dart
class SplashScreen extends ConsumerStatefulWidget {
  static const route = '/';
  // ...
}

class HomeScreen extends ConsumerWidget {
  static const route = '/home';
  // ...
}

class OnboardingScreen extends ConsumerStatefulWidget {
  static const route = '/onboarding';
  // ...
}

class TutorialScreen extends StatefulWidget {
  static const route = '/tutorial';
  // ...
}

class QuizScreen extends ConsumerStatefulWidget {
  static const route = '/quiz';
  // ...
}

class ResultScreen extends ConsumerWidget {
  static const route = '/result';
  // ...
}
```

---

## Error Handling Patterns

### Repository (graceful degradation)

```dart
Future<List<Question>> getQuestions() async {
  try {
    final questions = _box.values.toList(growable: true)..shuffle();
    return questions.take(AppConstants.questionsPerSession).toList();
  } catch (e) {
    return []; // Return empty list, UI handles gracefully
  }
}
```

### Controller (guard clauses)

```dart
void submitAnswer(String answer) {
  final current = state.valueOrNull;
  final question = current?.currentQuestion;
  if (current == null || question == null) return; // Early return
  // ...
}
```

---

## Adding New Features

### 1. New Question Type

```dart
// 1. Add to QuestionType enum
enum QuestionType { whoAmI, completeVerse, trueFalse, newType }

// 2. Update QuizEngine.validateAnswer()
bool validateAnswer(Question question, String rawAnswer) {
  if (question.type == QuestionType.newType) {
    // Custom validation
  }
  // ...
}

// 3. Update QuestionTypeChip display
final label = switch (type) {
  QuestionType.whoAmI => 'Qui suis-je ?',
  QuestionType.completeVerse => 'Complète le verset',
  QuestionType.trueFalse => 'Vrai / Faux',
  QuestionType.newType => 'Nouveau type', // ADD HERE
};
```

### 2. New Hive Box

```dart
// 1. Add to HiveBoxes
class HiveBoxes {
  static const newBox = 'new_box_v1';
}

// 2. Register adapter in hive_bootstrap.dart
if (!Hive.isAdapterRegistered(5)) {
  Hive.registerAdapter(NewModelAdapter());
}

// 3. Open box
await Hive.openBox<NewModel>(HiveBoxes.newBox);
```

### 3. New Provider

```dart
// 1. Define
final newProviderProvider = Provider<NewService>((ref) {
  return NewService();
});

// 2. Use in widget
ref.read(newProviderProvider).doSomething();
ref.watch(newProviderProvider);
```