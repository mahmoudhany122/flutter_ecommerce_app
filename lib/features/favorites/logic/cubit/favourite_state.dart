import 'package:equatable/equatable.dart';

import '../../../home/data/ models/product_model.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

// ═══════════════════════════════════════════
// 🎯 Initial State
// ═══════════════════════════════════════════
class FavoritesInitial extends FavoritesState {}

// ═══════════════════════════════════════════
// ❤️ Favorites Loaded State
// ═══════════════════════════════════════════
class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<ProductModel> favorites;
  final int count;

  const FavoritesLoaded({
    required this.favorites,
    required this.count,
  });

  @override
  List<Object?> get props => [favorites, count];

  bool get isEmpty => favorites.isEmpty;
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// ➕ Add to Favorites States
// ═══════════════════════════════════════════
class AddToFavoritesSuccess extends FavoritesState {
  final String message;

  const AddToFavoritesSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class AddToFavoritesError extends FavoritesState {
  final String message;

  const AddToFavoritesError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🗑️ Remove from Favorites States
// ═══════════════════════════════════════════
class RemoveFromFavoritesSuccess extends FavoritesState {
  final String message;

  const RemoveFromFavoritesSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class RemoveFromFavoritesError extends FavoritesState {
  final String message;

  const RemoveFromFavoritesError({required this.message});

  @override
  List<Object?> get props => [message];
}