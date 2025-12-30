import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit({required this.authRepository}) : super(AuthInitial());

  // ═══════════════════════════════════════════
  // 🔐 Login
  // ═══════════════════════════════════════════
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());

    try {
      final user = await authRepository.login(
        email: email,
        password: password,
      );

      emit(LoginSuccess(user: user));
    } catch (e) {
      emit(LoginError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 📝 Register
  // ═══════════════════════════════════════════
  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    emit(RegisterLoading());

    try {
      final user = await authRepository.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );

      emit(RegisterSuccess(user: user));
    } catch (e) {
      emit(RegisterError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 🚪 Logout
  // ═══════════════════════════════════════════
  Future<void> logout() async {
    emit(LogoutLoading());

    try {
      await authRepository.logout();
      emit(LogoutSuccess());
    } catch (e) {
      emit(LogoutError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 👤 Load Current User (للـ Auto Login)
  // ═══════════════════════════════════════════
  Future<void> loadCurrentUser() async {
    try {
      final isLoggedIn = await authRepository.isLoggedIn();

      if (isLoggedIn) {
        final user = await authRepository.getCurrentUser();
        if (user != null) {
          emit(UserLoaded(user: user));
        } else {
          emit(AuthInitial());
        }
      } else {
        emit(AuthInitial());
      }
    } catch (e) {
      emit(AuthInitial());
    }
  }

  // ═══════════════════════════════════════════
  // 🔑 Google Sign In
  // ═══════════════════════════════════════════
  Future<void> signInWithGoogle() async {
    emit(GoogleSignInLoading());

    try {
      final user = await authRepository.signInWithGoogle();
      emit(GoogleSignInSuccess(user: user));
    } catch (e) {
      emit(GoogleSignInError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 🔄 Reset Password
  // ═══════════════════════════════════════════
  Future<void> resetPassword({required String email}) async {
    try {
      await authRepository.resetPassword(email: email);
    } catch (e) {
      rethrow;
    }
  }
}