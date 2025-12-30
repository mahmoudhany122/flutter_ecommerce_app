import 'package:equatable/equatable.dart';

class RatingModel extends Equatable {
  final double rate;
  final int count;

  const RatingModel({
    required this.rate,
    required this.count,
  });

  // ═══════════════════════════════════════════
  // 📥 From JSON
  // ═══════════════════════════════════════════
  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      rate: (json['rate'] ?? 0).toDouble(),
      count: json['count'] ?? 0,
    );
  }

  // ═══════════════════════════════════════════
  // 📤 To JSON
  // ═══════════════════════════════════════════
  Map<String, dynamic> toJson() {
    return {
      'rate': rate,
      'count': count,
    };
  }

  // ═══════════════════════════════════════════
  // 🔍 Equatable
  // ═══════════════════════════════════════════
  @override
  List<Object?> get props => [rate, count];

  @override
  String toString() {
    return 'RatingModel(rate: $rate, count: $count)';
  }
}