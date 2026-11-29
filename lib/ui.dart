// ============================================================================
// FILE: lib/ui.dart
// ROLE: Colorful Material 3 UI, Rich Product Cards, Detailed Specs & Animations
// ============================================================================

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main.dart';

// ============================================================================
// SECTION 1: COLORFUL THEME & DUMMYJSON 24+ CATEGORY PALETTES
// ============================================================================

class AppTheme {
  static const Color primaryColor = Color(0xFF4F46E5); // Vibrant Indigo
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF312E81);
  static const Color accentColor = Color(0xFF9333EA); // Vivid Purple
  static const Color pinkAccent = Color(0xFFEC4899); // Hot Pink
  static const Color cyanAccent = Color(0xFF06B6D4); // Bright Cyan
  static const Color amberAccent = Color(0xFFF59E0B); // Warm Gold

  static const Color surfaceColor = Colors.white;
  static const Color backgroundColor = Color(0xFFF4F6FB);
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color successColor = Color(0xFF10B981);
  static const Color errorColor = Color(0xFFEF4444);

  // Format slug categories like 'mens-shirts' -> 'Men's Shirts'
  static String formatCategoryName(String raw) {
    if (raw.isEmpty) return 'General';
    return raw
        .split('-')
        .map((word) => word.isEmpty
        ? ''
        : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
        .join(' ');
  }

  // Dynamic Color Gradients for all DummyJSON & Standard Categories
  static List<Color> getCategoryGradient(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('beauty') ||
        cat.contains('skin') ||
        cat.contains('women')) {
      return [const Color(0xFFDB2777), const Color(0xFFF472B6)]; // Rose -> Pink
    } else if (cat.contains('fragrance') || cat.contains('tops')) {
      return [
        const Color(0xFF7C3AED),
        const Color(0xFFC084FC)
      ]; // Purple -> Lavender
    } else if (cat.contains('furniture') ||
        cat.contains('home') ||
        cat.contains('kitchen')) {
      return [
        const Color(0xFFD97706),
        const Color(0xFFFBBF24)
      ]; // Amber -> Gold
    } else if (cat.contains('grocer')) {
      return [
        const Color(0xFF059669),
        const Color(0xFF34D399)
      ]; // Emerald -> Mint
    } else if (cat.contains('laptop') ||
        cat.contains('smart') ||
        cat.contains('tablet') ||
        cat.contains('mobile') ||
        cat.contains('electronic')) {
      return [
        const Color(0xFF0284C7),
        const Color(0xFF38BDF8)
      ]; // Cyber Blue -> Cyan
    } else if (cat.contains('watch') ||
        cat.contains('jewel') ||
        cat.contains('sunglass')) {
      return [
        const Color(0xFFEA580C),
        const Color(0xFFFB923C)
      ]; // Deep Orange -> Coral
    } else if (cat.contains('sport') ||
        cat.contains('vehicle') ||
        cat.contains('motor')) {
      return [
        const Color(0xFFDC2626),
        const Color(0xFFF87171)
      ]; // Crimson -> Red
    } else if (cat.contains('men') || cat.contains('shirt') || cat.contains('shoe')) {
      return [
        const Color(0xFF4F46E5),
        const Color(0xFF818CF8)
      ]; // Indigo -> Violet
    }
    return [primaryColor, accentColor];
  }

  static Color getCategoryColor(String category) {
    return getCategoryGradient(category).first;
  }

  // Dynamic Icons for all 24+ Categories
  static IconData getCategoryIcon(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('beauty') || cat.contains('skin')) {
      return Icons.face_retouching_natural_rounded;
    }
    if (cat.contains('fragrance')) return Icons.spa_rounded;
    if (cat.contains('furniture')) return Icons.chair_rounded;
    if (cat.contains('grocer')) return Icons.local_grocery_store_rounded;
    if (cat.contains('home')) return Icons.home_work_rounded;
    if (cat.contains('kitchen')) return Icons.soup_kitchen_rounded;
    if (cat.contains('laptop')) return Icons.laptop_mac_rounded;
    if (cat.contains('smart') || cat.contains('mobile') || cat.contains('tablet')) {
      return Icons.smartphone_rounded;
    }
    if (cat.contains('watch')) return Icons.watch_rounded;
    if (cat.contains('shoe')) return Icons.roller_skating_rounded;
    if (cat.contains('bag')) return Icons.shopping_bag_rounded;
    if (cat.contains('jewel')) return Icons.diamond_rounded;
    if (cat.contains('sunglass')) return Icons.wb_sunny_rounded;
    if (cat.contains('sport')) return Icons.sports_basketball_rounded;
    if (cat.contains('motor') || cat.contains('vehicle')) {
      return Icons.directions_car_filled_rounded;
    }
    if (cat.contains('women') || cat.contains('dress') || cat.contains('top')) {
      return Icons.style_rounded;
    }
    if (cat.contains('men') || cat.contains('shirt')) {
      return Icons.checkroom_rounded;
    }
    return Icons.category_rounded;
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: accentColor,
        surface: surfaceColor,
        surfaceContainerLowest: backgroundColor,
        error: errorColor,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceColor,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 2,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: borderSubtle, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor,
        indicatorColor: primaryColor.withValues(alpha: 0.14),
        elevation: 8,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: primaryColor,
            );
          }
          return const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primaryColor, size: 26);
          }
          return const IconThemeData(color: textSecondary, size: 24);
        }),
      ),
    );
  }
}

// ============================================================================
// SECTION 2: REUSABLE ANIMATION WRAPPERS
// ============================================================================

class BounceTap extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const BounceTap({super.key, required this.child, this.onTap});

  @override
  State<BounceTap> createState() => _BounceTapState();
}

class _BounceTapState extends State<BounceTap>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();
  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onTap?.call();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scale,
        child: widget.child,
      ),
    );
  }
}

class FadeSlideTransition extends StatelessWidget {
  final Widget child;
  final int index;

  const FadeSlideTransition({
    super.key,
    required this.child,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final duration = Duration(milliseconds: 320 + (index % 8) * 60);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 26 * (1 - value)),
            child: Transform.scale(
              scale: 0.94 + (0.06 * value),
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}

// ============================================================================
// SECTION 3: ROOT APP & SPLASH SCREEN
// ============================================================================

class SmartProductStoreApp extends StatelessWidget {
  const SmartProductStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Store',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().fetchProducts();
      context.read<CategoryProvider>().fetchCategories();
    });

    Future.delayed(const Duration(milliseconds: 2300), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 650),
            pageBuilder: (_, animation, __) => FadeTransition(
              opacity: animation,
              child: const MainShellScreen(),
            ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF312E81),
              Color(0xFF4F46E5),
              Color(0xFF9333EA),
              Color(0xFFEC4899),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(26),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.4),
                        width: 2.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.local_mall_rounded,
                      size: 68,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'SMART STORE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '✨ 100+ Products • 24+ Categories ✨',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  const SizedBox(
                    width: 34,
                    height: 34,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 4: MAIN NAVIGATION SHELL
// ============================================================================

class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    CategoriesScreen(),
    FavoritesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();
    final cartCount = context.watch<CartProvider>().totalCount;
    final favCount = context.watch<FavoriteProvider>().count;

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.97, end: 1.0).animate(animation),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(nav.currentIndex),
          child: _screens[nav.currentIndex],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: nav.currentIndex,
          onDestinationSelected: (index) => nav.setIndex(index),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront_rounded),
              label: 'Store',
            ),
            const NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view_rounded),
              label: 'Categories',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: favCount > 0,
                label: Text('$favCount'),
                backgroundColor: AppTheme.pinkAccent,
                child: const Icon(Icons.favorite_outline_rounded),
              ),
              selectedIcon: Badge(
                isLabelVisible: favCount > 0,
                label: Text('$favCount'),
                backgroundColor: AppTheme.pinkAccent,
                child: const Icon(Icons.favorite_rounded),
              ),
              label: 'Wishlist',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: cartCount > 0,
                label: Text('$cartCount'),
                backgroundColor: AppTheme.primaryColor,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              selectedIcon: Badge(
                isLabelVisible: cartCount > 0,
                label: Text('$cartCount'),
                backgroundColor: AppTheme.primaryColor,
                child: const Icon(Icons.shopping_cart_rounded),
              ),
              label: 'Cart',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 5: HOME SCREEN
// ============================================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProv = context.watch<ProductProvider>();
    final catProv = context.watch<CategoryProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.pinkAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [AppTheme.primaryDark, AppTheme.accentColor],
              ).createShader(bounds),
              child: const Text(
                'Smart Store',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: BounceTap(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                );
              },
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: AppTheme.primaryColor,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Search 100+ items...',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: AppTheme.primaryColor,
        onRefresh: () async {
          await Future.wait([
            context.read<ProductProvider>().fetchProducts(),
            context.read<CategoryProvider>().fetchCategories(),
          ]);
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            // Auto-Sliding Colorful Promotional Carousel
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: PromoBannerCarousel(),
              ),
            ),

            // Colorful Horizontal Category Pills with Icons
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          color: Colors.deepOrange,
                          size: 20,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Browse Categories',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: catProv.categories.length + 1,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final isAll = index == 0;
                        final categoryName =
                        isAll ? 'All' : catProv.categories[index - 1];
                        final isSelected =
                            productProv.selectedCategory.toLowerCase() ==
                                categoryName.toLowerCase();

                        final gradientColors = isAll
                            ? [AppTheme.primaryColor, AppTheme.accentColor]
                            : AppTheme.getCategoryGradient(categoryName);

                        return BounceTap(
                          onTap: () =>
                              productProv.setSelectedCategory(categoryName),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? LinearGradient(colors: gradientColors)
                                  : null,
                              color: isSelected ? null : Colors.white,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : AppTheme.borderSubtle,
                              ),
                              boxShadow: isSelected
                                  ? [
                                BoxShadow(
                                  color: gradientColors.first
                                      .withValues(alpha: 0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                                  : null,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isAll
                                      ? Icons.apps_rounded
                                      : AppTheme.getCategoryIcon(categoryName),
                                  size: 16,
                                  color: isSelected
                                      ? Colors.white
                                      : gradientColors.first,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isAll
                                      ? 'All Items'
                                      : AppTheme.formatCategoryName(
                                      categoryName),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: isSelected
                                        ? FontWeight.w800
                                        : FontWeight.w600,
                                    color: isSelected
                                        ? Colors.white
                                        : AppTheme.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            // Product Grid Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      productProv.selectedCategory == 'All'
                          ? '✨ All Featured Products'
                          : '🔥 ${AppTheme.formatCategoryName(productProv.selectedCategory)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${productProv.filteredProducts.length} Products',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // Responsive Product Grid
            if (productProv.isLoading)
              const SliverFillRemaining(
                child: LoadingWidget(message: 'Loading 100+ products...'),
              )
            else if (productProv.errorMessage != null)
              SliverFillRemaining(
                child: ErrorRetryWidget(
                  message: productProv.errorMessage!,
                  onRetry: () => productProv.fetchProducts(),
                ),
              )
            else if (productProv.filteredProducts.isEmpty)
                const SliverFillRemaining(
                  child: EmptyStateWidget(
                    icon: Icons.inventory_2_outlined,
                    title: 'No Products Found',
                    description:
                    'Try selecting "All Items" or another category chip.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.56, // Taller card to fit rich details
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final product = productProv.filteredProducts[index];
                        return FadeSlideTransition(
                          index: index,
                          child: ProductCard(product: product),
                        );
                      },
                      childCount: productProv.filteredProducts.length,
                    ),
                  ),
                ),

            const SliverToBoxAdapter(child: SizedBox(height: 28)),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 6: AUTO-SLIDING PROMO CAROUSEL (MATCHED WITH DUMMYJSON)
// ============================================================================

class PromoBannerCarousel extends StatefulWidget {
  const PromoBannerCarousel({super.key});

  @override
  State<PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<PromoBannerCarousel> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<Map<String, dynamic>> _banners = [
    {
      'tag': 'BEAUTY & GLOW',
      'title': 'Luxury Cosmetics\nFlat 30% Off',
      'button': 'Shop Beauty',
      'category': 'beauty',
      'icon': Icons.face_retouching_natural_rounded,
      'colors': [const Color(0xFFDB2777), const Color(0xFF9333EA)],
    },
    {
      'tag': 'PERFUME FEST',
      'title': 'Signature Scents\n& Fragrances',
      'button': 'Explore Scents',
      'category': 'fragrances',
      'icon': Icons.spa_rounded,
      'colors': [const Color(0xFF4F46E5), const Color(0xFF06B6D4)],
    },
    {
      'tag': 'MODERN LIVING',
      'title': 'Premium Home\n& Furniture',
      'button': 'Shop Furniture',
      'category': 'furniture',
      'icon': Icons.chair_rounded,
      'colors': [const Color(0xFFD97706), const Color(0xFFEA580C)],
    },
    {
      'tag': 'FRESH DAILY',
      'title': 'Organic Groceries\nFast Delivery',
      'button': 'Order Now',
      'category': 'groceries',
      'icon': Icons.local_grocery_store_rounded,
      'colors': [const Color(0xFF059669), const Color(0xFF10B981)],
    },
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_pageController.hasClients) {
        final next = (_currentPage + 1) % _banners.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 168,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _banners.length,
            onPageChanged: (idx) => setState(() => _currentPage = idx),
            itemBuilder: (context, index) {
              final banner = _banners[index];
              final colors = banner['colors'] as List<Color>;

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: colors.first.withValues(alpha: 0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              banner['tag'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            banner['title'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          BounceTap(
                            onTap: () {
                              context
                                  .read<ProductProvider>()
                                  .setSelectedCategory(
                                  banner['category'] as String);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                banner['button'] as String,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: colors.first,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        banner['icon'] as IconData,
                        size: 52,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (index) {
            final isActive = _currentPage == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: isActive ? 22 : 6,
              decoration: BoxDecoration(
                color: isActive
                    ? AppTheme.primaryColor
                    : AppTheme.primaryColor.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(6),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ============================================================================
// SECTION 7: UPGRADED RICH PRODUCT CARD (WITH DETAILS PREVIEW & DISCOUNT)
// ============================================================================

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoriteProvider>();
    final cartProv = context.watch<CartProvider>();
    final isFav = favProv.isFavorite(product.id);
    final qtyInCart = cartProv.getQuantity(product.id);

    final catColor = AppTheme.getCategoryColor(product.category);
    final catGradient = AppTheme.getCategoryGradient(product.category);

    // Calculate simulated original price (20% higher) to show attractive discount
    final originalPrice = product.price * 1.20;
    final isTopRated = product.rating.rate >= 4.3;

    return BounceTap(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: catColor.withValues(alpha: 0.18),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: catColor.withValues(alpha: 0.07),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Top Image Box with Discount/Top-Rated Tag & Favorite Button
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(19)),
                  child: Container(
                    height: 132,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          catColor.withValues(alpha: 0.06),
                          Colors.white,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Hero(
                      tag: 'product_${product.id}',
                      child: Image.network(
                        product.image,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Icon(
                          AppTheme.getCategoryIcon(product.category),
                          size: 42,
                          color: catColor.withValues(alpha: 0.4),
                        ),
                      ),
                    ),
                  ),
                ),

                // Top-Left Discount / Top Rated Badge
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isTopRated
                            ? [const Color(0xFFD97706), const Color(0xFFF59E0B)]
                            : catGradient,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isTopRated ? '★ TOP RATED' : '20% OFF',
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),

                // Top-Right Animated Favorite Heart
                Positioned(
                  top: 6,
                  right: 6,
                  child: BounceTap(
                    onTap: () => favProv.toggleFavorite(product),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isFav
                            ? AppTheme.pinkAccent.withValues(alpha: 0.14)
                            : Colors.white.withValues(alpha: 0.92),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Icon(
                        isFav
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 17,
                        color:
                        isFav ? AppTheme.pinkAccent : AppTheme.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // 2. Rich Details Section inside Card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Pill + Star Rating Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: catColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              AppTheme.formatCategoryName(product.category),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: catColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                size: 14, color: Colors.amber),
                            const SizedBox(width: 2),
                            Text(
                              product.rating.rate.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),

                    // Product Title
                    Text(
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),

                    // Short Description Preview right on the Card!
                    Text(
                      product.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: AppTheme.textSecondary,
                        height: 1.25,
                      ),
                    ),
                    const Spacer(),

                    // Stock / Review Info Pill
                    Row(
                      children: [
                        Icon(
                          Icons.verified_outlined,
                          size: 12,
                          color: AppTheme.successColor.withValues(alpha: 0.8),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '${product.rating.count} in stock • Free shipping',
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.successColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Price Block + Smart Add-to-Cart Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '\$${originalPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppTheme.textSecondary,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                                color: catColor,
                              ),
                            ),
                          ],
                        ),
                        BounceTap(
                          onTap: () {
                            cartProv.addToCart(product);
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    '🛒 ${product.title} added to cart!'),
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: catColor,
                              ),
                            );
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: EdgeInsets.symmetric(
                              horizontal: qtyInCart > 0 ? 10 : 8,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: qtyInCart > 0
                                    ? [
                                  AppTheme.successColor,
                                  const Color(0xFF059669)
                                ]
                                    : catGradient,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: (qtyInCart > 0
                                      ? AppTheme.successColor
                                      : catColor)
                                      .withValues(alpha: 0.3),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  qtyInCart > 0
                                      ? Icons.check_rounded
                                      : Icons.add_shopping_cart_rounded,
                                  size: 15,
                                  color: Colors.white,
                                ),
                                if (qtyInCart > 0) ...[
                                  const SizedBox(width: 4),
                                  Text(
                                    '$qtyInCart',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 8: CATEGORIES SCREEN (24+ DUMMYJSON CATEGORIES & RESPONSIVE)
// ============================================================================

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catProv = context.watch<CategoryProvider>();
    final activeCategory = catProv.selectedCategory ?? 'beauty';
    final activeGradient = AppTheme.getCategoryGradient(activeCategory);
    final activeColor = activeGradient.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore 24+ Categories'),
      ),
      body: catProv.isLoading
          ? const LoadingWidget(message: 'Loading categories...')
          : catProv.errorMessage != null
          ? ErrorRetryWidget(
        message: catProv.errorMessage!,
        onRetry: () => catProv.fetchCategories(),
      )
          : LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth > 600;
          final railWidth = isTablet ? 140.0 : 108.0;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Colorful Navigation Rail
              Container(
                width: railWidth,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    right: BorderSide(
                      color: AppTheme.borderSubtle,
                      width: 1,
                    ),
                  ),
                ),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: catProv.categories.length,
                  itemBuilder: (context, index) {
                    final category = catProv.categories[index];
                    final isSelected =
                        catProv.selectedCategory?.toLowerCase() ==
                            category.toLowerCase();

                    return _buildColorfulCategoryRailItem(
                      category: category,
                      isSelected: isSelected,
                      onTap: () => catProv.selectCategory(category),
                    );
                  },
                ),
              ),

              // Right Animated & Responsive Product Grid
              Expanded(
                child: Container(
                  color: AppTheme.backgroundColor,
                  child: catProv.isProductsLoading
                      ? const LoadingWidget(
                      message: 'Loading collection...')
                      : catProv.categoryProducts.isEmpty
                      ? const EmptyStateWidget(
                    icon: Icons.category_outlined,
                    title: 'No Items Found',
                    description:
                    'There are currently no items in this category.',
                  )
                      : LayoutBuilder(
                    builder: (context, gridConstraints) {
                      final availableWidth =
                          gridConstraints.maxWidth;
                      final crossAxisCount =
                      (availableWidth / 165)
                          .floor()
                          .clamp(2, 4);

                      return CustomScrollView(
                        physics:
                        const BouncingScrollPhysics(),
                        slivers: [
                          // Animated Colorful Header Banner
                          SliverToBoxAdapter(
                            child: Padding(
                              padding:
                              const EdgeInsets.fromLTRB(
                                  12, 12, 12, 6),
                              child: AnimatedContainer(
                                duration: const Duration(
                                    milliseconds: 350),
                                padding:
                                const EdgeInsets.all(
                                    14),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: activeGradient,
                                    begin:
                                    Alignment.topLeft,
                                    end: Alignment
                                        .bottomRight,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(
                                      16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: activeColor
                                          .withValues(
                                          alpha: 0.3),
                                      blurRadius: 10,
                                      offset: const Offset(
                                          0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,
                                        children: [
                                          Text(
                                            AppTheme.formatCategoryName(
                                                activeCategory),
                                            style:
                                            const TextStyle(
                                              fontSize: 15,
                                              fontWeight:
                                              FontWeight
                                                  .w900,
                                              color: Colors
                                                  .white,
                                            ),
                                          ),
                                          const SizedBox(
                                              height: 2),
                                          Text(
                                            'Verified Original Products',
                                            style:
                                            TextStyle(
                                              fontSize: 11,
                                              color: Colors
                                                  .white
                                                  .withValues(
                                                  alpha:
                                                  0.85),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding:
                                      const EdgeInsets
                                          .symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration:
                                      BoxDecoration(
                                        color: Colors.white
                                            .withValues(
                                            alpha:
                                            0.22),
                                        borderRadius:
                                        BorderRadius
                                            .circular(
                                            20),
                                      ),
                                      child: Text(
                                        '${catProv.categoryProducts.length} Items',
                                        style:
                                        const TextStyle(
                                          color:
                                          Colors.white,
                                          fontSize: 11,
                                          fontWeight:
                                          FontWeight
                                              .w800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Staggered Responsive Grid
                          SliverPadding(
                            padding:
                            const EdgeInsets.all(12),
                            sliver: SliverGrid(
                              gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                crossAxisCount,
                                childAspectRatio: 0.54,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                              ),
                              delegate:
                              SliverChildBuilderDelegate(
                                    (context, index) {
                                  final product = catProv
                                      .categoryProducts[
                                  index];
                                  return FadeSlideTransition(
                                    index: index,
                                    child: ProductCard(
                                        product: product),
                                  );
                                },
                                childCount: catProv
                                    .categoryProducts
                                    .length,
                              ),
                            ),
                          ),
                          const SliverToBoxAdapter(
                            child: SizedBox(height: 20),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildColorfulCategoryRailItem({
    required String category,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final gradient = AppTheme.getCategoryGradient(category);
    final mainColor = gradient.first;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: BounceTap(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? mainColor.withValues(alpha: 0.1)
                : AppTheme.backgroundColor.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? mainColor : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                    colors: gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                      : null,
                  color: isSelected ? null : Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: isSelected
                          ? mainColor.withValues(alpha: 0.4)
                          : Colors.black.withValues(alpha: 0.05),
                      blurRadius: isSelected ? 10 : 4,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  AppTheme.getCategoryIcon(category),
                  size: 20,
                  color: isSelected ? Colors.white : mainColor,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                AppTheme.formatCategoryName(category),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: isSelected ? mainColor : AppTheme.textSecondary,
                  height: 1.15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 9: RICH PRODUCT DETAILS SCREEN (SPECS, ZOOM, RELATED ITEMS)
// ============================================================================

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _selectedQty = 1;

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoriteProvider>();
    final cartProv = context.read<CartProvider>();
    final prodProv = context.watch<ProductProvider>();
    final isFav = favProv.isFavorite(widget.product.id);

    final catGradient = AppTheme.getCategoryGradient(widget.product.category);
    final catColor = catGradient.first;
    final originalPrice = widget.product.price * 1.20;

    // Filter similar products from the same category
    final relatedProducts = prodProv.products
        .where((p) =>
    p.category.toLowerCase() ==
        widget.product.category.toLowerCase() &&
        p.id != widget.product.id)
        .take(6)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTheme.formatCategoryName(widget.product.category)),
        actions: [
          BounceTap(
            onTap: () => favProv.toggleFavorite(widget.product),
            child: Container(
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isFav
                    ? AppTheme.pinkAccent.withValues(alpha: 0.12)
                    : AppTheme.backgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: isFav ? AppTheme.pinkAccent : AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Pinch-to-Zoom High-Res Image Container
                  Stack(
                    children: [
                      Container(
                        height: 270,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              catColor.withValues(alpha: 0.08),
                              Colors.white,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: catColor.withValues(alpha: 0.2),
                            width: 1.5,
                          ),
                        ),
                        padding: const EdgeInsets.all(20),
                        child: InteractiveViewer(
                          minScale: 1.0,
                          maxScale: 3.0,
                          child: Hero(
                            tag: 'product_${widget.product.id}',
                            child: Image.network(
                              widget.product.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.zoom_in_rounded,
                                  size: 14, color: Colors.white),
                              SizedBox(width: 4),
                              Text(
                                'Pinch to zoom',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 2. Category Badge & Product ID
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: catGradient),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          AppTheme.formatCategoryName(widget.product.category)
                              .toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Text(
                        'SKU: #SM-${1000 + widget.product.id}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 3. Product Title
                  Text(
                    widget.product.title,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.textPrimary,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 4. Price Block with Discount Pill
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${widget.product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: catColor,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '\$${originalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 15,
                            color: AppTheme.textSecondary,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.successColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Save 20%',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.successColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 5. Detailed Product Specifications 2x2 Grid
                  const Text(
                    'Product Specifications',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildSpecBox(
                        icon: Icons.star_rounded,
                        title: 'Customer Rating',
                        value: '${widget.product.rating.rate.toStringAsFixed(1)} / 5.0',
                        color: Colors.amber.shade700,
                      ),
                      const SizedBox(width: 10),
                      _buildSpecBox(
                        icon: Icons.inventory_2_rounded,
                        title: 'Available Stock',
                        value: '${widget.product.rating.count} Units Left',
                        color: AppTheme.successColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildSpecBox(
                        icon: Icons.category_rounded,
                        title: 'Collection',
                        value: AppTheme.formatCategoryName(
                            widget.product.category),
                        color: catColor,
                      ),
                      const SizedBox(width: 10),
                      _buildSpecBox(
                        icon: Icons.local_shipping_rounded,
                        title: 'Delivery Time',
                        value: 'Express 2-3 Days',
                        color: AppTheme.cyanAccent,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 6. Full Description Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.borderSubtle),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.description_outlined,
                                size: 18, color: AppTheme.primaryColor),
                            SizedBox(width: 6),
                            Text(
                              'Detailed Overview',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.product.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 7. Customer Satisfaction Meter
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.borderSubtle),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Buyer Satisfaction',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '${((widget.product.rating.rate / 5) * 100).toInt()}% Positive',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.successColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: (widget.product.rating.rate / 5.0)
                                .clamp(0.0, 1.0),
                            minHeight: 8,
                            backgroundColor: AppTheme.borderSubtle,
                            valueColor:
                            AlwaysStoppedAnimation<Color>(catColor),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 8. Related Products Horizontal Section
                  if (relatedProducts.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Similar Products You May Like',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 265,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: relatedProducts.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            width: 165,
                            child: ProductCard(
                              product: relatedProducts[index],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Sticky Bottom Add-to-Cart Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.borderSubtle),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 18),
                          onPressed: _selectedQty > 1
                              ? () => setState(() => _selectedQty--)
                              : null,
                        ),
                        Text(
                          '$_selectedQty',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add, size: 18),
                          onPressed: () => setState(() => _selectedQty++),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: BounceTap(
                      onTap: () {
                        cartProv.addToCart(
                          widget.product,
                          quantity: _selectedQty,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '🎉 Added $_selectedQty item(s) to cart!',
                            ),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: catColor,
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: catGradient),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: catColor.withValues(alpha: 0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.shopping_bag_outlined,
                                size: 19, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              'Add • \$${(widget.product.price * _selectedQty).toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecBox({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SECTION 10: SEARCH SCREEN
// ============================================================================

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prodProv = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _searchCtrl,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search 100+ products by title...',
            hintStyle: const TextStyle(
              fontSize: 15,
              color: AppTheme.textSecondary,
            ),
            border: InputBorder.none,
            suffixIcon: _searchCtrl.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear_rounded),
              onPressed: () {
                _searchCtrl.clear();
                prodProv.setSearchQuery('');
              },
            )
                : null,
          ),
          onChanged: (val) {
            setState(() {});
            prodProv.setSearchQuery(val);
          },
        ),
      ),
      body: prodProv.searchQuery.trim().isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.manage_search_rounded,
              size: 72,
              color: AppTheme.primaryLight,
            ),
            SizedBox(height: 12),
            Text(
              'Search Our 100+ Product Catalog',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Try searching "mascara", "perfume", "sofa", "apple"',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      )
          : prodProv.filteredProducts.isEmpty
          ? EmptyStateWidget(
        icon: Icons.search_off_rounded,
        title: 'No Matching Results',
        description:
        'We could not find anything matching "${prodProv.searchQuery}".',
      )
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.56,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        itemCount: prodProv.filteredProducts.length,
        itemBuilder: (context, index) {
          final product = prodProv.filteredProducts[index];
          return FadeSlideTransition(
            index: index,
            child: ProductCard(product: product),
          );
        },
      ),
    );
  }
}

// ============================================================================
// SECTION 11: SHOPPING CART SCREEN
// ============================================================================

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        actions: [
          if (cart.items.isNotEmpty)
            IconButton(
              tooltip: 'Clear Cart',
              icon: const Icon(Icons.delete_sweep_outlined,
                  color: AppTheme.errorColor),
              onPressed: () => _showClearCartDialog(context, cart),
            ),
        ],
      ),
      body: cart.items.isEmpty
          ? EmptyStateWidget(
        icon: Icons.remove_shopping_cart_outlined,
        title: 'Your Cart is Empty',
        description: 'Looks like you haven\'t added any items yet.',
        buttonText: 'Start Shopping',
        onAction: () {
          context.read<NavigationProvider>().setIndex(0);
        },
      )
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: cart.items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = cart.items[index];
                final color =
                AppTheme.getCategoryColor(item.product.category);

                return FadeSlideTransition(
                  index: index,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: color.withValues(alpha: 0.2)),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            width: 70,
                            height: 70,
                            color: Colors.white,
                            padding: const EdgeInsets.all(6),
                            child: Image.network(
                              item.product.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                AppTheme.formatCategoryName(
                                    item.product.category),
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '\$${item.product.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: color,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            _qtyButton(
                              icon: Icons.remove,
                              color: color,
                              onPressed: () => cart.updateQuantity(
                                  item.product.id, -1),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10),
                              child: Text(
                                '${item.quantity}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            _qtyButton(
                              icon: Icons.add,
                              color: color,
                              onPressed: () => cart.updateQuantity(
                                  item.product.id, 1),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Summary Panel
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 14,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _summaryRow('Subtotal',
                      '\$${cart.subtotal.toStringAsFixed(2)}'),
                  const SizedBox(height: 6),
                  _summaryRow(
                    'Shipping',
                    cart.shippingFee == 0.0
                        ? 'FREE'
                        : '\$${cart.shippingFee.toStringAsFixed(2)}',
                    highlight: cart.shippingFee == 0.0,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Divider(color: AppTheme.borderSubtle),
                  ),
                  _summaryRow(
                    'Total',
                    '\$${cart.totalAmount.toStringAsFixed(2)}',
                    isBold: true,
                  ),
                  const SizedBox(height: 16),
                  BounceTap(
                    onTap: () => _showCheckoutSuccess(context, cart),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppTheme.primaryColor,
                            AppTheme.pinkAccent
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'Proceed to Checkout ✨',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return BounceTap(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }

  Widget _summaryRow(String title, String val,
      {bool isBold = false, bool highlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold ? AppTheme.textPrimary : AppTheme.textSecondary,
          ),
        ),
        Text(
          val,
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.w900 : FontWeight.w600,
            color: highlight
                ? AppTheme.successColor
                : isBold
                ? AppTheme.primaryColor
                : AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  void _showClearCartDialog(BuildContext context, CartProvider cart) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear Shopping Cart?'),
        content: const Text(
            'This will permanently remove all items from your cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.errorColor),
            onPressed: () {
              cart.clearCart();
              Navigator.pop(ctx);
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  void _showCheckoutSuccess(BuildContext context, CartProvider cart) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.celebration_rounded, color: AppTheme.pinkAccent),
            SizedBox(width: 8),
            Text('Order Confirmed!'),
          ],
        ),
        content: Text(
          'Thank you for your purchase of \$${cart.totalAmount.toStringAsFixed(2)}. Your items will be dispatched shortly.',
        ),
        actions: [
          FilledButton(
            onPressed: () {
              cart.clearCart();
              Navigator.pop(ctx);
            },
            child: const Text('Awesome!'),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SECTION 12: FAVORITES / WISHLIST SCREEN
// ============================================================================

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist 💖'),
      ),
      body: favProv.favorites.isEmpty
          ? EmptyStateWidget(
        icon: Icons.favorite_border_rounded,
        title: 'Wishlist is Empty',
        description: 'Tap the heart on any product to save it here.',
        buttonText: 'Discover Products',
        onAction: () {
          context.read<NavigationProvider>().setIndex(0);
        },
      )
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.56,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        itemCount: favProv.favorites.length,
        itemBuilder: (context, index) {
          final product = favProv.favorites[index];
          return FadeSlideTransition(
            index: index,
            child: ProductCard(product: product),
          );
        },
      ),
    );
  }
}

// ============================================================================
// SECTION 13: PROFILE SCREEN
// ============================================================================

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<CartProvider>().totalCount;
    final favCount = context.watch<FavoriteProvider>().count;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppTheme.primaryColor,
                    AppTheme.accentColor,
                    AppTheme.pinkAccent
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 38,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Alex Morgan',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'alex.morgan@smartstore.com',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildStatCard(
                  'In Wishlist',
                  '$favCount',
                  Icons.favorite_rounded,
                  AppTheme.pinkAccent,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  'In Cart',
                  '$cartCount',
                  Icons.shopping_bag_rounded,
                  AppTheme.primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.borderSubtle),
              ),
              child: Column(
                children: [
                  _buildProfileTile(
                    Icons.inventory_2_outlined,
                    'Order History',
                    'View recent purchases and receipts',
                    AppTheme.primaryColor,
                        () {},
                  ),
                  _buildProfileTile(
                    Icons.location_on_outlined,
                    'Shipping Addresses',
                    'Manage delivery destinations',
                    AppTheme.cyanAccent,
                        () {},
                  ),
                  _buildProfileTile(
                    Icons.payment_outlined,
                    'Payment Methods',
                    'Visa, MasterCard, PayPal connected',
                    AppTheme.amberAccent,
                        () {},
                  ),
                  _buildProfileTile(
                    Icons.cleaning_services_outlined,
                    'Clear Offline Cache',
                    'Free up local database storage',
                    AppTheme.pinkAccent,
                        () {
                      context.read<CartProvider>().clearCart();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Cart cache cleared.')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTile(IconData icon, String title, String subtitle,
      Color color, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}

// ============================================================================
// SECTION 14: REUSABLE FEEDBACK WIDGETS
// ============================================================================

class LoadingWidget extends StatelessWidget {
  final String message;

  const LoadingWidget({super.key, this.message = 'Loading...'});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            color: AppTheme.primaryColor,
            strokeWidth: 3,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class ErrorRetryWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorRetryWidget({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 56,
              color: AppTheme.errorColor,
            ),
            const SizedBox(height: 14),
            const Text(
              'Connection Error',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String? buttonText;
  final VoidCallback? onAction;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.buttonText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 68, color: AppTheme.primaryLight),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),
            if (buttonText != null && onAction != null) ...[
              const SizedBox(height: 20),
              FilledButton(
                onPressed: onAction,
                child: Text(buttonText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}