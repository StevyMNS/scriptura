# Fonctionnalités

## Vue d'ensemble des écrans

```
SplashScreen (/)
    ↓
OnboardingScreen (/onboarding) ← premier lancement
    ↓
HomeScreen (/home)
    ├── TutorialScreen (/tutorial)
    └── QuizScreen (/quiz)
            ↓
        ResultScreen (/result)
            ↓
        HomeScreen (/home)
```

## Splash Screen

**Route** : `/`  
**Durée** : 900ms  
**Logique** :
- Animation scale + fade (TweenAnimationBuilder)
- Vérifie `preferences.isOnboardingCompleted`
- Redirige vers Onboarding ou Home

## Onboarding

**Route** : `/onboarding`  
**3 pages** :
1. "Apprends en jouant" - Proposition de valeur
2. "Les indices changent tout" - Mécanique hint
3. "100% offline" - Garantie offline

**Navigation** : PageView avec indicator animé

**Actions** :
- "Continuer" → page suivante
- "Passer" → finish()
- "Commencer directement" → finish()
- Dernière page "Voir le didacticiel" → TutorialScreen

## Tutorial

**Route** : `/tutorial`  
**3 étapes** :
1. Lis la question (100 pts max)
2. Observe les indices (80/50/20 pts)
3. Comprends après coup (XP + niveau)

**Prévisualisation interactive** : Les hints se révèlent au fur et à mesure

**Navigation finale** : → QuizScreen (première partie)

## Home Screen

**Route** : `/home`

### Éléments affichés

```
┌──────────────────────────────────┐
│  [Badge] Scriptura               │
│  "Apprends la Bible..."          │
├──────────────────────────────────┤
│  Niveau: 3    Score total: 1,250 │
├──────────────────────────────────┤
│  Progression: 45/100 XP         │
│  ████████░░░░░░░░               │
├──────────────────────────────────┤
│        [Jouer]                   │
│        [Revoir le didacticiel]   │
└──────────────────────────────────┘
```

### Interactions

- `Jouer` → QuizScreen
- `Revoir le didacticiel` → TutorialScreen
- Watch `userProgressControllerProvider` pour mise à jour stats

## Quiz Screen

**Route** : `/quiz`

### Déroulement d'une question

1. **Affichage question** (type: whoAmI / completeVerse / trueFalse)
2. **Timer hints** : 5 secondes entre chaque indice
3. **Indices révélés** progressivement (opacity animé)
4. **Réponse** : texte ou voix

### Types de questions

#### Qui suis-je ?

```
Question: "J'ai traversé la mer Rouge. Qui suis-je ?"
Hints: [3 indices progressifs]
Réponse: Texte libre
```

#### Complète le verset

```
Question: 'Complete : "Au commencement, Dieu créa..."'
Hints: [3 indices]
Réponse: Texte libre
```

#### Vrai / Faux

```
Question: "Jonas a d'abord accepté avec joie d'aller à Ninive."
Réponse: Boutons Vrai / Faux
```

### Timer hints

```dart
// Toutes les secondes
if (secondsUntilNextHint > 0) {
  secondsUntilNextHint--;
} else {
  visibleHintCount++;
  secondsUntilNextHint = 5;
}
```

### Scoring

| Hint count | Points |
|------------|--------|
| 0 | 100 |
| 1 | 80 |
| 2 | 50 |
| 3+ | 20 |

### Feedback post-réponse

```dart
// Panel de feedback
_AnswerFeedbackPanel:
  - Titre: "Bonne réponse" ou "À retenir"
  - Question originale
  - Bonne réponse
  - Référence biblique
  - Verset complet
  - Explication
```

### Navigation

- `Passer` → skipQuestion() → AnswerFeedbackPanel
- `Continuer` → continueAfterFeedback()
- Si dernière question → ResultScreen

## Result Screen

**Route** : `/result`

### Éléments affichés

```
┌──────────────────────────────────┐
│ Score: 650    Bonnes: 7/10       │
├──────────────────────────────────┤
│  ⭐⭐⭐  +84 XP  Niveau 3        │
├──────────────────────────────────┤
│  Explications                    │
│  ┌────────────────────────────┐  │
│  │ +100 "Qui suis-je?" Moise │  │
│  │ +0 "Vrai/Faux" À revoir   │  │
│  │ ...                       │  │
│  └────────────────────────────┘  │
│                                  │
│  [Retour à l'accueil]            │
└──────────────────────────────────┘
```

### Calculs

```dart
gainedXp = correctAnswers * AppConstants.xpPerCorrectAnswer; // 12
// Appliqué automatiquement via userProgressControllerProvider
```

### Navigation

- `Retour à l'accueil` → restart() + HomeScreen

## Speech Input

**Provider** : `speechInputControllerProvider`

### États

```dart
SpeechInputState:
  - isInitialized: bool
  - isAvailable: bool
  - isListening: bool
  - lastWords: String
  - error: String?
```

### Intégration Quiz

```dart
ref.listen<SpeechInputState>(speechInputControllerProvider, (
  previous,
  next,
) {
  if (next.lastWords.isEmpty) return;
  _answerController.value = TextEditingValue(
    text: next.lastWords,
    selection: TextSelection.collapsed(offset: next.lastWords.length),
  );
});
```

### Contraintes

- Locale: `fr_FR` (constante `_defaultLocaleId`)
- Mode: `ListenMode.confirmation`
- Feedback: Icône mic animé dans TextField

## Audio

**Provider** : `audioServiceProvider`

### Sons

| Cue | Trigger | Asset |
|-----|---------|-------|
| `correct` | Bonne réponse | `audio/correct.mp3` |
| `wrong` | Mauvaise réponse | `audio/wrong.mp3` |
| `ambience` | (réservé) | `audio/ambience.mp3` |

### Intégration

```dart
ref.listen(quizControllerProvider, (previous, next) {
  final lastAnswer = state?.lastAnswer;
  if (lastAnswer != null && /* new answer */) {
    ref.read(audioServiceProvider).play(
      lastAnswer.isCorrect ? AudioCue.correct : AudioCue.wrong,
    );
  }
});
```

## Progression System

### XP par action

| Action | XP |
|--------|-----|
| Bonne réponse | +12 XP |
| Niveau suivant | 100 XP |

### Niveau → Catégories

```dart
const _categoryUnlockLevels = {
  1: ['Ancien Testament', 'Nouveau Testament', 'Psaumes'],
  3: ['Genese'],
  5: ['Evangiles'],
  7: ['Prophetes'],
  10: ['Epîtres'],
  13: ['Rois', 'Juges'],
  15: ['Actes'],
};
```

### Étoiles du résultat

```dart
int get stars {
  if (totalQuestions == 0) return 0;
  final ratio = correctAnswers / totalQuestions;
  if (ratio >= 0.9) return 3;
  if (ratio >= 0.65) return 2;
  if (ratio > 0) return 1;
  return 0;
}
```

| Ratio | Étoiles |
|-------|---------|
| ≥ 90% | ⭐⭐⭐ |
| ≥ 65% | ⭐⭐ |
| > 0% | ⭐ |
| 0% | aucune |

## Data Flow

```
QuestionRepository.getQuestions()
    ↓
Hive.box<QuestionModel>(questions_v1)
    ↓
.shuffle()
.take(10)
    ↓
GameSession(questions)
    ↓
QuizState(session: GameSession)
    ↓
QuizController (state: AsyncData<QuizState>)
    ↓
QuizScreen (ref.watch)
```

## Storage

### Question Pack

- **Versioning** : `AppConstants.questionPackVersion = 2`
- **Reset condition** : `currentVersion != questionPackVersion || box.isEmpty`
- **Mock data** : 50 questions dans `mock_questions.dart`

### User Progress

- **Key** : `current`
- **Initial** : level 1, xp 0, categories ['Ancien Testament', 'Nouveau Testament', 'Psaumes']
- **Save** : après chaque session dans `applySession()`