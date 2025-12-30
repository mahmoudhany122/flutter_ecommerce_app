import 'package:equatable/equatable.dart';

import '../../data/ models/user_model.dart';


abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// ═══════════════════════════════════════════
// 🎯 Initial State
// ═══════════════════════════════════════════
class AuthInitial extends AuthState {}

// ═══════════════════════════════════════════
// 🔐 Login States
// ═══════════════════════════════════════════
class LoginLoading extends AuthState {}

class LoginSuccess extends AuthState {
  final UserModel user;

  const LoginSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class LoginError extends AuthState {
  final String message;

  const LoginError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 📝 Register States
// ═══════════════════════════════════════════
class RegisterLoading extends AuthState {}

class RegisterSuccess extends AuthState {
  final UserModel user;

  const RegisterSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class RegisterError extends AuthState {
  final String message;

  const RegisterError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🚪 Logout States
// ═══════════════════════════════════════════
class LogoutLoading extends AuthState {}

class LogoutSuccess extends AuthState {}

class LogoutError extends AuthState {
  final String message;

  const LogoutError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🔑 Google Sign In States
// ═══════════════════════════════════════════
class GoogleSignInLoading extends AuthState {}

class GoogleSignInSuccess extends AuthState {
  final UserModel user;

  const GoogleSignInSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class GoogleSignInError extends AuthState {
  final String message;

  const GoogleSignInError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 👤 User Loaded State (للـ Auto Login)
// ═══════════════════════════════════════════
class UserLoaded extends AuthState {
  final UserModel user;

  const UserLoaded({required this.user});

  @override
  List<Object?> get props => [user];
}