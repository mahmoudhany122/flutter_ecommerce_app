class AppConstants {
  // ═══════════════════════════════════════════
  // 🔑 Cache Keys (للـ SharedPreferences)
  // ═══════════════════════════════════════════
  static const String kUserToken = 'user_token';
  static const String kUserId = 'user_id';
  static const String kUserEmail = 'user_email';
  static const String kUserName = 'user_name';
  static const String kUserPhone = 'user_phone';
  static const String kUserImage = 'user_image';
  static const String kIsLoggedIn = 'is_logged_in';
  static const String kThemeMode = 'theme_mode'; // light, dark, system
  static const String kLanguageCode = 'language_code'; // ar, en
  static const String kIsFirstTime = 'is_first_time'; // للـ Onboarding

  // ═══════════════════════════════════════════
  // 🛒 Cart & Favorites Keys
  // ═══════════════════════════════════════════
  static const String kCartItems = 'cart_items';
  static const String kFavoriteItems = 'favorite_items';

  // ═══════════════════════════════════════════
  // 🔥 Firebase Collection Names
  // ═══════════════════════════════════════════
  static const String kUsersCollection = 'users';
  static const String kProductsCollection = 'products';
  static const String kOrdersCollection = 'orders';
  static const String kCategoriesCollection = 'categories';
  static const String kReviewsCollection = 'reviews';
  static const String kNotificationsCollection = 'notifications';

  // ═══════════════════════════════════════════
  // 📱 App Info
  // ═══════════════════════════════════════════
  static const String appName = 'E-Commerce App';
  static const String appVersion = '1.0.0';
  static const String supportEmail = 'support@ecommerce.com';
  static const String supportPhone = '+201234567890';

  // ═══════════════════════════════════════════
  // 🌐 Social Media Links
  // ═══════════════════════════════════════════
  static const String facebookUrl = 'https://facebook.com/ecommerce';
  static const String instagramUrl = 'https://instagram.com/ecommerce';
  static const String twitterUrl = 'https://twitter.com/ecommerce';
  static const String linkedinUrl = 'https://linkedin.com/company/ecommerce';

  // ═══════════════════════════════════════════
  // ⚙️ App Settings
  // ═══════════════════════════════════════════
  static const int requestTimeout = 30; // seconds
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 15;

  // ═══════════════════════════════════════════
  // 🖼️ Default Images
  // ═══════════════════════════════════════════
  static const String defaultUserImage = 'https://via.placeholder.com/150';
  static const String defaultProductImage = 'https://via.placeholder.com/300';
  static const String noImageAvailable = 'https://via.placeholder.com/400x300?text=No+Image';

  // ═══════════════════════════════════════════
  // 💳 Payment Methods
  // ═══════════════════════════════════════════
  static const String cashOnDelivery = 'cash_on_delivery';
  static const String creditCard = 'credit_card';
  static const String paypal = 'paypal';

  // ═══════════════════════════════════════════
  // 📦 Order Status
  // ═══════════════════════════════════════════
  static const String orderPending = 'pending';
  static const String orderProcessing = 'processing';
  static const String orderShipped = 'shipped';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';

  // ═══════════════════════════════════════════
  // 🎨 Animation Durations
  // ═══════════════════════════════════════════
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 300);
  static const Duration slowAnimation = Duration(milliseconds: 500);
}