import '../../../home/data/ models/product_model.dart';
import '../data_sources/favourite_local_ds.dart';

class FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepository({required this.localDataSource});

  // ═══════════════════════════════════════════
  // 📥 Get Favorites
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getFavorites() async {
    try {
      return await localDataSource.getFavorites();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Add to Favorites
  // ═══════════════════════════════════════════
  Future<void> addToFavorites(ProductModel product) async {
    try {
      await localDataSource.addToFavorites(product);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Remove from Favorites
  // ═══════════════════════════════════════════
  Future<void> removeFromFavorites(int productId) async {
    try {
      await localDataSource.removeFromFavorites(productId);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // ✅ Check if Favorite
  // ═══════════════════════════════════════════
  Future<bool> isFavorite(int productId) async {
    try {
      return await localDataSource.isFavorite(productId);
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Clear Favorites
  // ═══════════════════════════════════════════
  Future<void> clearFavorites() async {
    try {
      await localDataSource.clearFavorites();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 📊 Get Count
  // ═══════════════════════════════════════════
  Future<int> getFavoritesCount() async {
    try {
      return await localDataSource.getFavoritesCount();
    } catch (e) {
      return 0;
    }
  }
}