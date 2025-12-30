import 'package:flutter/material.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/reigster_screen.dart';
import '../../features/favorites/presentation/screens/favourite_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart' as home_real;
import '../../features/cart/presentation/screens/cart_screen.dart' as cart_real;
import '../../features/favorites/presentation/screens/favourite_screen.dart' as fav_real;
import '../../features/home/presentation/screens/product_screen.dart';
import '../../features/onboarding/presentation/screens/onbarding_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart' as profile_real;

import '../../features/search/presentation/search_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/cart/presentation/screens/cart_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';


// ═══════════════════════════════════════════
// 📱 Route Names
// ═══════════════════════════════════════════
class AppRoutes {
  // Auth Routes
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main Routes
  static const String home = '/home';
  static const String mainLayout = '/main-layout';

  // Product Routes
  static const String productDetails = '/product-details';
  static const String products = '/products';
  static const String productsByCategory = '/products-by-category';

  // Cart Routes
  static const String cart = '/cart';
  static const String checkout = '/checkout';

  // Favorites Routes
  static const String favorites = '/favorites';

  // Profile Routes
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String myOrders = '/my-orders';
  static const String orderDetails = '/order-details';
  static const String settings = '/settings';

  // Other Routes
  static const String search = '/search';
  static const String notifications = '/notifications';
  static const String aboutUs = '/about-us';
  static const String contactUs = '/contact-us';
  static const String termsAndConditions = '/terms-and-conditions';
  static const String privacyPolicy = '/privacy-policy';
}

// ═══════════════════════════════════════════
// 🗺️ Route Generator
// ═══════════════════════════════════════════
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
    // Auth Routes
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

    // Main Routes
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case AppRoutes.mainLayout:
        return MaterialPageRoute(builder: (_) => const MainLayoutScreen());

    // Product Routes
      case AppRoutes.productDetails:
        final productId = settings.arguments as int?;
        return _buildPageTransition(
          ProductDetailsScreen(productId: productId ?? 0),
        );

    // Cart & Favorites
      case AppRoutes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case AppRoutes.favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());

    // Profile
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

    // Search
      case AppRoutes.search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());

    // Info Pages
      case AppRoutes.aboutUs:
        return MaterialPageRoute(builder: (_) => const AboutUsScreen());

      case AppRoutes.contactUs:
        return MaterialPageRoute(builder: (_) => const ContactUsScreen());

      case AppRoutes.termsAndConditions:
        return MaterialPageRoute(
            builder: (_) => const TermsAndConditionsScreen());

      case AppRoutes.privacyPolicy:
        return MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('404')),
            body: const Center(child: Text('الصفحة غير موجودة')),
          ),
        );
    }
  }

  // ═══════════════════════════════════════════
  // 🎨 Custom Page Transition
  // ═══════════════════════════════════════════
  static Route<dynamic> _buildPageTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }
}

// ═══════════════════════════════════════════
// 📱 Placeholder Screens
// ═══════════════════════════════════════════

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('نسيت كلمة المرور')),
    body: const Center(child: Text('Forgot Password Screen')),
  );
}

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const CartScreen(),
    const FavoritesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'السلة'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'المفضلة'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الحساب'),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الإعدادات')),
    body: const Center(
        child: Text('Settings Screen', style: TextStyle(fontSize: 24))),
  );
}

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('من نحن')),
    body: const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'متجري - تطبيق التسوق الإلكتروني',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'نحن نوفر لك تجربة تسوق مميزة مع مجموعة واسعة من المنتجات عالية الجودة.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          SizedBox(height: 24),
          Text(
            'مميزاتنا',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text('• منتجات أصلية ومضمونة\n'
              '• أسعار تنافسية\n'
              '• توصيل سريع\n'
              '• دعم فني على مدار الساعة\n'
              '• إمكانية الإرجاع والاستبدال',
              style: TextStyle(fontSize: 16, height: 1.8)),
        ],
      ),
    ),
  );
}

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('اتصل بنا')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'نحن هنا لمساعدتك',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          _buildContactItem(
            Icons.email,
            'البريد الإلكتروني',
            'support@ecommerce.com',
          ),
          const SizedBox(height: 16),
          _buildContactItem(
            Icons.phone,
            'الهاتف',
            '+20 123 456 7890',
          ),
          const SizedBox(height: 16),
          _buildContactItem(
            Icons.location_on,
            'العنوان',
            'القاهرة، مصر',
          ),
        ],
      ),
    ),
  );

  Widget _buildContactItem(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الشروط والأحكام')),
    body: const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الشروط والأحكام',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            '1. استخدام التطبيق',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'باستخدام هذا التطبيق، فإنك توافق على الالتزام بهذه الشروط والأحكام.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            '2. المنتجات والأسعار',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'نحن نبذل قصارى جهدنا لضمان دقة المعلومات، لكن الأسعار قد تتغير دون إشعار مسبق.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            '3. الدفع والتوصيل',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'نقبل طرق دفع متعددة ونوفر خدمة توصيل سريعة وآمنة.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
        ],
      ),
    ),
  );
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('سياسة الخصوصية')),
    body: const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'سياسة الخصوصية',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            '1. جمع البيانات',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'نقوم بجمع البيانات الضرورية فقط لتحسين تجربتك في التطبيق.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            '2. استخدام البيانات',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'نستخدم بياناتك لتحسين الخدمة وتوفير تجربة تسوق أفضل.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
          SizedBox(height: 16),
          Text(
            '3. حماية البيانات',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'نحن نلتزم بحماية بياناتك الشخصية باستخدام أحدث معايير الأمان.',
            style: TextStyle(fontSize: 16, height: 1.6),
          ),
        ],
      ),
    ),
  );
}