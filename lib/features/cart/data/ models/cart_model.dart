import 'package:equatable/equatable.dart';
import '../../../home/data/ models/product_model.dart';


class CartItemModel extends Equatable {
  final ProductModel product;
  final int quantity;

  const CartItemModel({
    required this.product,
    required this.quantity,
  });

  // ═══════════════════════════════════════════
  // 💰 Calculate Total Price
  // ═══════════════════════════════════════════
  double get totalPrice => product.price * quantity;

  // ═══════════════════════════════════════════
  // 📥 From JSON
  // ═══════════════════════════════════════════
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
    );
  }

  // ═══════════════════════════════════════════
  // 📤 To JSON
  // ═══════════════════════════════════════════
  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
    };
  }

  // ═══════════════════════════════════════════
  // 📋 Copy With
  // ═══════════════════════════════════════════
  CartItemModel copyWith({
    ProductModel? product,
    int? quantity,
  }) {
    return CartItemModel(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  // ═══════════════════════════════════════════
  // 🔍 Equatable
  // ═══════════════════════════════════════════
  @override
  List<Object?> get props => [product.id, quantity];

  @override
  String toString() {
    return 'CartItemModel(productId: ${product.id}, quantity: $quantity, totalPrice: $totalPrice)';
  }
}