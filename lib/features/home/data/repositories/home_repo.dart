import '../ models/product_model.dart';
import '../data_sources/home_remote_ds.dart';

class HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepository({required this.remoteDataSource});

  // ═══════════════════════════════════════════
  // 📦 Get All Products
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getAllProducts() async {
    try {
      return await remoteDataSource.getAllProducts();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🔍 Get Product by ID
  // ═══════════════════════════════════════════
  Future<ProductModel> getProductById(int id) async {
    try {
      return await remoteDataSource.getProductById(id);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 📂 Get All Categories
  // ═══════════════════════════════════════════
  Future<List<String>> getAllCategories() async {
    try {
      return await remoteDataSource.getAllCategories();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 📦 Get Products by Category
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      return await remoteDataSource.getProductsByCategory(category);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🔍 Search Products
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      return await remoteDataSource.searchProducts(query);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // ⭐ Get Popular Products
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getPopularProducts() async {
    try {
      return await remoteDataSource.getPopularProducts();
    } catch (e) {
      rethrow;
    }
  }
}