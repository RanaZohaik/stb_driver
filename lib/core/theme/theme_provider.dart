import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../storage/shared_preferences_provider.dart';

const _kThemeModeKey = 'theme_mode';

final themeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(ThemeNotifier.new);

class ThemeNotifier extends Notifier<ThemeMode> {
  SharedPreferences? _prefs;

  @override
  ThemeMode build() {
    try {
      _prefs = ref.watch(sharedPreferencesProvider);
    } catch (_) {}
    
    if (_prefs == null) {
      return ThemeMode.light;
    }

    final saved = _prefs!.getString(_kThemeModeKey);
    switch (saved) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.light;
    }
  }

  void setLight() => _set(ThemeMode.light);

  void setDark() => _set(ThemeMode.dark);

  void setSystem() => _set(ThemeMode.system);

  void toggle() {
    if (state == ThemeMode.light) {
      _set(ThemeMode.dark);
    } else {
      _set(ThemeMode.light);
    }
  }

  void _set(ThemeMode mode) {
    state = mode;
    _prefs?.setString(
      _kThemeModeKey,
      switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      },
    );
  }
}
