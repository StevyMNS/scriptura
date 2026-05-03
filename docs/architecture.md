# Architecture Technique

## Vue d'ensemble

Scriptura suit une architecture **feature-first** avec les principes du **Clean Architecture** adaptés à Flutter.

## Couches de l'application

### 1. Presentation (UI)

```
features/[feature]/presentation/
├── screens/           # Pages complètes
└── widgets/           # Composants réutilisables
```

**Responsabilités** :
- Rendu de l'UI avec Flutter
- Gestion des événements utilisateur
- Invocation des controllers

**Patterns** :
- ConsumerWidget / ConsumerStatefulWidget (Riverpod)
- GoRouter pour la navigation

### 2. Application (Business Logic)

```
features/[feature]/application/
└── *_providers.dart  # Riverpod providers
```

**Responsabilités** :
- Logique métier orchestrée
- Coordination entre domain et data
- State management

**Patterns** :
- AsyncNotifier pour état asynchrone
- Notifier pour état synchrone
- Provider pour services stateless

### 3. Domain (Business Rules)

```
features/[feature]/domain/
└── *.dart            # Entités et logique pure
```

**Responsabilités** :
- Règles métier pures
- Entités immutables
- Pas de dépendances externes

**Exemples** :
- `QuizEngine` - validation et scoring
- `GameSession` - état de partie
- `Question` - entité question

### 4. Data (Infrastructure)

```
features/[feature]/data/
├── models/           # Models Hive
├── repositories/     # Repository implementations
└── local/            # Données locales (mock)
```

**Responsabilités** :
- Persistance (Hive)
- Accès aux données
- Conversion domain ↔ data

**Patterns** :
- Repository pattern
- TypeAdapter pour Hive

## State Management (Riverpod)

### Providers principaux

```dart
// Quiz
final quizControllerProvider = AsyncNotifierProvider<QuizController, QuizState>();
final quizEngineProvider = Provider<QuizEngine>();
final questionRepositoryProvider = Provider<QuestionRepository>();

// Progression
final userProgressControllerProvider = NotifierProvider<UserProgressController, UserProgress>();

// Audio
final audioServiceProvider = Provider<AudioService>();

// Voice
final speechInputControllerProvider = NotifierProvider<SpeechInputController, SpeechInputState>();
```

### Flux de données

```
User Action
    ↓
QuizController (AsyncNotifier)
    ↓
QuizEngine (validation, scoring)
    ↓
GameSession (nouveau état immutable)
    ↓
state = AsyncData(newState)
    ↓
UI rebuild via ref.watch()
```

## Navigation (go_router)

Configuration centralisée dans `core/router/app_router.dart` :

```dart
final appRouter = GoRouter(
  initialLocation: SplashScreen.route,
  routes: [
    GoRoute(path: '/', builder: (_, __) => SplashScreen()),
    GoRoute(path: '/home', builder: (_, __) => HomeScreen()),
    GoRoute(path: '/quiz', builder: (_, __) => QuizScreen()),
    GoRoute(path: '/result', builder: (_, __) => ResultScreen()),
    // ...
  ],
);
```

Navigation par `context.go()` pour navigation imperativa.

## Persistance (Hive)

### Boxes

| Box | Type | Contenu |
|-----|------|---------|
| `questions_v1` | `QuestionModel` | Questions du quiz |
| `progress_v1` | `UserProgressModel` | Progression joueur |
| `meta_v1` | `dynamic` | Métadonnées (version) |

### Adapters

```dart
// Question
QuestionTypeAdapter (typeId: 1)
QuestionDifficultyAdapter (typeId: 2)
QuestionModelAdapter (typeId: 3)

// UserProgress
UserProgressModelAdapter (typeId: 4)
```

### Versioning

```dart
// hive_bootstrap.dart
if (currentVersion != AppConstants.questionPackVersion || questionBox.isEmpty) {
  await questionBox.clear();
  await questionBox.addAll(mockQuestions);
  await metaBox.put('questionPackVersion', AppConstants.questionPackVersion);
}
```

## Audio

```dart
enum AudioCue { correct, wrong, ambience }

class AudioService {
  Future<void> play(AudioCue cue) async {
    final assetPath = switch (cue) {
      AudioCue.correct => 'audio/correct.mp3',
      AudioCue.wrong => 'audio/wrong.mp3',
      AudioCue.ambience => 'audio/ambience.mp3',
    };
    await _player.play(AssetSource(assetPath));
  }
}
```

## Voice Input

```dart
class SpeechInputController extends Notifier<SpeechInputState> {
  Future<void> start() async {
    await _speech.listen(
      localeId: _defaultLocaleId, // 'fr_FR'
      onResult: (result) {
        state = state.copyWith(lastWords: result.recognizedWords);
      },
    );
  }
}
```

## Design System

### Colors

Palette définie dans `core/theme/app_colors.dart` :

- **Primary** : Gold (`#E5B85C`)
- **Background** : Ink (`#08090D`)
- **Surface** : Night (`#101219`)
- **Success** : Vert (`#63C987`)
- **Danger** : Coral (`#FF6B6B`)

### Theme

Configuration dans `core/theme/app_theme.dart` :

- Material 3 Dark theme
- Custom button styles
- Input decoration theme
- SnackBar theme

### Layout

`ScripturaShell` fournit :
- Gradient background
- SafeArea
- Max width constraint (620px)
- Consistent padding

## Error Handling

### Repositories

```dart
Future<List<Question>> getQuestions() async {
  try {
    final questions = _box.values.toList(growable: true)..shuffle();
    return questions.take(AppConstants.questionsPerSession).toList();
  } catch (e) {
    return []; // Graceful degradation
  }
}
```

### QuizController

```dart
final current = state.valueOrNull;
final question = current?.currentQuestion;
if (current == null || question == null) return; // Guard clauses
```

## Testing

### Unit Tests

- `QuizEngine` : Validation, scoring, normalisation
- `HintEngine` : Progression des indices
- `GameSession` : État de partie, étoiles
- `UserProgress` : copyWith, immutabilité

### Widget Tests

- Composants isolés (StatTile, HintList, QuestionTypeChip)
- Pas de test d'intégration full app (MVPM)

## Performance

### Points de vigilance

1. **Hive operations** - Synchrones, ne pas faire dans le build()
2. **Timer management** - Toujours canceler dans onDispose
3. **State immutability** - Créer nouveaux objets, ne pas muter

### Exemple Timer

```dart
@override
Future<QuizState> build() async {
  ref.onDispose(() => _timer?.cancel()); // Cleanup
  // ...
}
```

## Accessibility

### Semantics

```dart
// hint_list.dart
Semantics(
  label: 'Indice ${index + 1}: ${index < visibleCount ? hints[index] : "verrouillé"}',
  child: // ...
)

// stat_tile.dart
Semantics(
  label: '$label: $value',
  child: // ...
)
```

### Support attendu

- TalkBack (Android)
- VoiceOver (iOS)
- Large text
- High contrast (through theme)

## Sécurité

- Aucune donnée sensible stockée
- Pas de network calls en MVP
- Offline-first = pas de fuite de données réseau

## TODO Architecture

- [ ] i18n infrastructure (Intl, ARB)
- [ ] Equatable pour equality
- [ ] Freezed pour data classes
- [ ] Integration tests avec hive_test
- [ ] Bloc migration path (si scale)