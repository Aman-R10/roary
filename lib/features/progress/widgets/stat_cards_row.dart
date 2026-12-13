import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import 'stat_card.dart';

class StatCardsRow extends StatelessWidget {
  const StatCardsRow({
    super.key,
    required this.avgSolve,
    required this.puzzlesSolved,
    required this.avgWakeUp,
  });

  final String avgSolve;
  final int puzzlesSolved;
  final String avgWakeUp;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: StatCard(
              icon: Icons.timer_outlined,
              value: avgSolve,
              label: 'Avg solve',
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: StatCard(
              icon: Icons.extension_outlined,
              value: '$puzzlesSolved',
              label: 'Puzzles solved',
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: StatCard(
              icon: Icons.wb_sunny_outlined,
              value: avgWakeUp,
              label: 'Avg wake-up',
            ),
          ),
        ],
      ),
    );
  }
}