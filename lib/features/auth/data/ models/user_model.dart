import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? image;
  final DateTime? createdAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.image,
    this.createdAt,
  });

  // ═══════════════════════════════════════════
  // 📥 From JSON (من Firebase)
  // ═══════════════════════════════════════════
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      image: json['image']??'',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
    );
  }

  // ═══════════════════════════════════════════
  // 📤 To JSON (للحفظ في Firebase)
  // ═══════════════════════════════════════════
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'image': image,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // ═══════════════════════════════════════════
  // 📋 Copy With (للتعديل)
  // ═══════════════════════════════════════════
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? image,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      image: image ?? this.image,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // ═══════════════════════════════════════════
  // 🔍 Equatable (للمقارنة)
  // ═══════════════════════════════════════════
  @override
  List<Object?> get props => [id, name, email, phone, image, createdAt];

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, phone: $phone)';
  }
}