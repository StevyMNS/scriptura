class HintEngine {
  const HintEngine({required this.maxHints});

  final int maxHints;

  int visibleHintCountAfterTick(int currentCount) {
    if (currentCount >= maxHints) return maxHints;
    return currentCount + 1;
  }

  double progressToNextHint(Duration elapsed, Duration interval) {
    if (interval.inMilliseconds == 0) return 1;
    final progress = elapsed.inMilliseconds / interval.inMilliseconds;
    return progress.clamp(0, 1).toDouble();
  }
}
