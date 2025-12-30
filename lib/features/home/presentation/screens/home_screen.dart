import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../logic/cubit/home_cubit.dart';
import '../../logic/cubit/home_state.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'الكل';

  @override
  void initState() {
    super.initState();
    // جلب المنتجات والفئات عند فتح الشاشة
    context.read<HomeCubit>().getAllProducts();
    context.read<HomeCubit>().getAllCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('متجري'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.search);
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.cart);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<HomeCubit>().getAllProducts(forceRefresh: true);
          await context.read<HomeCubit>().getAllCategories(forceRefresh: true);
        },
        child: CustomScrollView(
          slivers: [
            // Categories Section
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'الفئات',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      if (state is CategoriesSuccess) {
                        return SizedBox(
                          height: 50,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            children: [
                              // "الكل" Category
                              CategoryChip(
                                category: 'الكل',
                                isSelected: _selectedCategory == 'الكل',
                                onTap: () {
                                  setState(() => _selectedCategory = 'الكل');
                                  context
                                      .read<HomeCubit>()
                                      .getAllProducts(forceRefresh: true);
                                },
                              ),
                              // Categories من API
                              ...state.categories.map(
                                    (category) => CategoryChip(
                                  category: category,
                                  isSelected: _selectedCategory == category,
                                  onTap: () {
                                    setState(() => _selectedCategory = category);
                                    context
                                        .read<HomeCubit>()
                                        .getProductsByCategory(category);
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // Products Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Text(
                      'المنتجات',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        // TODO: View All Products
                      },
                      child: const Text('عرض الكل'),
                    ),
                  ],
                ),
              ),
            ),

            // Products Grid
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is ProductsLoading) {
                  return const SliverFillRemaining(
                    child: LoadingWidget(),
                  );
                } else if (state is ProductsSuccess) {
                  if (state.products.isEmpty) {
                    return const SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.inbox, size: 80, color: Colors.grey),
                            SizedBox(height: 16),
                            Text(
                              'لا توجد منتجات',
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          return ProductCard(product: state.products[index]);
                        },
                        childCount: state.products.length,
                      ),
                    ),
                  );
                } else if (state is ProductsError) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline,
                              size: 80, color: Colors.red),
                          const SizedBox(height: 16),
                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              context
                                  .read<HomeCubit>()
                                  .getAllProducts(forceRefresh: true);
                            },
                            child: const Text('إعادة المحاولة'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return const SliverFillRemaining(
                  child: Center(child: Text('ابدأ بتصفح المنتجات')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}