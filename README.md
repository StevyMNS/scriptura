# Scriptura

> Quiz biblique offline-first pour mobile, construit avec Flutter.

[![Flutter CI](https://github.com/scriptura/app/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/scriptura/app/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Présentation

Scriptura est une application mobile de quiz biblique conçue pour fonctionner **sans connexion internet**. Les utilisateurs répondent à des questions sur la Bible, gagnent des points et progressent à travers différents niveaux en unlockant des catégories de questions.

## Fonctionnalités

- **Mode Solo Offline** - 100% fonctionnel hors connexion
- **Système de progression** - XP, niveaux, unlock de catégories
- **Indices progressifs** - Un indice apparaît toutes les 5 secondes
- **Saisie vocale** - Répondez en parlant (Android/iOS)
- **3 types de questions** :
  - "Qui suis-je ?" (personnages bibliques)
  - "Complète le verset"
  - "Vrai / Faux"
- **Explications détaillées** après chaque réponse
- **Sons et feedback visuel** pour les bonnes/mauvaises réponses

## Captures d'écran

```
┌─────────────────────────────┐
│  Scriptura                  │
│  Quiz biblique offline      │
├─────────────────────────────┤
│  Niveau 3    Score: 1,250   │
│  ████████░░ Prochain: 45XP   │
├─────────────────────────────┤
│                             │
│  ┌─────────────────────┐    │
│  │ "Qui suis-je ?"     │    │
│  │                     │    │
│  │ J'ai traversé la    │    │
│  │ mer Rouge sur la    │    │
│  │ parole de Dieu.     │    │
│  └─────────────────────┘    │
│                             │
│  Prochain indice dans 3s    │
│  ▓▓▓▓▓▓▓░░░░░ 2/3 hints    │
│                             │
│  💡 Indice 1: J'étais      │
│     shepherd before kings.  │
│  🔒 Indice 2: verrouillé    │
│  🔒 Indice 3: verrouillé    │
│                             │
│  [Ta réponse ________]       │
│  [Valider ✓]                │
└─────────────────────────────┘
```

## Architecture

```
lib/
├── main.dart                      # Point d'entrée
├── app.dart                       # ScripturaApp (MaterialApp.router)
├── core/                          # Configuration partagée
│   ├── audio/                     # AudioService (audioplayers)
│   ├── constants/                 # AppConstants
│   ├── preferences/               # AppPreferencesRepository
│   ├── router/                    # go_router configuration
│   ├── storage/                   # Hive bootstrap & boxes
│   ├── theme/                     # AppColors, AppTheme
│   └── voice/                     # SpeechInputController
├── features/
│   ├── home/                      # Écran d'accueil
│   ├── onboarding/                # Onboarding + Tutorial
│   ├── progression/               # XP, niveaux, catégories
│   ├── quiz/
│   │   ├── application/           # QuizController (Riverpod)
│   │   ├── data/                  # QuestionRepository, Hive adapters
│   │   ├── domain/                # QuizEngine, GameSession, Question
│   │   └── presentation/          # QuizScreen, ResultScreen, widgets
│   └── splash/                    # Splash screen
└── shared/widgets/                 # ScripturaShell, StatTile
```

### État de l'art

- **State Management** : Riverpod (AsyncNotifier, Notifier, Provider)
- **Routing** : go_router avec navigation declarative
- **Persistence** : Hive pour le stockage local
- **Audio** : audioplayers pour les effets sonores
- **Voice** : speech_to_text pour la saisie vocale

## Démarrage rapide

### Prérequis

- Flutter SDK 3.24.0+
- Dart 3.4.0+
- Android SDK / Xcode (iOS)

### Installation

```bash
# Cloner le dépôt
git clone https://github.com/scriptura/app.git
cd app

# Installer les dépendances
flutter pub get

# Lancer en mode debug
flutter run
```

### Build

```bash
# APK Debug
flutter build apk --debug

# APK Release
flutter build apk --release

# iOS (nécessite Xcode)
flutter build ios --release
```

## Tests

```bash
# Tous les tests
flutter test

# Avec couverture
flutter test --coverage

# Tests spécifiques
flutter test test/quiz_engine_test.dart
```

### Structure des tests

```
test/
├── game_session_test.dart     # Tests GameSession
├── hint_engine_test.dart       # Tests HintEngine
├── quiz_engine_test.dart       # Tests QuizEngine
├── user_progress_test.dart     # Tests UserProgress
└── widget_test.dart            # Tests widget
```

## Système de progression

### XP et Niveaux

| Action | XP |
|--------|-----|
| Bonne réponse | 12 XP |
| Niveau suivant | 100 XP |

### Déblocage de catégories

Les catégories de questions se débloquent en montant de niveau :

| Niveau | Catégories débloquées |
|--------|----------------------|
| 1 | Ancien Testament, Nouveau Testament, Psaumes |
| 3 | Genèse |
| 5 | Evangiles |
| 7 | Prophètes |
| 10 | Epîtres |
| 13 | Rois, Juges |
| 15 | Actes |

### Scoring

Le score dépend du nombre d'indices révélés :

| Indices révélés | Points |
|-----------------|--------|
| 0 | 100 pts |
| 1 | 80 pts |
| 2 | 50 pts |
| 3+ | 20 pts |

## CI/CD

Le projet utilise GitHub Actions pour :

- Analyse statique (`flutter analyze`)
- Tests unitaires
- Build Android APK

Voir [`.github/workflows/flutter-ci.yml`](.github/workflows/flutter-ci.yml) pour la configuration.

## Contribution

1. Fork le projet
2. Créer une branche (`git checkout -b feature/ma-fonctionnalite`)
3. Commit (`git commit -am 'Ajoute une fonctionnalité'`)
4. Push (`git push origin feature/ma-fonctionnalite`)
5. Ouvrir une Pull Request

## License

MIT License - voir [LICENSE](LICENSE) pour les détails.

## Ressources

- [Documentation Flutter](https://docs.flutter.dev/)
- [Riverpod](https://riverpod.dev/)
- [go_router](https://gorouter.dev/)
- [Hive](https://docs.hivedb.dev/)