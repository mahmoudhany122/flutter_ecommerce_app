import '../ models/cart_model.dart';
import '../data_sources/cart_local_ds.dart';


class CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepository({required this.localDataSource});

  // ═══════════════════════════════════════════
  // 📥 Get Cart Items
  // ═══════════════════════════════════════════
  Future<List<CartItemModel>> getCartItems() async {
    try {
      return await localDataSource.getCartItems();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Add to Cart
  // ═══════════════════════════════════════════
  Future<void> addToCart(CartItemModel item) async {
    try {
      await localDataSource.addToCart(item);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // ➖ Update Quantity
  // ═══════════════════════════════════════════
  Future<void> updateQuantity(int productId, int quantity) async {
    try {
      await localDataSource.updateQuantity(productId, quantity);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Remove from Cart
  // ═══════════════════════════════════════════
  Future<void> removeFromCart(int productId) async {
    try {
      await localDataSource.removeFromCart(productId);
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Clear Cart
  // ═══════════════════════════════════════════
  Future<void> clearCart() async {
    try {
      await localDataSource.clearCart();
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 📊 Get Cart Count
  // ═══════════════════════════════════════════
  Future<int> getCartCount() async {
    try {
      return await localDataSource.getCartCount();
    } catch (e) {
      return 0;
    }
  }

  // ═══════════════════════════════════════════
  // 💰 Calculate Total
  // ═══════════════════════════════════════════
  Future<double> calculateTotal() async {
    try {
      final items = await getCartItems();
      double total = 0;
      for (var item in items) {
        total += item.totalPrice;
      }
      return total;
    } catch (e) {
      return 0;
    }
  }
}