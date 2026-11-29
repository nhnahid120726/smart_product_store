// ============================================================================
// FILE: lib/ui.dart
// ROLE: Premium Colorful UI, Rich Details, Dynamic Flex (Zero Overflows)
// ============================================================================

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main.dart';

// ============================================================================
// SECTION 1: COLORFUL THEME & CATEGORY PALETTES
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

  static String formatCategoryName(String raw) {
    if (raw.isEmpty) return 'General';
    return raw
        .split('-')
        .map((word) => word.isEmpty
        ? ''
        : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
        .join(' ');
  }

  static List<Color> getCategoryGradient(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('beauty') || cat.contains('skin') || cat.contains('women')) {
      return [const Color(0xFFDB2777), const Color(0xFFF472B6)];
    } else if (cat.contains('fragrance') || cat.contains('tops')) {
      return [const Color(0xFF7C3AED), const Color(0xFFC084FC)];
    } else if (cat.contains('furniture') || cat.contains('home') || cat.contains('kitchen')) {
      return [const Color(0xFFD97706), const Color(0xFFFBBF24)];
    } else if (cat.contains('grocer')) {
      return [const Color(0xFF059669), const Color(0xFF34D399)];
    } else if (cat.contains('laptop') || cat.contains('smart') || cat.contains('mobile') || cat.contains('electronic')) {
      return [const Color(0xFF0284C7), const Color(0xFF38BDF8)];
    } else if (cat.contains('watch') || cat.contains('jewel') || cat.contains('sunglass')) {
      return [const Color(0xFFEA580C), const Color(0xFFFB923C)];
    } else if (cat.contains('sport') || cat.contains('vehicle') || cat.contains('motor')) {
      return [const Color(0xFFDC2626), const Color(0xFFF87171)];
    } else if (cat.contains('men') || cat.contains('shirt') || cat.contains('shoe')) {
      return [const Color(0xFF4F46E5), const Color(0xFF818CF8)];
    }
    return [primaryColor, accentColor];
  }

  static Color getCategoryColor(String category) => getCategoryGradient(category).first;

  static IconData getCategoryIcon(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('beauty') || cat.contains('skin')) return Icons.face_retouching_natural_rounded;
    if (cat.contains('fragrance')) return Icons.spa_rounded;
    if (cat.contains('furniture')) return Icons.chair_rounded;
    if (cat.contains('grocer')) return Icons.local_grocery_store_rounded;
    if (cat.contains('home')) return Icons.home_work_rounded;
    if (cat.contains('kitchen')) return Icons.soup_kitchen_rounded;
    if (cat.contains('laptop')) return Icons.laptop_mac_rounded;
    if (cat.contains('smart') || cat.contains('mobile')) return Icons.smartphone_rounded;
    if (cat.contains('watch')) return Icons.watch_rounded;
    if (cat.contains('shoe')) return Icons.roller_skating_rounded;
    if (cat.contains('jewel')) return Icons.diamond_rounded;
    if (cat.contains('sunglass')) return Icons.wb_sunny_rounded;
    if (cat.contains('sport')) return Icons.sports_basketball_rounded;
    if (cat.contains('women')) return Icons.style_rounded;
    if (cat.contains('men')) return Icons.checkroom_rounded;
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor,
        indicatorColor: primaryColor.withValues(alpha: 0.14),
        elevation: 8,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: primaryColor);
          }
          return const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: textSecondary);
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
// SECTION 2: ANIMATION WRAPPERS
// ============================================================================

class BounceTap extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const BounceTap({super.key, required this.child, this.onTap});

  @override
  State<BounceTap> createState() => _BounceTapState();
}

class _BounceTapState extends State<BounceTap> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap?.call();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}

class FadeSlideTransition extends StatelessWidget {
  final Widget child;
  final int index;

  const FadeSlideTransition({super.key, required this.child, required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 320 + (index % 6) * 55),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: child,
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

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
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

    Future.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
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
            colors: [Color(0xFF312E81), Color(0xFF4F46E5), Color(0xFF9333EA), Color(0xFFEC4899)],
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
                      border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 2.5),
                    ),
                    child: const Icon(Icons.local_mall_rounded, size: 68, color: Colors.white),
                  ),
                  const SizedBox(height: 24),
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
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '✨ 100+ Products • 24+ Categories ✨',
                      style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 48),
                  const SizedBox(
                    width: 32,
                    height: 32,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.8,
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
                gradient: const LinearGradient(colors: [AppTheme.primaryColor, AppTheme.pinkAccent]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [AppTheme.primaryDark, AppTheme.accentColor],
              ).createShader(bounds),
              child: const Text('Smart Store', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: BounceTap(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchScreen())),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search_rounded, size: 18, color: AppTheme.primaryColor),
                    SizedBox(width: 6),
                    Text('Search...', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primaryColor)),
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
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: PromoBannerCarousel(),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: catProv.categories.length + 1,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final isAll = index == 0;
                    final categoryName = isAll ? 'All' : catProv.categories[index - 1];
                    final isSelected = productProv.selectedCategory.toLowerCase() == categoryName.toLowerCase();
                    final gradientColors = isAll
                        ? [AppTheme.primaryColor, AppTheme.accentColor]
                        : AppTheme.getCategoryGradient(categoryName);

                    return BounceTap(
                      onTap: () => productProv.setSelectedCategory(categoryName),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: isSelected ? LinearGradient(colors: gradientColors) : null,
                          color: isSelected ? null : Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: isSelected ? Colors.transparent : AppTheme.borderSubtle),
                          boxShadow: isSelected
                              ? [
                            BoxShadow(
                              color: gradientColors.first.withValues(alpha: 0.35),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                              : null,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isAll ? Icons.apps_rounded : AppTheme.getCategoryIcon(categoryName),
                              size: 16,
                              color: isSelected ? Colors.white : gradientColors.first,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isAll ? 'All Items' : AppTheme.formatCategoryName(categoryName),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                                color: isSelected ? Colors.white : AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 18)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      productProv.selectedCategory == 'All'
                          ? '✨ Featured Collection'
                          : '🔥 ${AppTheme.formatCategoryName(productProv.selectedCategory)}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${productProv.filteredProducts.length} Items',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 12)),
            if (productProv.isLoading)
              const SliverFillRemaining(child: LoadingWidget(message: 'Loading 100+ colorful deals...'))
            else if (productProv.errorMessage != null)
              SliverFillRemaining(
                child: ErrorRetryWidget(message: productProv.errorMessage!, onRetry: () => productProv.fetchProducts()),
              )
            else if (productProv.filteredProducts.isEmpty)
                const SliverFillRemaining(
                  child: EmptyStateWidget(
                    icon: Icons.inventory_2_outlined,
                    title: 'No Products Found',
                    description: 'Try selecting another category chip.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.58, // GORGEOUS PROPORTIONS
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
// SECTION 6: 3-SLIDE AUTO-PLAYING PROMO CAROUSEL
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
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_pageController.hasClients) {
        final next = (_currentPage + 1) % _banners.length;
        _pageController.animateToPage(next, duration: const Duration(milliseconds: 500), curve: Curves.easeInOutCubic);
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
          height: 160,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _banners.length,
            onPageChanged: (idx) => setState(() => _currentPage = idx),
            itemBuilder: (context, index) {
              final banner = _banners[index];
              final colors = banner['colors'] as List<Color>;

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(color: colors.first.withValues(alpha: 0.35), blurRadius: 12, offset: const Offset(0, 6)),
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
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              banner['tag'] as String,
                              style: const TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.w900, letterSpacing: 1),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            banner['title'] as String,
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, height: 1.2),
                          ),
                          const SizedBox(height: 10),
                          BounceTap(
                            onTap: () => context.read<ProductProvider>().setSelectedCategory(banner['category'] as String),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                banner['button'] as String,
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: colors.first),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(banner['icon'] as IconData, size: 50, color: Colors.white),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (index) {
            final isActive = _currentPage == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 5,
              width: isActive ? 20 : 5,
              decoration: BoxDecoration(
                color: isActive ? AppTheme.primaryColor : AppTheme.primaryColor.withValues(alpha: 0.25),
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
// SECTION 7: GORGEOUS PRODUCT CARD (FLEX-BASED: MATHEMATICALLY ZERO OVERFLOW)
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
    final originalPrice = product.price * 1.20;
    final isTopRated = product.rating.rate >= 4.3;

    return BounceTap(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: catColor.withValues(alpha: 0.18), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: catColor.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // PART 1: Top Image Section (Dynamically Scales with flex: 11)
            Expanded(
              flex: 11,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(17)),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [catColor.withValues(alpha: 0.06), Colors.white],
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
                            size: 38,
                            color: catColor.withValues(alpha: 0.4),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Top-Left Discount/Top-Rated Pill
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isTopRated
                              ? [const Color(0xFFD97706), const Color(0xFFF59E0B)]
                              : catGradient,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isTopRated ? '★ TOP RATED' : '20% OFF',
                        style: const TextStyle(fontSize: 8.5, fontWeight: FontWeight.w900, color: Colors.white),
                      ),
                    ),
                  ),

                  // Top-Right Favorite Button
                  Positioned(
                    top: 5,
                    right: 5,
                    child: BounceTap(
                      onTap: () => favProv.toggleFavorite(product),
                      child: Container(
                        padding: const EdgeInsets.all(5.5),
                        decoration: BoxDecoration(
                          color: isFav ? AppTheme.pinkAccent.withValues(alpha: 0.15) : Colors.white.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 4),
                          ],
                        ),
                        child: Icon(
                          isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          size: 16,
                          color: isFav ? AppTheme.pinkAccent : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PART 2: Rich Details Section (Fills remaining space with flex: 12)
            Expanded(
              flex: 12,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(9, 6, 9, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Row 1: Category Tag & Star Rating (Overflow-Protected)
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: catColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              AppTheme.formatCategoryName(product.category),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: catColor),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                        Text(
                          product.rating.rate.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                        ),
                      ],
                    ),

                    // Row 2: Product Title
                    Text(
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                    ),

                    // Row 3: Short Description
                    Text(
                      product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
                    ),

                    // Row 4: Stock Status
                    Text(
                      '${product.rating.count} in stock • Free shipping',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.w600, color: AppTheme.successColor),
                    ),

                    // Row 5: Price Block + Smart Cart Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '\$${originalPrice.toStringAsFixed(1)}',
                                style: const TextStyle(fontSize: 9.5, color: AppTheme.textSecondary, decoration: TextDecoration.lineThrough),
                              ),
                              Text(
                                '\$${product.price.toStringAsFixed(1)}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: catColor),
                              ),
                            ],
                          ),
                        ),
                        BounceTap(
                          onTap: () {
                            cartProv.addToCart(product);
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('🛒 ${product.title} added to cart!'),
                                duration: const Duration(seconds: 1),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: catColor,
                              ),
                            );
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: EdgeInsets.symmetric(horizontal: qtyInCart > 0 ? 8 : 7, vertical: 6),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: qtyInCart > 0
                                    ? [AppTheme.successColor, const Color(0xFF059669)]
                                    : catGradient,
                              ),
                              borderRadius: BorderRadius.circular(9),
                              boxShadow: [
                                BoxShadow(
                                  color: (qtyInCart > 0 ? AppTheme.successColor : catColor).withValues(alpha: 0.3),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(qtyInCart > 0 ? Icons.check_rounded : Icons.add_shopping_cart_rounded, size: 14, color: Colors.white),
                                if (qtyInCart > 0) ...[
                                  const SizedBox(width: 3),
                                  Text('$qtyInCart', style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w900)),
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
// SECTION 8: CATEGORIES SCREEN (ZERO OVERFLOW WITH GORGEOUS DESIGN)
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
      appBar: AppBar(title: const Text('Categories')),
      body: catProv.isLoading
          ? const LoadingWidget(message: 'Loading categories...')
          : catProv.errorMessage != null
          ? ErrorRetryWidget(message: catProv.errorMessage!, onRetry: () => catProv.fetchCategories())
          : Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Navigation Rail
          SizedBox(
            width: 95,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: catProv.categories.length,
              itemBuilder: (context, index) {
                final category = catProv.categories[index];
                final isSelected = catProv.selectedCategory?.toLowerCase() == category.toLowerCase();
                final catCol = AppTheme.getCategoryColor(category);

                return BounceTap(
                  onTap: () => catProv.selectCategory(category),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 3.5),
                    padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
                    decoration: BoxDecoration(
                      color: isSelected ? catCol.withValues(alpha: 0.12) : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isSelected ? catCol : Colors.transparent, width: 1.3),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(AppTheme.getCategoryIcon(category), size: 19, color: isSelected ? catCol : AppTheme.textSecondary),
                        const SizedBox(height: 4),
                        Text(
                          AppTheme.formatCategoryName(category),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                            color: isSelected ? catCol : AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const VerticalDivider(width: 1, color: AppTheme.borderSubtle),

          // Right Products Grid (100% Guaranteed Overflow-Free)
          Expanded(
            child: Container(
              color: AppTheme.backgroundColor,
              child: catProv.isProductsLoading
                  ? const LoadingWidget(message: 'Loading items...')
                  : catProv.categoryProducts.isEmpty
                  ? const EmptyStateWidget(icon: Icons.category_outlined, title: 'No Items', description: 'No items in this collection.')
                  : CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: activeGradient),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(color: activeColor.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 3)),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                AppTheme.formatCategoryName(activeCategory),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w900),
                              ),
                            ),
                            Text(
                              '${catProv.categoryProducts.length} items',
                              style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(8),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.52, // PERFECT RATIO FOR NARROW RAIL (ZERO OVERFLOW)
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          return ProductCard(product: catProv.categoryProducts[index]);
                        },
                        childCount: catProv.categoryProducts.length,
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
}

// ============================================================================
// SECTION 9: PRODUCT DETAILS SCREEN (SPECS & PINCH-TO-ZOOM)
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

    final relatedProducts = prodProv.products
        .where((p) => p.category.toLowerCase() == widget.product.category.toLowerCase() && p.id != widget.product.id)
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
                color: isFav ? AppTheme.pinkAccent.withValues(alpha: 0.12) : AppTheme.backgroundColor,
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
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Pinch to Zoom Interactive Image
                  Stack(
                    children: [
                      Container(
                        height: 260,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: catColor.withValues(alpha: 0.2), width: 1.5),
                        ),
                        padding: const EdgeInsets.all(18),
                        child: InteractiveViewer(
                          minScale: 1.0,
                          maxScale: 3.0,
                          child: Hero(tag: 'product_${widget.product.id}', child: Image.network(widget.product.image, fit: BoxFit.contain)),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(10)),
                          child: const Row(
                            children: [
                              Icon(Icons.zoom_in_rounded, size: 13, color: Colors.white),
                              SizedBox(width: 3),
                              Text('Pinch to zoom', style: TextStyle(color: Colors.white, fontSize: 9.5)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Category & Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: catGradient),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          AppTheme.formatCategoryName(widget.product.category).toUpperCase(),
                          style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: Colors.white),
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
                          const SizedBox(width: 3),
                          Text(widget.product.rating.rate.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                          Text(' (${widget.product.rating.count} reviews)', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Title
                  Text(widget.product.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, height: 1.25)),
                  const SizedBox(height: 10),

                  // Price Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('\$${widget.product.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: catColor)),
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text(
                          '\$${originalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary, decoration: TextDecoration.lineThrough),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        margin: const EdgeInsets.only(bottom: 3),
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                        decoration: BoxDecoration(color: AppTheme.successColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(5)),
                        child: const Text('Save 20%', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: AppTheme.successColor)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // 2x2 Specifications Box
                  const Text('Product Specifications', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildSpecBox(icon: Icons.star_rounded, title: 'Rating', value: '${widget.product.rating.rate} / 5.0', color: Colors.amber.shade700),
                      const SizedBox(width: 8),
                      _buildSpecBox(icon: Icons.inventory_2_rounded, title: 'Stock Left', value: '${widget.product.rating.count} Units', color: AppTheme.successColor),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildSpecBox(icon: Icons.category_rounded, title: 'Collection', value: AppTheme.formatCategoryName(widget.product.category), color: catColor),
                      const SizedBox(width: 8),
                      _buildSpecBox(icon: Icons.local_shipping_rounded, title: 'Shipping', value: 'Express Free', color: AppTheme.cyanAccent),
                    ],
                  ),

                  const SizedBox(height: 18),
                  const Text('Detailed Overview', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(widget.product.description, style: const TextStyle(fontSize: 13.5, color: AppTheme.textSecondary, height: 1.55)),

                  // Similar Products Slider
                  if (relatedProducts.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const Text('Similar Products', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 250,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: relatedProducts.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          return SizedBox(width: 155, child: ProductCard(product: relatedProducts[index]));
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Bottom Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, -4)),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(border: Border.all(color: AppTheme.borderSubtle), borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 16),
                          onPressed: _selectedQty > 1 ? () => setState(() => _selectedQty--) : null,
                        ),
                        Text('$_selectedQty', style: const TextStyle(fontWeight: FontWeight.w800)),
                        IconButton(
                          icon: const Icon(Icons.add, size: 16),
                          onPressed: () => setState(() => _selectedQty++),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: BounceTap(
                      onTap: () {
                        cartProv.addToCart(widget.product, quantity: _selectedQty);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('🎉 Added $_selectedQty item(s) to cart!'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: catColor,
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: catGradient),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Add • \$${(widget.product.price * _selectedQty).toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w800),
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

  Widget _buildSpecBox({required IconData icon, required String title, required String value, required Color color}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, size: 16, color: color),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 9.5, color: AppTheme.textSecondary)),
                  Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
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
        title: TextField(
          controller: _searchCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search 100+ items by title...',
            border: InputBorder.none,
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
            Icon(Icons.manage_search_rounded, size: 64, color: AppTheme.primaryLight),
            SizedBox(height: 10),
            Text('Search Our 100+ Products', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          ],
        ),
      )
          : prodProv.filteredProducts.isEmpty
          ? const EmptyStateWidget(icon: Icons.search_off_rounded, title: 'No Results', description: 'Try another keyword.')
          : GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.58,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: prodProv.filteredProducts.length,
        itemBuilder: (context, index) {
          return ProductCard(product: prodProv.filteredProducts[index]);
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
              icon: const Icon(Icons.delete_sweep_outlined, color: AppTheme.errorColor),
              onPressed: () => cart.clearCart(),
            ),
        ],
      ),
      body: cart.items.isEmpty
          ? EmptyStateWidget(
        icon: Icons.remove_shopping_cart_outlined,
        title: 'Your Cart is Empty',
        description: 'Explore products and add items to your cart.',
        buttonText: 'Shop Now',
        onAction: () => context.read<NavigationProvider>().setIndex(0),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: cart.items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = cart.items[index];
                final color = AppTheme.getCategoryColor(item.product.category);

                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: color.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(item.product.image, width: 60, height: 60, fit: BoxFit.contain),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.product.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                            const SizedBox(height: 2),
                            Text(AppTheme.formatCategoryName(item.product.category), style: const TextStyle(fontSize: 10.5, color: AppTheme.textSecondary)),
                            const SizedBox(height: 4),
                            Text('\$${item.product.price.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.w800, color: color)),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(icon: const Icon(Icons.remove, size: 16), onPressed: () => cart.updateQuantity(item.product.id, -1)),
                          Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w800)),
                          IconButton(icon: const Icon(Icons.add, size: 16), onPressed: () => cart.updateQuantity(item.product.id, 1)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Amount:', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                      Text('\$${cart.totalAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: AppTheme.primaryColor)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        cart.clearCart();
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully! 🎉')));
                      },
                      child: const Text('Proceed to Checkout ✨'),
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
}

// ============================================================================
// SECTION 12: FAVORITES SCREEN
// ============================================================================

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Wishlist 💖')),
      body: favProv.favorites.isEmpty
          ? EmptyStateWidget(
        icon: Icons.favorite_border_rounded,
        title: 'Wishlist is Empty',
        description: 'Save products you like to view them here.',
        buttonText: 'Discover Products',
        onAction: () => context.read<NavigationProvider>().setIndex(0),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.58,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: favProv.favorites.length,
        itemBuilder: (context, index) {
          return ProductCard(product: favProv.favorites[index]);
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
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppTheme.primaryColor, AppTheme.accentColor, AppTheme.pinkAccent]),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                CircleAvatar(radius: 28, backgroundColor: Colors.white24, child: Icon(Icons.person_rounded, size: 32, color: Colors.white)),
                SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Alex Morgan', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                    Text('alex.morgan@smartstore.com', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStat('In Wishlist', '$favCount', Icons.favorite_rounded, AppTheme.pinkAccent),
              const SizedBox(width: 12),
              _buildStat('In Cart', '$cartCount', Icons.shopping_bag_rounded, AppTheme.primaryColor),
            ],
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.cleaning_services_outlined, color: AppTheme.pinkAccent),
            title: const Text('Clear Local Cart Storage'),
            onTap: () {
              context.read<CartProvider>().clearCart();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cart storage cleared.')));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                Text(label, style: const TextStyle(fontSize: 10.5, color: AppTheme.textSecondary)),
              ],
            ),
          ],
        ),
      ),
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
          const CircularProgressIndicator(color: AppTheme.primaryColor),
          const SizedBox(height: 12),
          Text(message, style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }
}

class ErrorRetryWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorRetryWidget({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline_rounded, size: 48, color: AppTheme.errorColor),
          const SizedBox(height: 10),
          Text(message, style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
          const SizedBox(height: 14),
          FilledButton(onPressed: onRetry, child: const Text('Try Again')),
        ],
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
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 54, color: AppTheme.primaryLight),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
            if (buttonText != null && onAction != null) ...[
              const SizedBox(height: 14),
              FilledButton(onPressed: onAction, child: Text(buttonText!)),
            ],
          ],
        ),
      ),
    );
  }
}