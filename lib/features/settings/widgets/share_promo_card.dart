import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../core/constants/app_radius.dart';

class SharePromoCard extends StatelessWidget {
  const SharePromoCard({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = context.appColors;

    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        radius: AppRadius.settingsCard,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.lg,
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // TODO(asset): replace with a custom ticket/gift illustration.
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: extra.chipFill,
                ),
                child: Icon(
                  Icons.card_giftcard_rounded,
                  size: 30,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              VerticalDivider(width: 1, thickness: 1, color: extra.cardBorder),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Share with friends',
                      style: AppTextStyles.promoTitle
                          .copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Wake up better, together',
                      style: AppTextStyles.promoSubtitle
                          .copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 26,
                color: scheme.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }
}