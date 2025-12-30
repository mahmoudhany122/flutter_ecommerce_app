import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? sharedPreferences;

  // Method 1: التهيئة
  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  // Method 2: حفظ البيانات
  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) {
      return await sharedPreferences!.setString(key, value);
    } else if (value is int) {
      return await sharedPreferences!.setInt(key, value);
    } else if (value is bool) {
      return await sharedPreferences!.setBool(key, value);
    } else if (value is double) {
      return await sharedPreferences!.setDouble(key, value);
    }
    return false;
  }

  // Method 3: جلب البيانات
  static dynamic getData({required String key}) {
    return sharedPreferences!.get(key);
  }

  // Method 4: حذف بيانات معينة
  static Future<bool> removeData({required String key}) async {
    return await sharedPreferences!.remove(key);
  }

  // Method 5: حذف كل البيانات
  static Future<bool> clearAll() async {
    return await sharedPreferences!.clear();
  }
}