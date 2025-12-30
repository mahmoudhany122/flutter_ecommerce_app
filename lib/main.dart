import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/cache/cache_helper.dart';
import 'core/api/dio_helper.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'core/localization/cubit/language_cubit.dart';
import 'core/localization/app_localizations.dart';
import 'features/auth/data/data_sources/auth_remote_ds.dart';
import 'features/auth/data/data_sources/auth_local_ds.dart';
import 'features/auth/data/repositories/auth_repo.dart';
import 'features/auth/logic/cubit/auth_cubit.dart';
import 'features/favorites/data/data_sources/favourite_local_ds.dart';
import 'features/favorites/logic/cubit/favourite_cubit.dart';
import 'features/home/data/data_sources/home_remote_ds.dart';
import 'features/home/data/repositories/home_repo.dart';
import 'features/home/logic/cubit/home_cubit.dart';
import 'features/cart/data/data_sources/cart_local_ds.dart';
import 'features/cart/data/repositories/cart_repo.dart';
import 'features/cart/logic/cubit/cart_cubit.dart';
import 'features/favorites/data/repositories/favorites_repo.dart';
import 'package:flutter_localizations/flutter_localizations.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Initialize Cache Helper
  await CacheHelper.init();

  // Initialize Dio Helper
  DioHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Theme Cubit
        BlocProvider(
          create: (context) => ThemeCubit(),
        ),

        // Language Cubit
        BlocProvider(
          create: (context) => LanguageCubit(),
        ),

        // Auth Cubit
        BlocProvider(
          create: (context) => AuthCubit(
            authRepository: AuthRepository(
              remoteDataSource: AuthRemoteDataSource(),
              localDataSource: AuthLocalDataSource(),
            ),
          )..loadCurrentUser(),
        ),

        // Home Cubit
        BlocProvider(
          create: (context) => HomeCubit(
            homeRepository: HomeRepository(
              remoteDataSource: HomeRemoteDataSource(),
            ),
          ),
        ),

        // Cart Cubit
        BlocProvider(
          create: (context) => CartCubit(
            cartRepository: CartRepository(
              localDataSource: CartLocalDataSource(),
            ),
          ),
        ),

        // Favorites Cubit
        BlocProvider(
          create: (context) => FavoritesCubit(
            favoritesRepository: FavoritesRepository(
              localDataSource: FavoritesLocalDataSource(),
            ),
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LanguageCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                title: 'E-Commerce App',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                locale: locale,
                supportedLocales: const [
                  Locale('ar'),
                  Locale('en'),
                ],
                localizationsDelegates: const [
                  AppLocalizations.delegate,

                  // 🔥 دول الإلزاميين
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],

                onGenerateRoute: AppRouter.generateRoute,
                initialRoute: AppRoutes.splash,
              );
            },
          );
        },
      ),
    );
  }
}