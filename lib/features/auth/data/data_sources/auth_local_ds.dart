import 'dart:convert';
import '../ models/user_model.dart';
import '../../../../core/cache/cache_helper.dart';
import '../../../../core/utils/constants.dart';

class AuthLocalDataSource {
  // ═══════════════════════════════════════════
  // 💾 Save User
  // ═══════════════════════════════════════════
  Future<void> saveUser(UserModel user) async {
    try {
      // حفظ كامل بيانات المستخدم كـ JSON
      final userJson = jsonEncode(user.toJson());
      await CacheHelper.saveData(
        key: AppConstants.kUserId,
        value: user.id,
      );
      await CacheHelper.saveData(
        key: AppConstants.kUserEmail,
        value: user.email,
      );
      await CacheHelper.saveData(
        key: AppConstants.kUserName,
        value: user.name,
      );
      if (user.phone != null) {
        await CacheHelper.saveData(
          key: AppConstants.kUserPhone,
          value: user.phone!,
        );
      }
      if (user.image != null) {
        await CacheHelper.saveData(
          key: AppConstants.kUserImage,
          value: user.image!,
        );
      }

      // حفظ حالة تسجيل الدخول
      await CacheHelper.saveData(
        key: AppConstants.kIsLoggedIn,
        value: true,
      );
    } catch (e) {
      throw Exception('حدث خطأ أثناء حفظ بيانات المستخدم: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 📥 Get User
  // ═══════════════════════════════════════════
  Future<UserModel?> getUser() async {
    try {
      final userId = CacheHelper.getData(key: AppConstants.kUserId);
      if (userId == null) return null;

      final userName = CacheHelper.getData(key: AppConstants.kUserName);
      final userEmail = CacheHelper.getData(key: AppConstants.kUserEmail);
      final userPhone = CacheHelper.getData(key: AppConstants.kUserPhone);
      final userImage = CacheHelper.getData(key: AppConstants.kUserImage);

      if (userName == null || userEmail == null) return null;

      return UserModel(
        id: userId,
        name: userName,
        email: userEmail,
        phone: userPhone,
        image: userImage,
      );
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب بيانات المستخدم: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Delete User (عند Logout)
  // ═══════════════════════════════════════════
  Future<void> deleteUser() async {
    try {
      await CacheHelper.removeData(key: AppConstants.kUserId);
      await CacheHelper.removeData(key: AppConstants.kUserEmail);
      await CacheHelper.removeData(key: AppConstants.kUserName);
      await CacheHelper.removeData(key: AppConstants.kUserPhone);
      await CacheHelper.removeData(key: AppConstants.kUserImage);
      await CacheHelper.removeData(key: AppConstants.kIsLoggedIn);
    } catch (e) {
      throw Exception('حدث خطأ أثناء حذف بيانات المستخدم: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ✅ Check if User is Logged In
  // ═══════════════════════════════════════════
  Future<bool> isLoggedIn() async {
    try {
      final isLoggedIn = CacheHelper.getData(key: AppConstants.kIsLoggedIn);
      return isLoggedIn ?? false;
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════════
  // 🔄 Update User
  // ═══════════════════════════════════════════
  Future<void> updateUser(UserModel user) async {
    try {
      await saveUser(user);
    } catch (e) {
      throw Exception('حدث خطأ أثناء تحديث بيانات المستخدم: ${e.toString()}');
    }
  }
}