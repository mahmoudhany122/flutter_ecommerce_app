import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/cubit/theme_cubit.dart';
import '../../../auth/logic/cubit/auth_cubit.dart';
import '../../../auth/logic/cubit/auth_state.dart';
import '../widgets/profile_menu_item.dart';
import '../../../../core/localization/cubit/language_cubit.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                // User Info Section
                _buildUserInfo(context, state),
                const SizedBox(height: 20),

                // Menu Items
                _buildMenuSection(
                  context,
                  title: 'الحساب',
                  items: [
                    ProfileMenuItem(
                      icon: Icons.shopping_bag_outlined,
                      title: 'طلباتي',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('قريباً')),
                        );
                      },
                    ),
                    ProfileMenuItem(
                      icon: Icons.location_on_outlined,
                      title: 'عناويني',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('قريباً')),
                        );
                      },
                    ),
                    ProfileMenuItem(
                      icon: Icons.payment_outlined,
                      title: 'طرق الدفع',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('قريباً')),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Settings Section
                _buildMenuSection(
                  context,
                  title: 'الإعدادات',
                  items: [
                    ProfileMenuItem(
                      icon: Icons.notifications_outlined,
                      title: 'الإشعارات',
                      trailing: Switch(
                        value: true,
                        onChanged: (value) {
                          // TODO: Toggle notifications
                        },
                      ),
                      onTap: null,
                    ),
                    ProfileMenuItem(
                      icon: Icons.language_outlined,
                      title: 'اللغة',
                      trailing: BlocBuilder<LanguageCubit, Locale>(
                        builder: (context, locale) {
                          return TextButton(
                            onPressed: () {
                              context.read<LanguageCubit>().toggleLanguage();
                            },
                            child: Text(
                              locale.languageCode == 'ar' ? 'English' : 'العربية',
                            ),
                          );
                        },
                      ),
                      onTap: null,
                    ),
                    ProfileMenuItem(
                      icon: Icons.dark_mode_outlined,
                      title: 'المظهر',
                      trailing: BlocBuilder<ThemeCubit, ThemeMode>(
                        builder: (context, themeMode) {
                          return Switch(
                            value: themeMode == ThemeMode.dark,
                            onChanged: (value) {
                              context.read<ThemeCubit>().toggleTheme();
                            },
                          );
                        },
                      ),
                      onTap: null,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Support Section
                _buildMenuSection(
                  context,
                  title: 'الدعم',
                  items: [
                    ProfileMenuItem(
                      icon: Icons.help_outline,
                      title: 'مركز المساعدة',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('قريباً')),
                        );
                      },
                    ),
                    ProfileMenuItem(
                      icon: Icons.info_outline,
                      title: 'من نحن',
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.aboutUs);
                      },
                    ),
                    ProfileMenuItem(
                      icon: Icons.contact_support_outlined,
                      title: 'اتصل بنا',
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.contactUs);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Legal Section
                _buildMenuSection(
                  context,
                  title: 'قانوني',
                  items: [
                    ProfileMenuItem(
                      icon: Icons.privacy_tip_outlined,
                      title: 'سياسة الخصوصية',
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.privacyPolicy);
                      },
                    ),
                    ProfileMenuItem(
                      icon: Icons.description_outlined,
                      title: 'الشروط والأحكام',
                      onTap: () {
                        Navigator.pushNamed(
                            context, AppRoutes.termsAndConditions);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Logout Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showLogoutDialog(context),
                      icon: const Icon(Icons.logout),
                      label: const Text('تسجيل الخروج'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // App Version
                Text(
                  'الإصدار 1.0.0',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════
  // 👤 User Info Section
  // ═══════════════════════════════════════════
  Widget _buildUserInfo(BuildContext context, AuthState state) {
    String userName = 'مستخدم';
    String userEmail = 'user@example.com';

    if (state is UserLoaded) {
      userName = state.user.name;
      userEmail = state.user.email;
    } else if (state is LoginSuccess) {
      userName = state.user.name;
      userEmail = state.user.email;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryColor,
            AppColors.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: Text(
              userName[0].toUpperCase(),
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          const SizedBox(width: 16),

          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userEmail,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          // Edit Button
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تعديل الملف الشخصي قريباً')),
              );
            },
            icon: const Icon(Icons.edit, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  // 📋 Menu Section
  // ═══════════════════════════════════════════
  Widget _buildMenuSection(
      BuildContext context, {
        required String title,
        required List<Widget> items,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[200]!),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════
  // 🚪 Logout Dialog
  // ═══════════════════════════════════════════
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AuthCubit>().logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                    (route) => false,
              );
            },
            child: const Text(
              'تسجيل الخروج',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}