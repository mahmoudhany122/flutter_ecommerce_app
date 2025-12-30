import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/data/ models/product_model.dart';
import '../../data/ models/cart_model.dart';
import '../../data/repositories/cart_repo.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository cartRepository;

  CartCubit({required this.cartRepository}) : super(CartInitial());

  // ═══════════════════════════════════════════
  // 📥 Load Cart
  // ═══════════════════════════════════════════
  Future<void> loadCart() async {
    emit(CartLoading());

    try {
      final items = await cartRepository.getCartItems();
      final total = await cartRepository.calculateTotal();
      final count = await cartRepository.getCartCount();

      emit(CartLoaded(
        items: items,
        total: total,
        itemCount: count,
      ));
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Add to Cart
  // ═══════════════════════════════════════════
  Future<void> addToCart(CartItemModel item) async {
    try {
      await cartRepository.addToCart(item);
      emit(const AddToCartSuccess(message: 'تمت الإضافة إلى السلة'));

      // إعادة تحميل السلة
      await loadCart();
    } catch (e) {
      emit(AddToCartError(message: e.toString()));
      // إعادة تحميل السلة حتى في حالة الخطأ
      await loadCart();
    }
  }

  // ═══════════════════════════════════════════
  // ➕ Increase Quantity
  // ═══════════════════════════════════════════
  Future<void> increaseQuantity(int productId, int currentQuantity) async {
    try {
      await cartRepository.updateQuantity(productId, currentQuantity + 1);
      await loadCart();
    } catch (e) {
      emit(UpdateQuantityError(message: e.toString()));
      await loadCart();
    }
  }

  // ═══════════════════════════════════════════
  // ➖ Decrease Quantity
  // ═══════════════════════════════════════════
  Future<void> decreaseQuantity(int productId, int currentQuantity) async {
    try {
      if (currentQuantity > 1) {
        await cartRepository.updateQuantity(productId, currentQuantity - 1);
      } else {
        await cartRepository.removeFromCart(productId);
      }
      await loadCart();
    } catch (e) {
      emit(UpdateQuantityError(message: e.toString()));
      await loadCart();
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Remove from Cart
  // ═══════════════════════════════════════════
  Future<void> removeFromCart(int productId) async {
    try {
      await cartRepository.removeFromCart(productId);
      emit(const RemoveFromCartSuccess(message: 'تمت الإزالة من السلة'));
      await loadCart();
    } catch (e) {
      emit(RemoveFromCartError(message: e.toString()));
      await loadCart();
    }
  }

  // ═══════════════════════════════════════════
  // 🗑️ Clear Cart
  // ═══════════════════════════════════════════
  Future<void> clearCart() async {
    try {
      await cartRepository.clearCart();
      emit(const CartLoaded(items: [], total: 0, itemCount: 0));
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  // ═══════════════════════════════════════════
  // 📊 Get Cart Count (للـ Badge)
  // ═══════════════════════════════════════════
  Future<int> getCartCount() async {
    try {
      return await cartRepository.getCartCount();
    } catch (e) {
      return 0;
    }
  }
}