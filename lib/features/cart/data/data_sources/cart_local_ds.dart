import 'dart:convert';
import '../ models/cart_model.dart';
import '../../../../core/cache/cache_helper.dart';
import '../../../../core/utils/constants.dart';


class CartLocalDataSource {
  // ═══════════════════════════════════════════
  // 📥 Get Cart Items
  // ═══════════════════════════════════════════
  Future<List<CartItemModel>> getCartItems() async {
    try {
      final cartJson = CacheHelper.getData(key: AppConstants.kCartItems);

      if (cartJson == null) return [];

      final List<dynamic> cartList = jsonDecode(cartJson);
      return cartList
          .map((item) => CartItemModel.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception('حدث خطأ أثناء جلب السلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 💾 Save Cart Items
  // ═══════════════════════════════════════════
  Future<void> saveCartItems(List<CartItemModel> items) async {
    try {
      final cartJson = jsonEncode(
        items.map((item) => item.toJson()).toList(),
      );

      await CacheHelper.saveData(
        key: AppConstants.kCartItems,
        value: cartJson,
      );
    } catch (e) {
      throw Exception('حدث خطأ أثناء حفظ السلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Add Item to Cart
  // ═══════════════════════════════════════════
  Future<void> addToCart(CartItemModel item) async {
    try {
      final items = await getCartItems();

      // تحقق إذا كان المنتج موجود في السلة
      final existingIndex = items.indexWhere(
            (cartItem) => cartItem.product.id == item.product.id,
      );

      if (existingIndex != -1) {
        // زيادة الكمية إذا كان موجود
        items[existingIndex] = items[existingIndex].copyWith(
          quantity: items[existingIndex].quantity + item.quantity,
        );
      } else {
        // إضافة منتج جديد
        items.add(item);
      }

      await saveCartItems(items);
    } catch (e) {
      throw Exception('حدث خطأ أثناء إضافة المنتج: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // ➖ Update Item Quantity
  // ═══════════════════════════════════════════
  Future<void> updateQuantity(int productId, int quantity) async {
    try {
      final items = await getCartItems();

      final index = items.indexWhere(
            (item) => item.product.id == productId,
      );

      if (index != -1) {
        if (quantity <= 0) {
          items.removeAt(index);
        } else {
          items[index] = items[index].copyWith(quantity: quantity);
        }

        await saveCartItems(items);
      }
    } catch (e) {
      throw Exception('حدث خطأ أثناء تحديث الكمية: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Remove Item from Cart
  // ═══════════════════════════════════════════
  Future<void> removeFromCart(int productId) async {
    try {
      final items = await getCartItems();

      items.removeWhere((item) => item.product.id == productId);

      await saveCartItems(items);
    } catch (e) {
      throw Exception('حدث خطأ أثناء حذف المنتج: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Clear Cart
  // ═══════════════════════════════════════════
  Future<void> clearCart() async {
    try {
      await CacheHelper.removeData(key: AppConstants.kCartItems);
    } catch (e) {
      throw Exception('حدث خطأ أثناء مسح السلة: ${e.toString()}');
    }
  }

  // ═══════════════════════════════════════════
  // 📊 Get Cart Count
  // ═══════════════════════════════════════════
  Future<int> getCartCount() async {
    try {
      final items = await getCartItems();
      int total = 0;
      for (var item in items) {
        total += item.quantity;
      }
      return total;
    } catch (e) {
      return 0;
    }
  }
}