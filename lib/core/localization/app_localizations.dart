import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'My Store',
      'home': 'Home',
      'cart': 'Cart',
      'favorites': 'Favorites',
      'profile': 'Profile',
      'search': 'Search',
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'email': 'Email',
      'password': 'Password',
      'add_to_cart': 'Add to Cart',
      'product_details': 'Product Details',
      'my_orders': 'My Orders',
      'settings': 'Settings',
      'language': 'Language',
      'theme': 'Theme',
      'about_us': 'About Us',
      'contact_us': 'Contact Us',
    },
    'ar': {
      'app_name': 'متجري',
      'home': 'الرئيسية',
      'cart': 'السلة',
      'favorites': 'المفضلة',
      'profile': 'الحساب',
      'search': 'بحث',
      'login': 'تسجيل الدخول',
      'register': 'إنشاء حساب',
      'logout': 'تسجيل الخروج',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'add_to_cart': 'أضف إلى السلة',
      'product_details': 'تفاصيل المنتج',
      'my_orders': 'طلباتي',
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'theme': 'المظهر',
      'about_us': 'من نحن',
      'contact_us': 'اتصل بنا',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]![key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}