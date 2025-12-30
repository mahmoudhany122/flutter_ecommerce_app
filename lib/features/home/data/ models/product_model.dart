import 'package:equatable/equatable.dart';
import 'rating_model.dart';

class ProductModel extends Equatable {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final RatingModel rating;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  // ═══════════════════════════════════════════
  // 📥 From JSON (من API)
  // ═══════════════════════════════════════════
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: RatingModel.fromJson(json['rating'] ?? {}),
    );
  }

  // ═══════════════════════════════════════════
  // 📤 To JSON
  // ═══════════════════════════════════════════
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': rating.toJson(),
    };
  }

  // ═══════════════════════════════════════════
  // 📋 Copy With
  // ═══════════════════════════════════════════
  ProductModel copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
    RatingModel? rating,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      image: image ?? this.image,
      rating: rating ?? this.rating,
    );
  }

  // ═══════════════════════════════════════════
  // 🔍 Equatable
  // ═══════════════════════════════════════════
  @override
  List<Object?> get props => [id, title, price, description, category, image, rating];

  @override
  String toString() {
    return 'ProductModel(id: $id, title: $title, price: $price, category: $category)';
  }
}