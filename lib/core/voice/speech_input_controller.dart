import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart' as speech;

final speechInputControllerProvider =
    NotifierProvider<SpeechInputController, SpeechInputState>(
  SpeechInputController.new,
);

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

  SpeechInputState copyWith({
    bool? isInitialized,
    bool? isAvailable,
    bool? isListening,
    String? lastWords,
    String? error,
    bool clearError = false,
  }) {
    return SpeechInputState(
      isInitialized: isInitialized ?? this.isInitialized,
      isAvailable: isAvailable ?? this.isAvailable,
      isListening: isListening ?? this.isListening,
      lastWords: lastWords ?? this.lastWords,
      error: clearError ? null : error ?? this.error,
    );
  }
}

class SpeechInputController extends Notifier<SpeechInputState> {
  final speech.SpeechToText _speech = speech.SpeechToText();

  @override
  SpeechInputState build() {
    ref.onDispose(() => _speech.stop());
    return const SpeechInputState();
  }

  Future<void> toggleListening() async {
    if (state.isListening) {
      await stop();
      return;
    }
    await start();
  }

  Future<void> start() async {
    try {
      var current = state;
      if (!current.isInitialized) {
        final available = await _speech.initialize(
          onStatus: (status) {
            if (status == 'done' || status == 'notListening') {
              state = state.copyWith(isListening: false);
            }
          },
          onError: (error) {
            state = state.copyWith(
              isListening: false,
              error: error.errorMsg,
            );
          },
        );
        current = state.copyWith(
          isInitialized: true,
          isAvailable: available,
          clearError: true,
        );
        state = current;
      }

      if (!current.isAvailable) {
        state = current.copyWith(
          error: 'Reconnaissance vocale indisponible sur cet appareil.',
        );
        return;
      }

      state =
          current.copyWith(isListening: true, lastWords: '', clearError: true);
      await _speech.listen(
        localeId: _defaultLocaleId,
        listenOptions: speech.SpeechListenOptions(
          listenMode: speech.ListenMode.confirmation,
        ),
        onResult: (result) {
          state = state.copyWith(lastWords: result.recognizedWords);
        },
      );
    } catch (_) {
      state = state.copyWith(
        isListening: false,
        isAvailable: false,
        error:
            'La saisie vocale est indisponible. La reponse texte reste active.',
      );
    }
  }

  Future<void> stop() async {
    await _speech.stop();
    state = state.copyWith(isListening: false);
  }

  void clearTranscript() {
    state = state.copyWith(lastWords: '');
  }
}
