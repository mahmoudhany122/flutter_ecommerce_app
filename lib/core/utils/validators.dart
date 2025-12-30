class Validators {
  // ═══════════════════════════════════════════
  // 📧 Email Validator
  // ═══════════════════════════════════════════
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }

    // Regex للتحقق من صحة البريد الإلكتروني
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'البريد الإلكتروني غير صحيح';
    }

    return null;
  }

  // ═══════════════════════════════════════════
  // 🔒 Password Validator
  // ═══════════════════════════════════════════
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }

    if (value.length < 6) {
      return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    }

    return null;
  }

  // ═══════════════════════════════════════════
  // 👤 Name Validator
  // ═══════════════════════════════════════════
  static String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'الاسم مطلوب';
    }

    if (value.length < 3) {
      return 'الاسم يجب أن يكون 3 أحرف على الأقل';
    }

    // التحقق من أن الاسم يحتوي على أحرف فقط
    final nameRegex = RegExp(r'^[a-zA-Zأ-ي\s]+$');
    if (!nameRegex.hasMatch(value)) {
      return 'الاسم يجب أن يحتوي على أحرف فقط';
    }

    return null;
  }

  // ═══════════════════════════════════════════
  // 📱 Phone Validator
  // ═══════════════════════════════════════════
  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب';
    }

    // إزالة المسافات والشرطات
    final cleanPhone = value.replaceAll(RegExp(r'[\s-]'), '');

    // التحقق من أن الرقم يحتوي على أرقام فقط
    if (!RegExp(r'^[0-9]+$').hasMatch(cleanPhone)) {
      return 'رقم الهاتف يجب أن يحتوي على أرقام فقط';
    }

    // التحقق من طول الرقم (10-15 رقم)
    if (cleanPhone.length < 10 || cleanPhone.length > 15) {
      return 'رقم الهاتف غير صحيح';
    }

    return null;
  }

  // ═══════════════════════════════════════════
  // 🔄 Confirm Password Validator
  // ═══════════════════════════════════════════
  static String? confirmPasswordValidator(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }

    if (value != password) {
      return 'كلمة المرور غير متطابقة';
    }

    return null;
  }

  // ═══════════════════════════════════════════
  // 📝 Required Field Validator
  // ═══════════════════════════════════════════
  static String? requiredValidator(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName مطلوب';
    }
    return null;
  }

  // ═══════════════════════════════════════════
  // 💳 Credit Card Validator
  // ═══════════════════════════════════════════
  static String? creditCardValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم البطاقة مطلوب';
    }

    // إزالة المسافات
    final cleanCard = value.replaceAll(' ', '');

    // التحقق من أن الرقم يحتوي على أرقام فقط
    if (!RegExp(r'^[0-9]+$').hasMatch(cleanCard)) {
      return 'رقم البطاقة يجب أن يحتوي على أرقام فقط';
    }

    // التحقق من طول الرقم (13-19 رقم)
    if (cleanCard.length < 13 || cleanCard.length > 19) {
      return 'رقم البطاقة غير صحيح';
    }

    return null;
  }
}