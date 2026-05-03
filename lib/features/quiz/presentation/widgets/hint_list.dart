import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class HintList extends StatelessWidget {
  const HintList({
    required this.hints,
    required this.visibleCount,
    super.key,
  });

  final List<String> hints;
  final int visibleCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < hints.length; index++)
          Semantics(
            label: 'Indice ${index + 1}: ${index < visibleCount ? hints[index] : "verrouillé"}',
            child: AnimatedOpacity(
              key: ValueKey(hints[index]),
              duration: const Duration(milliseconds: 220),
              opacity: index < visibleCount ? 1 : 0.28,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: index < visibleCount
                      ? AppColors.surface.withValues(alpha: 0.94)
                      : AppColors.night.withValues(alpha: 0.74),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: index < visibleCount
                        ? AppColors.gold.withValues(alpha: 0.55)
                        : AppColors.outline,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      index < visibleCount
                          ? Icons.lightbulb_outline_rounded
                          : Icons.lock_outline_rounded,
                      color:
                          index < visibleCount ? AppColors.goldSoft : AppColors.subdued,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        index < visibleCount
                            ? hints[index]
                            : 'Indice ${index + 1} verrouillé',
                        style: TextStyle(
                          color: index < visibleCount
                              ? AppColors.text
                              : AppColors.muted,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
