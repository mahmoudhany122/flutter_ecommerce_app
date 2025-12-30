class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://fakestoreapi.com';

  
  // ═══════════════════════════════════════════
  // 📦 Products Endpoints
  // ═══════════════════════════════════════════

  // جلب كل المنتجات
  static const String products = '/products';

  // جلب منتج واحد بالـ ID
  // مثال: /products/1
  static String getProductById(int id) {
    return '/products/$id';
  }

  // جلب كل الفئات
  // Response: ["electronics", "jewelery", "men's clothing", "women's clothing"]
  static const String categories = '/products/categories';

  // جلب منتجات فئة معينة
  // مثال: /products/category/jewelery
  static String getProductsByCategory(String category) {
    return '/products/category/$category';
  }

  // ═══════════════════════════════════════════
  // 🛒 Cart Endpoints
  // ═══════════════════════════════════════════

  // جلب كل السلات
  static const String carts = '/carts';

  // جلب سلة واحدة بالـ ID
  static String getCartById(int id) {
    return '/carts/$id';
  }

  // ═══════════════════════════════════════════
  // 👤 Users Endpoints
  // ═══════════════════════════════════════════

  // جلب كل المستخدمين
  static const String users = '/users';

  // جلب مستخدم واحد بالـ ID
  static String getUserById(int id) {
    return '/users/$id';
  }
}