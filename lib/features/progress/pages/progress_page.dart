import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/progress_data.dart';
import '../widgets/streak_hero_card.dart';
import '../widgets/wake_up_trend_card.dart';
import '../widgets/stat_cards_row.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // includes the floating nav's height because of extendBody
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // Header.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH + AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.screenH,
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Progress',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      "Keep going, you're doing great!",
                      style: AppTextStyles.pageSubtitle.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Streak Hero Card.
            SliverToBoxAdapter(
              child: Padding(
                // extra top space so the lion can rise above the card
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH,
                  AppSpacing.xs,
                  AppSpacing.screenH,
                  0,
                ),
                child: StreakHeroCard(
                  currentStreak: ProgressData.dummy.currentStreak,
                  bestStreak: ProgressData.dummy.bestStreak,
                ),
              ),
            ),
            // Wake Up Trends.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH,
                  AppSpacing.xl,
                  AppSpacing.screenH,
                  0,
                ),
                child: WakeUpTrendCard(
                  onTimeRate: ProgressData.dummy.onTimeRate,
                  onTimeDays: ProgressData.dummy.onTimeDays,
                  trackedDays: ProgressData.dummy.trackedDays,
                  snoozes: ProgressData.dummy.snoozes,
                  week: ProgressData.dummy.week,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH,
                  AppSpacing.xl,
                  AppSpacing.screenH,
                  0,
                ),
                child: StatCardsRow(
                  avgSolve: ProgressData.dummy.avgSolve,
                  puzzlesSolved: ProgressData.dummy.puzzlesSolved,
                  avgWakeUp: ProgressData.dummy.avgWakeUp,
                ),
              ),
            ),

            // space to keep between the bottom navigation and content.
            SliverToBoxAdapter(child: SizedBox(height: bottomInset + 16)),
          ],
        ),
      ),
    );
  }
}
