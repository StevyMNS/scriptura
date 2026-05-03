import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/question.dart';

class QuestionTypeChip extends StatelessWidget {
  const QuestionTypeChip({required this.type, super.key});

  final QuestionType type;

  @override
  Widget build(BuildContext context) {
    final label = switch (type) {
      QuestionType.whoAmI => 'Qui suis-je ?',
      QuestionType.completeVerse => 'Complète le verset',
      QuestionType.trueFalse => 'Vrai / Faux',
    };

    return Semantics(
      label: 'Type de question: $label',
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.gold.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.45)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.category_outlined,
                color: AppColors.goldSoft,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.goldSoft,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
