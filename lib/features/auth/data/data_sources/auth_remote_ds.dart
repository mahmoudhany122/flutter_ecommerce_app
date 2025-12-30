import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../ models/user_model.dart';


class AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ═══════════════════════════════════════════
  // 🔐 Login with Email & Password
  // ═══════════════════════════════════════════
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // تسجيل الدخول بـ Firebase Auth
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // جلب بيانات المستخدم من Firestore
      final userDoc = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('بيانات المستخدم غير موجودة');
      }

      return UserModel.fromJson({
        'id': userCredential.user!.uid,
        ...userDoc.data()!,
      });
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception('حدث خطأ أثناء تسجيل الدخول: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 📝 Register with Email & Password
  // ═══════════════════════════════════════════
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      // إنشاء حساب بـ Firebase Auth
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // إنشاء UserModel
      final user = UserModel(
        id: userCredential.user!.uid,
        name: name,
        email: email,
        phone: phone,
        createdAt: DateTime.now(),
      );

      // حفظ بيانات المستخدم في Firestore
      await _firestore.collection('users').doc(user.id).set(user.toJson());

      // تحديث اسم المستخدم في Firebase Auth
      await userCredential.user!.updateDisplayName(name);

      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception('حدث خطأ أثناء التسجيل: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🚪 Logout
  // ═══════════════════════════════════════════
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw Exception('حدث خطأ أثناء تسجيل الخروج: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🔑 Google Sign In
  // ═══════════════════════════════════════════
  Future<UserModel> signInWithGoogle() async {
    try {
      // سيتم إضافة Google Sign In لاحقاً
      // يحتاج google_sign_in package
      throw UnimplementedError('Google Sign In سيتم إضافته لاحقاً');
    } catch (e) {
      throw Exception('حدث خطأ أثناء تسجيل الدخول بجوجل: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 👤 Get Current User
  // ═══════════════════════════════════════════
  Future<UserModel?> getCurrentUser() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) return null;

      final userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (!userDoc.exists) return null;

      return UserModel.fromJson({
        'id': currentUser.uid,
        ...userDoc.data()!,
      });
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب بيانات المستخدم: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🔄 Reset Password
  // ═══════════════════════════════════════════
  Future<void> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthException(e);
    } catch (e) {
      throw Exception('حدث خطأ أثناء إعادة تعيين كلمة المرور: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ⚠️ Handle Firebase Auth Exceptions
  // ═══════════════════════════════════════════
  String _handleFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'المستخدم غير موجود';
      case 'wrong-password':
        return 'كلمة المرور غير صحيحة';
      case 'email-already-in-use':
        return 'البريد الإلكتروني مستخدم بالفعل';
      case 'invalid-email':
        return 'البريد الإلكتروني غير صحيح';
      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً';
      case 'network-request-failed':
        return 'تحقق من اتصال الإنترنت';
      case 'too-many-requests':
        return 'محاولات كثيرة، حاول لاحقاً';
      default:
        return 'حدث خطأ: ${e.message}';
    }
  }
}