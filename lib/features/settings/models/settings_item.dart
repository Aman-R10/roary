import 'package:flutter/material.dart';

enum SettingsItemType { navigation, toggle }

class SettingsItem {
  const SettingsItem({
    required this.id,
    required this.icon,
    required this.label,
    this.value,
    this.type = SettingsItemType.navigation,
    this.defaultOn = false,
  });

  /// Unique key, used to remember toggle state
  final String id;
  final IconData icon;
  final String label;

  /// Muted text before the chevron, e.g. "English"
  final String? value;
  final SettingsItemType type;

  /// Starting state for toggles
  final bool defaultOn;
}

class SettingsGroup {
  const SettingsGroup({required this.title, required this.items});

  final String title;
  final List<SettingsItem> items;
}