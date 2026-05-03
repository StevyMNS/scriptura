import 'package:flutter_test/flutter_test.dart';
import 'package:scriptura/features/quiz/domain/hint_engine.dart';

void main() {
  group('HintEngine', () {
    test('reveals one hint per tick until max hints', () {
      const engine = HintEngine(maxHints: 3);

      expect(engine.visibleHintCountAfterTick(0), 1);
      expect(engine.visibleHintCountAfterTick(1), 2);
      expect(engine.visibleHintCountAfterTick(2), 3);
      expect(engine.visibleHintCountAfterTick(3), 3);
    });

    test('calculates progress to next hint', () {
      const engine = HintEngine(maxHints: 3);

      expect(
        engine.progressToNextHint(
          const Duration(milliseconds: 2500),
          const Duration(seconds: 5),
        ),
        0.5,
      );
    });
  });
}
