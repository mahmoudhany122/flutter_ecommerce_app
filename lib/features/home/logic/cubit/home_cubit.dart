import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/ models/product_model.dart';
import '../../data/repositories/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository homeRepository;

  // Cache للبيانات
  List<ProductModel>? _cachedProducts;
  List<String>? _cachedCategories;

  HomeCubit({required this.homeRepository}) : super(HomeInitial());

  // ═══════════════════════════════════════════
  // 📦 Get All Products
  // ═══════════════════════════════════════════
  Future<void> getAllProducts({bool forceRefresh = false}) async {
    // استخدام Cache إذا كان موجود
    if (_cachedProducts != null && !forceRefresh) {
      emit(ProductsSuccess(products: _cachedProducts!));
      return;
    }

    emit(ProductsLoading());

    try {
      final products = await homeRepository.getAllProducts();
      _cachedProducts = products;
      emit(ProductsSuccess(products: products));
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 🔍 Get Product by ID
  // ═══════════════════════════════════════════
  Future<void> getProductById(int id) async {
    emit(ProductDetailsLoading());

    try {
      final product = await homeRepository.getProductById(id);
      emit(ProductDetailsSuccess(product: product));
    } catch (e) {
      emit(ProductDetailsError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 📂 Get All Categories
  // ═══════════════════════════════════════════
  Future<void> getAllCategories({bool forceRefresh = false}) async {
    // استخدام Cache إذا كان موجود
    if (_cachedCategories != null && !forceRefresh) {
      emit(CategoriesSuccess(categories: _cachedCategories!));
      return;
    }

    emit(CategoriesLoading());

    try {
      final categories = await homeRepository.getAllCategories();
      _cachedCategories = categories;
      emit(CategoriesSuccess(categories: categories));
    } catch (e) {
      emit(CategoriesError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 📦 Get Products by Category
  // ═══════════════════════════════════════════
  Future<void> getProductsByCategory(String category) async {
    emit(ProductsLoading());

    try {
      final products = await homeRepository.getProductsByCategory(category);
      emit(ProductsSuccess(products: products));
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 🔍 Search Products
  // ═══════════════════════════════════════════
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      emit(const SearchSuccess(products: []));
      return;
    }

    emit(SearchLoading());

    try {
      final products = await homeRepository.searchProducts(query);
      emit(SearchSuccess(products: products));
    } catch (e) {
      emit(SearchError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // ⭐ Get Popular Products
  // ═══════════════════════════════════════════
  Future<void> getPopularProducts() async {
    emit(ProductsLoading());

    try {
      final products = await homeRepository.getPopularProducts();
      emit(ProductsSuccess(products: products));
    } catch (e) {
      emit(ProductsError(message: e.toString()));
    }
  }


  // ═══════════════════════════════════════════
  // 🔄 Clear Cache
  // ═══════════════════════════════════════════
  void clearCache() {
    _cachedProducts = null;
    _cachedCategories = null;
  }
}