import 'package:flutter/material.dart';

// ═══════════════════════════════════════════
// 📱 Context Extensions
// ═══════════════════════════════════════════
extension ContextExtensions on BuildContext {
  // للحصول على حجم الشاشة
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  // للتنقل بين الصفحات
  Future<dynamic> push(Widget page) {
    return Navigator.push(
      this,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Future<dynamic> pushReplacement(Widget page) {
    return Navigator.pushReplacement(
      this,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Future<dynamic> pushAndRemoveUntil(Widget page) {
    return Navigator.pushAndRemoveUntil(
      this,
      MaterialPageRoute(builder: (_) => page),
          (route) => false,
    );
  }

  void pop() {
    Navigator.pop(this);
  }

  // لإظهار SnackBar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // للحصول على Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}

// ═══════════════════════════════════════════
// 🔢 Number Extensions
// ═══════════════════════════════════════════
extension NumberExtensions on num {
  // لإضافة مسافات بين الأرقام
  String get withComma {
    return toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match match) => '${match[1]},',
    );
  }

  // لإضافة رمز العملة
  String toCurrency({String symbol = 'ج.م'}) {
    return '$withComma $symbol';
  }

  // للتحويل إلى نسبة مئوية
  String toPercentage() {
    return '${(this * 100).toStringAsFixed(0)}%';
  }
}

// ═══════════════════════════════════════════
// 📝 String Extensions
// ═══════════════════════════════════════════
extension StringExtensions on String {
  // للتحقق من أن النص فارغ
  bool get isEmptyOrNull => isEmpty;

  // لتحويل أول حرف لـ Capital
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  // لإزالة المسافات الزائدة
  String get removeExtraSpaces {
    return trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  // للتحقق من صحة البريد الإلكتروني
  bool get isValidEmail {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(this);
  }

  // للتحقق من صحة رقم الهاتف
  bool get isValidPhone {
    final cleanPhone = replaceAll(RegExp(r'[\s-]'), '');
    return RegExp(r'^[0-9]{10,15}$').hasMatch(cleanPhone);
  }
}

// ═══════════════════════════════════════════
// 📅 DateTime Extensions
// ═══════════════════════════════════════════
extension DateTimeExtensions on DateTime {
  // لتنسيق التاريخ
  String get formattedDate {
    return '$day/$month/$year';
  }

  String get formattedTime {
    final hour = this.hour > 12 ? this.hour - 12 : this.hour;
    final period = this.hour >= 12 ? 'م' : 'ص';
    return '$hour:${minute.toString().padLeft(2, '0')} $period';
  }

  String get formattedDateTime {
    return '$formattedDate في $formattedTime';
  }

  // للتحقق من أن التاريخ اليوم
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  // للحصول على الفرق بالأيام
  int daysDifference(DateTime other) {
    return difference(other).inDays.abs();
  }
}

// ═══════════════════════════════════════════
// 🎨 Widget Extensions
// ═══════════════════════════════════════════
extension WidgetExtensions on Widget {
  // لإضافة Padding
  Widget paddingAll(double value) {
    return Padding(
      padding: EdgeInsets.all(value),
      child: this,
    );
  }

  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: vertical,
      ),
      child: this,
    );
  }

  // لإضافة Center
  Widget get center {
    return Center(child: this);
  }

  // لإضافة Expanded
  Widget get expanded {
    return Expanded(child: this);
  }

  // لجعل Widget قابل للضغط
  Widget onTap(VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: this,
    );
  }
}