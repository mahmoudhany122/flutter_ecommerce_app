import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cache/cache_helper.dart';
import '../../utils/constants.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(const Locale('ar')) {
    _loadLanguage();
  }

  // ═══════════════════════════════════════════
  // 📥 Load Language from Cache
  // ═══════════════════════════════════════════
  Future<void> _loadLanguage() async {
    try {
      final languageCode = CacheHelper.getData(key: AppConstants.kLanguageCode);

      if (languageCode == 'en') {
        emit(const Locale('en'));
      } else {
        emit(const Locale('ar'));
      }
    } catch (e) {
      emit(const Locale('ar'));
    }
  }

  // ═══════════════════════════════════════════
  // 🌐 Change Language
  // ═══════════════════════════════════════════
  Future<void> changeLanguage(String languageCode) async {
    await CacheHelper.saveData(
      key: AppConstants.kLanguageCode,
      value: languageCode,
    );

    emit(Locale(languageCode));
  }

  // ═══════════════════════════════════════════
  // 🔄 Toggle Language
  // ═══════════════════════════════════════════
  Future<void> toggleLanguage() async {
    final newLanguage = state.languageCode == 'ar' ? 'en' : 'ar';
    await changeLanguage(newLanguage);
  }

  // ═══════════════════════════════════════════
  // ✅ Check if Arabic
  // ═══════════════════════════════════════════
  bool get isArabic => state.languageCode == 'ar';
}