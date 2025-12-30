import 'package:equatable/equatable.dart';
import '../../data/ models/product_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

// ═══════════════════════════════════════════
// 🎯 Initial State
// ═══════════════════════════════════════════
class HomeInitial extends HomeState {}

// ═══════════════════════════════════════════
// 📦 Products States
// ═══════════════════════════════════════════
class ProductsLoading extends HomeState {}

class ProductsSuccess extends HomeState {
  final List<ProductModel> products;

  const ProductsSuccess({required this.products});

  @override
  List<Object?> get props => [products];
}

class ProductsError extends HomeState {
  final String message;

  const ProductsError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🔍 Single Product States
// ═══════════════════════════════════════════
class ProductDetailsLoading extends HomeState {}

class ProductDetailsSuccess extends HomeState {
  final ProductModel product;

  const ProductDetailsSuccess({required this.product});

  @override
  List<Object?> get props => [product];
}

class ProductDetailsError extends HomeState {
  final String message;

  const ProductDetailsError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 📂 Categories States
// ═══════════════════════════════════════════
class CategoriesLoading extends HomeState {}

class CategoriesSuccess extends HomeState {
  final List<String> categories;

  const CategoriesSuccess({required this.categories});

  @override
  List<Object?> get props => [categories];
}

class CategoriesError extends HomeState {
  final String message;

  const CategoriesError({required this.message});

  @override
  List<Object?> get props => [message];
}

// ═══════════════════════════════════════════
// 🔍 Search States
// ═══════════════════════════════════════════
class SearchLoading extends HomeState {}

class SearchSuccess extends HomeState {
  final List<ProductModel> products;

  const SearchSuccess({required this.products});

  @override
  List<Object?> get props => [products];
}

class SearchError extends HomeState {
  final String message;

  const SearchError({required this.message});

  @override
  List<Object?> get props => [message];
}