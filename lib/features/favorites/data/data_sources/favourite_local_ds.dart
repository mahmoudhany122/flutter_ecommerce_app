import 'dart:convert';
import '../../../../core/cache/cache_helper.dart';
import '../../../../core/utils/constants.dart';
import '../../../home/data/ models/product_model.dart';

class FavoritesLocalDataSource {
  // ═══════════════════════════════════════════
  // 📥 Get Favorites
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getFavorites() async {
    try {
      final favoritesJson = CacheHelper.getData(key: AppConstants.kFavoriteItems);

      if (favoritesJson == null) return [];

      final List<dynamic> favoritesList = jsonDecode(favoritesJson);
      return favoritesList
          .map((item) => ProductModel.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب المفضلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 💾 Save Favorites
  // ═══════════════════════════════════════════
  Future<void> saveFavorites(List<ProductModel> products) async {
    try {
      final favoritesJson = jsonEncode(
        products.map((product) => product.toJson()).toList(),
      );

      await CacheHelper.saveData(
        key: AppConstants.kFavoriteItems,
        value: favoritesJson,
      );
    } catch (e) {
      throw Exception('حدث خطأ أثناء حفظ المفضلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Add to Favorites
  // ═══════════════════════════════════════════
  Future<void> addToFavorites(ProductModel product) async {
    try {
      final favorites = await getFavorites();

      // تحقق إذا كان المنتج موجود في المفضلة
      final isExist = favorites.any((p) => p.id == product.id);

      if (!isExist) {
        favorites.add(product);
        await saveFavorites(favorites);
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء إضافة المنتج للمفضلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Remove from Favorites
  // ═══════════════════════════════════════════
  Future<void> removeFromFavorites(int productId) async {
    try {
      final favorites = await getFavorites();

      favorites.removeWhere((product) => product.id == productId);

      await saveFavorites(favorites);
    } catch (e) {
      throw Exception('حدث خطأ أثناء حذف المنتج من المفضلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ✅ Check if Product is Favorite
  // ═══════════════════════════════════════════
  Future<bool> isFavorite(int productId) async {
    try {
      final favorites = await getFavorites();
      return favorites.any((product) => product.id == productId);
    } catch (e) {
      return false;
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Clear Favorites
  // ═══════════════════════════════════════════
  Future<void> clearFavorites() async {
    try {
      await CacheHelper.removeData(key: AppConstants.kFavoriteItems);
    } catch (e) {
      throw Exception('حدث خطأ أثناء مسح المفضلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 📊 Get Favorites Count
  // ═══════════════════════════════════════════
  Future<int> getFavoritesCount() async {
    try {
      final favorites = await getFavorites();
      return favorites.length;
    } catch (e) {
      return 0;
    }
  }
}