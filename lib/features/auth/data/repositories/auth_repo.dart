import '../ models/user_model.dart';
import '../data_sources/auth_remote_ds.dart';
import '../data_sources/auth_local_ds.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  // ═══════════════════════════════════════════
  // 🔐 Login
  // ═══════════════════════════════════════════
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // تسجيل الدخول من Firebase
      final user = await remoteDataSource.login(
        email: email,
        password: password,
      );

      // حفظ البيانات محلياً
      await localDataSource.saveUser(user);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 📝 Register
  // ═══════════════════════════════════════════
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      // إنشاء حساب في Firebase
      final user = await remoteDataSource.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );

      // حفظ البيانات محلياً
      await localDataSource.saveUser(user);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🚪 Logout
  // ═══════════════════════════════════════════
  Future<void> logout() async {
    try {
      // تسجيل الخروج من Firebase
      await remoteDataSource.logout();

      // حذف البيانات المحلية
      await localDataSource.deleteUser();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // ✅ Check if Logged In
  // ═══════════════════════════════════════════
  Future<bool> isLoggedIn() async {
    try {
      return await localDataSource.isLoggedIn();
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════════
  // 👤 Get Current User
  // ═══════════════════════════════════════════
  Future<UserModel?> getCurrentUser() async {
    try {
      // محاولة جلب المستخدم من Local أولاً
      UserModel? localUser = await localDataSource.getUser();

      if (localUser != null) {
        return localUser;
      }

      // إذا لم يوجد محلياً، جلبه من Firebase
      final remoteUser = await remoteDataSource.getCurrentUser();

      if (remoteUser != null) {
        await localDataSource.saveUser(remoteUser);
      }

      return remoteUser;
    } catch (e) {
      return null;
    }
  }

  // ═══════════════════════════════════════════
  // 🔑 Google Sign In
  // ═══════════════════════════════════════════
  Future<UserModel> signInWithGoogle() async {
    try {
      final user = await remoteDataSource.signInWithGoogle();
      await localDataSource.saveUser(user);
      return user;
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🔄 Reset Password
  // ═══════════════════════════════════════════
  Future<void> resetPassword({required String email}) async {
    try {
      await remoteDataSource.resetPassword(email: email);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🔄 Update User
  // ═══════════════════════════════════════════
  Future<void> updateUser(UserModel user) async {
    try {
      await localDataSource.updateUser(user);
    } catch (e) {
      rethrow;
    }
  }
}