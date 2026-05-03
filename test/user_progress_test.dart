import 'package:flutter_test/flutter_test.dart';
import 'package:scriptura/features/progression/domain/user_progress.dart';

void main() {
  group('UserProgress', () {
    test('creates with all required fields', () {
      const progress = UserProgress(
        level: 5,
        xp: 250,
        unlockedCategories: ['Ancien Testament', 'Nouveau Testament'],
        totalScore: 1500,
      );

      expect(progress.level, 5);
      expect(progress.xp, 250);
      expect(progress.unlockedCategories, ['Ancien Testament', 'Nouveau Testament']);
      expect(progress.totalScore, 1500);
    });

    test('copyWith preserves unchanged values', () {
      const original = UserProgress(
        level: 3,
        xp: 150,
        unlockedCategories: ['Psaumes'],
        totalScore: 500,
      );

      final updated = original.copyWith(xp: 200);

      expect(updated.level, 3);
      expect(updated.xp, 200);
      expect(updated.unlockedCategories, ['Psaumes']);
      expect(updated.totalScore, 500);
    });

    test('copyWith updates specified values', () {
      const original = UserProgress(
        level: 1,
        xp: 0,
        unlockedCategories: [],
        totalScore: 0,
      );

      final updated = original.copyWith(
        level: 2,
        xp: 120,
        unlockedCategories: ['Genese'],
        totalScore: 300,
      );

      expect(updated.level, 2);
      expect(updated.xp, 120);
      expect(updated.unlockedCategories, ['Genese']);
      expect(updated.totalScore, 300);
    });

    test('copyWith with null preserves original', () {
      const original = UserProgress(
        level: 4,
        xp: 300,
        unlockedCategories: ['Evangiles'],
        totalScore: 1000,
      );

      final updated = original.copyWith();

      expect(updated.level, 4);
      expect(updated.xp, 300);
      expect(updated.unlockedCategories, ['Evangiles']);
      expect(updated.totalScore, 1000);
    });

    test('unlockedCategories can be empty', () {
      const progress = UserProgress(
        level: 1,
        xp: 0,
        unlockedCategories: [],
        totalScore: 0,
      );

      expect(progress.unlockedCategories, isEmpty);
    });

    test('is immutable - copyWith returns new instance', () {
      const original = UserProgress(
        level: 1,
        xp: 0,
        unlockedCategories: [],
        totalScore: 0,
      );

      final updated = original.copyWith(level: 2);

      expect(identical(original, updated), false);
      expect(original.level, 1);
      expect(updated.level, 2);
    });
  });
}