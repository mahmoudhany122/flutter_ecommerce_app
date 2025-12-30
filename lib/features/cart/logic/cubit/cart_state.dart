import 'package:equatable/equatable.dart';

import '../../data/ models/cart_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

// ═══════════════════════════════════════════
// 🎯 Initial State
// ═══════════════════════════════════════════
class CartInitial extends CartState {}

// ═══════════════════════════════════════════
// 🛒 Cart Loaded State
// ═══════════════════════════════════════════
class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItemModel> items;
  final double total;
  final int itemCount;

  const CartLoaded({
    required this.items,
    required this.total,
    required this.itemCount,
  });

  @override
  List<Object?> get props => [items, total, itemCount];

  // للتحقق إذا كانت السلة فارغة
  bool get isEmpty => items.isEmpty;
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// ➕ Add to Cart States
// ═══════════════════════════════════════════
class AddToCartLoading extends CartState {}

class AddToCartSuccess extends CartState {
  final String message;

  const AddToCartSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class AddToCartError extends CartState {
  final String message;

  const AddToCartError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🔄 Update Quantity States
// ═══════════════════════════════════════════
class UpdateQuantityLoading extends CartState {}

class UpdateQuantitySuccess extends CartState {}

class UpdateQuantityError extends CartState {
  final String message;

  const UpdateQuantityError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🗑️ Remove from Cart States
// ═══════════════════════════════════════════
class RemoveFromCartLoading extends CartState {}

class RemoveFromCartSuccess extends CartState {
  final String message;

  const RemoveFromCartSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class RemoveFromCartError extends CartState {
  final String message;

  const RemoveFromCartError({required this.message});

  @override
  List<Object?> get props => [message];
}