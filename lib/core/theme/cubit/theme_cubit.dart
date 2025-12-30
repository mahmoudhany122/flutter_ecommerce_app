import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cache/cache_helper.dart';
import '../../utils/constants.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  // ═══════════════════════════════════════════
  // 📥 Load Theme from Cache
  // ═══════════════════════════════════════════
  Future<void> _loadTheme() async {
    try {
      final themeMode = CacheHelper.getData(key: AppConstants.kThemeMode);

      if (themeMode == 'dark') {
        emit(ThemeMode.dark);
      } else if (themeMode == 'light') {
        emit(ThemeMode.light);
      } else {
        emit(ThemeMode.system);
      }
    } catch (e) {
      emit(ThemeMode.light);
    }
  }

  // ═══════════════════════════════════════════
  // 🌙 Toggle Dark Mode
  // ═══════════════════════════════════════════
  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;

    await CacheHelper.saveData(
      key: AppConstants.kThemeMode,
      value: newMode == ThemeMode.dark ? 'dark' : 'light',
    );

    emit(newMode);
  }

  // ═══════════════════════════════════════════
  // 🎨 Set Theme Mode
  // ═══════════════════════════════════════════
  Future<void> setThemeMode(ThemeMode mode) async {
    String value;

    switch (mode) {
      case ThemeMode.dark:
        value = 'dark';
        break;
      case ThemeMode.light:
        value = 'light';
        break;
      case ThemeMode.system:
        value = 'system';
        break;
    }

    await CacheHelper.saveData(key: AppConstants.kThemeMode, value: value);
    emit(mode);
  }

  // ═══════════════════════════════════════════
  // ✅ Check if Dark Mode
  // ═══════════════════════════════════════════
  bool get isDark => state == ThemeMode.dark;
}