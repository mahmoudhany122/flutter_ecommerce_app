import '../ models/product_model.dart';
import '../../../../core/api/dio_helper.dart';
import '../../../../core/api/api_constants.dart';

class HomeRemoteDataSource {
  // ═══════════════════════════════════════════
  // 📦 Get All Products
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstants.products,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('فشل في جلب المنتجات');
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب المنتجات: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🔍 Get Product by ID
  // ═══════════════════════════════════════════
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstants.getProductById(id),
      );

      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw Exception('فشل في جلب المنتج');
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب المنتج: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 📂 Get All Categories
  // ═══════════════════════════════════════════
  Future<List<String>> getAllCategories() async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstants.categories,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((category) => category.toString()).toList();
      } else {
        throw Exception('فشل في جلب الفئات');
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب الفئات: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 📦 Get Products by Category
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstants.getProductsByCategory(category),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('فشل في جلب منتجات الفئة');
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب منتجات الفئة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🔍 Search Products
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      // جلب كل المنتجات أولاً
      final allProducts = await getAllProducts();

      // البحث محلياً
      final searchResults = allProducts.where((product) {
        return product.title.toLowerCase().contains(query.toLowerCase()) ||
            product.description.toLowerCase().contains(query.toLowerCase()) ||
            product.category.toLowerCase().contains(query.toLowerCase());
      }).toList();

      return searchResults;
    } catch (e) {
      throw Exception('حدث خطأ أثناء البحث: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ⭐ Get Products with High Rating (4+)
  // ═══════════════════════════════════════════
  Future<List<ProductModel>> getPopularProducts() async {
    try {
      final allProducts = await getAllProducts();

      // فلترة المنتجات ذات التقييم العالي
      final popularProducts = allProducts
          .where((product) => product.rating.rate >= 4.0)
          .toList();

      // ترتيب حسب التقييم
      popularProducts.sort((a, b) => b.rating.rate.compareTo(a.rating.rate));

      return popularProducts.take(10).toList(); // أفضل 10 منتجات
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب المنتجات الشائعة: ${e.toString()}');
    }
  }
}