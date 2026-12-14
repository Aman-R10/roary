import 'package:flutter/material.dart';

import '../models/settings_item.dart';

const List<SettingsGroup> settingsGroups = [
  SettingsGroup(
    title: 'Alarm',
    items: [
      SettingsItem(
        id: 'alarm_sound',
        icon: Icons.music_note_rounded,
        label: 'Alarm sound',
        value: 'Morning Birds',
      ),
      SettingsItem(
        id: 'vibration',
        icon: Icons.vibration_rounded,
        label: 'Vibration',
        type: SettingsItemType.toggle,
        defaultOn: true,
      ),
      SettingsItem(
        id: 'snooze_rules',
        icon: Icons.snooze_rounded,
        label: 'Snooze rules',
      ),
      SettingsItem(
        id: 'default_puzzle',
        icon: Icons.extension_rounded,
        label: 'Default puzzle',
        value: 'Math · Medium',
      ),
      SettingsItem(
        id: 'alarm_not_working',
        icon: Icons.warning_amber_rounded,
        label: 'Alarm not working?',
      ),
    ],
  ),
  SettingsGroup(
    title: 'Permissions',
    items: [
      SettingsItem(
        id: 'permissions',
        icon: Icons.verified_user_rounded,
        label: 'Permission settings',
      ),
      SettingsItem(
        id: 'power_off_guard',
        icon: Icons.power_settings_new_rounded,
        label: 'Power-off guard',
        value: 'Off',
      ),
    ],
  ),
  SettingsGroup(
    title: 'Preferences',
    items: [
      SettingsItem(
        id: 'appearance',
        icon: Icons.dark_mode_rounded,
        label: 'Appearance',
        value: 'Light',
      ),
      SettingsItem(
        id: 'time_format',
        icon: Icons.schedule_rounded,
        label: '24-hour format',
        type: SettingsItemType.toggle,
      ),
      SettingsItem(
        id: 'language',
        icon: Icons.language_rounded,
        label: 'Language',
        value: 'English',
      ),
      SettingsItem(
        id: 'notifications',
        icon: Icons.notifications_rounded,
        label: 'Notifications',
      ),
    ],
  ),
  SettingsGroup(
    title: 'Support',
    items: [
      SettingsItem(id: 'faq', icon: Icons.help_outline_rounded, label: 'FAQ'),
      SettingsItem(
        id: 'contact',
        icon: Icons.mail_outline_rounded,
        label: 'Contact support',
      ),
      SettingsItem(
        id: 'bug',
        icon: Icons.bug_report_outlined,
        label: 'Report a bug',
      ),
    ],
  ),
  SettingsGroup(
    title: 'About',
    items: [
      SettingsItem(
        id: 'privacy',
        icon: Icons.privacy_tip_outlined,
        label: 'Privacy policy',
      ),
      SettingsItem(
        id: 'terms',
        icon: Icons.description_outlined,
        label: 'Terms of service',
      ),
      SettingsItem(
        id: 'story',
        icon: Icons.lightbulb_outline_rounded,
        label: 'Our story',
      ),
    ],
  ),
];

const String settingsFooterText = 'Roary v1.0.0 · Made with love for early risers';