import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../data/settings_config.dart';
import '../models/settings_item.dart';
import '../widgets/settings_row.dart';
import '../widgets/settings_section.dart';
import '../widgets/share_promo_card.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Dummy toggle state keyed by item id. Real settings come with the Bloc later.
  late final Map<String, bool> _toggles = {
    for (final group in settingsGroups)
      for (final item in group.items)
        if (item.type == SettingsItemType.toggle) item.id: item.defaultOn,
  };

  SettingsRow _buildRow(SettingsItem item) {
    final isToggle = item.type == SettingsItemType.toggle;

    return SettingsRow(
      icon: item.icon,
      label: item.label,
      value: item.value,
      switchValue: isToggle ? (_toggles[item.id] ?? false) : null,
      onSwitchChanged: isToggle
          ? (v) => setState(() => _toggles[item.id] = v)
          : null,
      onTap: () {}, // TODO: navigate / open a picker per item
    );
  }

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
            // header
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
                      'Settings',
                      style: AppTextStyles.pageTitle
                          .copyWith(color: scheme.onSurface),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Customize your Roary experience',
                      style: AppTextStyles.pageSubtitle
                          .copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),

            // TODO(asset): soft circle decoration at the top right.

            // share card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH,
                ),
                child: SharePromoCard(onTap: () {}),
              ),
            ),

            // sections, built from settings_config.dart
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final group = settingsGroups[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenH,
                      AppSpacing.xxl,
                      AppSpacing.screenH,
                      0,
                    ),
                    child: SettingsSection(
                      title: group.title,
                      rows: group.items.map(_buildRow).toList(),
                    ),
                  );
                },
                childCount: settingsGroups.length,
              ),
            ),

            // footer
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.huge),
                child: Text(
                  settingsFooterText,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.pageSubtitle
                      .copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(height: bottomInset + 16),
            ),
          ],
        ),
      ),
    );
  }
}