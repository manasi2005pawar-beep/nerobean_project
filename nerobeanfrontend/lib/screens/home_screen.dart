import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../services/api_service.dart';
import '../services/cart_service.dart';
import '../theme/app_theme.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<MenuItemModel>> menuFuture;

  final CartService cartService = CartService();

  @override
  void initState() {
    super.initState();
    menuFuture = ApiService.getMenu();
  }

  Future<void> refreshMenu() async {
    setState(() {
      menuFuture = ApiService.getMenu();
    });

    await menuFuture;
  }

  void addToCart(MenuItemModel item) {
    if (item.sizes.isEmpty) return;

    cartService.addItem(menuItem: item, size: item.sizes.first);

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CartScreen(cartService: cartService)),
    ).then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<MenuItemModel>>(
        future: menuFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.oliveGreen),
            );
          }

          if (snapshot.hasError) {
            return _buildError(snapshot.error.toString());
          }

          final items = snapshot.data ?? [];

          return RefreshIndicator(
            color: AppTheme.oliveGreen,
            onRefresh: refreshMenu,
            child: CustomScrollView(
              slivers: [
                _buildNavigation(),
                _buildHero(),
                _buildMenuHeader(items.length),
                ..._buildMenu(items),
                _buildFooter(),
              ],
            ),
          );
        },
      ),
    );
  }

  // ----------------------------------------------------------
  // NAVIGATION
  // ----------------------------------------------------------

  SliverAppBar _buildNavigation() {
    return SliverAppBar(
      pinned: true,
      floating: false,
      backgroundColor: AppTheme.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 76,
      titleSpacing: 24,

      title: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppTheme.oliveGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.coffee_rounded,
              color: Colors.white,
              size: 23,
            ),
          ),

          const SizedBox(width: 12),

          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NERO BEAN',
                style: TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
              Text(
                'COFFEE ROASTERY',
                style: TextStyle(
                  color: AppTheme.textGrey,
                  fontSize: 9,
                  letterSpacing: 1.8,
                ),
              ),
            ],
          ),
        ],
      ),

      actions: [
        if (MediaQuery.sizeOf(context).width > 700) ...[
          _navButton('Home'),
          _navButton('Menu'),
          _navButton('About'),
        ],

        const SizedBox(width: 8),

        Container(
          margin: const EdgeInsets.only(right: 20),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: openCart,
                style: IconButton.styleFrom(
                  backgroundColor: AppTheme.lightOlive,
                ),
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: AppTheme.darkOlive,
                ),
              ),

              if (cartService.totalItems > 0)
                Positioned(
                  right: -2,
                  top: -4,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: AppTheme.oliveGreen,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cartService.totalItems}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _navButton(String title) {
    return TextButton(
      onPressed: () {},
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textDark,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // HERO
  // ----------------------------------------------------------

  SliverToBoxAdapter _buildHero() {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 10, 20, 35),
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 55),
        decoration: BoxDecoration(
          color: AppTheme.oliveGreen,
          borderRadius: BorderRadius.circular(30),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 700;

            return Flex(
              direction: isMobile ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: isMobile ? 0 : 6,
                  child: Column(
                    crossAxisAlignment: isMobile
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'SPECIALTY COFFEE • FRESHLY ROASTED',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'Crafted for\ncoffee lovers.',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'Discover carefully selected coffee, refreshing drinks '
                        'and handcrafted treats made for every moment.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ),

                      const SizedBox(height: 28),

                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.darkOlive,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                        ),
                        child: const Text(
                          'EXPLORE MENU',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                if (!isMobile) const SizedBox(width: 40),

                if (!isMobile)
                  Expanded(
                    flex: 4,
                    child: Container(
                      height: 280,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.local_cafe_rounded,
                          color: Colors.white,
                          size: 130,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // MENU HEADER
  // ----------------------------------------------------------

  SliverToBoxAdapter _buildMenuHeader(int itemCount) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 25),
        child: Column(
          children: [
            const Text(
              'OUR MENU',
              style: TextStyle(
                color: AppTheme.oliveGreen,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Something for every coffee mood.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.textDark,
                fontSize: 30,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '$itemCount handcrafted selections',
              style: const TextStyle(color: AppTheme.textGrey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // MENU
  // ----------------------------------------------------------

  List<Widget> _buildMenu(List<MenuItemModel> items) {
    final Map<String, List<MenuItemModel>> grouped = {};

    for (final item in items) {
      grouped.putIfAbsent(item.category, () => []);
      grouped[item.category]!.add(item);
    }

    return grouped.entries.map((entry) {
      return SliverToBoxAdapter(child: _buildCategory(entry.key, entry.value));
    }).toList();
  }

  Widget _buildCategory(String category, List<MenuItemModel> items) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 5,
                height: 26,
                decoration: BoxDecoration(
                  color: AppTheme.oliveGreen,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),

              const SizedBox(width: 12),

              Text(
                category,
                style: const TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          LayoutBuilder(
            builder: (context, constraints) {
              int columns;

              if (constraints.maxWidth >= 1100) {
                columns = 4;
              } else if (constraints.maxWidth >= 700) {
                columns = 3;
              } else {
                columns = 1;
              }

              final cardWidth =
                  (constraints.maxWidth - ((columns - 1) * 18)) / columns;

              return Wrap(
                spacing: 18,
                runSpacing: 18,
                children: items.map((item) {
                  return SizedBox(
                    width: cardWidth,
                    child: _buildMenuCard(item),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // MENU CARD
  // ----------------------------------------------------------

  Widget _buildMenuCard(MenuItemModel item) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1.35,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.lightOlive,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.network(
                            item.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return _coffeePlaceholder();
                            },
                          ),
                        )
                      : _coffeePlaceholder(),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                item.ingredients ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.textGrey,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(child: _buildPrice(item)),

                  const SizedBox(width: 8),

                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppTheme.oliveGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      onPressed: () {
                        addToCart(item);
                      },
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // PRICE
  // ----------------------------------------------------------

  Widget _buildPrice(MenuItemModel item) {
    if (item.sizes.isEmpty) {
      return const Text(
        'Price unavailable',
        style: TextStyle(color: AppTheme.textGrey, fontSize: 12),
      );
    }

    final firstSize = item.sizes.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          firstSize.label,
          style: const TextStyle(color: AppTheme.textGrey, fontSize: 11),
        ),

        const SizedBox(height: 2),

        Text(
          '${firstSize.price.toStringAsFixed(0)} ֏',
          style: const TextStyle(
            color: AppTheme.oliveGreen,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // PLACEHOLDER
  // ----------------------------------------------------------

  Widget _coffeePlaceholder() {
    return const Center(
      child: Icon(
        Icons.local_cafe_rounded,
        size: 65,
        color: AppTheme.oliveGreen,
      ),
    );
  }

  // ----------------------------------------------------------
  // FOOTER
  // ----------------------------------------------------------

  SliverToBoxAdapter _buildFooter() {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.only(top: 20),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 45),
        color: AppTheme.darkOlive,
        child: const Column(
          children: [
            Text(
              'NERO BEAN',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: 3,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'COFFEE ROASTERY',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 10,
                letterSpacing: 2,
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Good coffee. Good moments.',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // ERROR
  // ----------------------------------------------------------

  Widget _buildError(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 55,
              color: AppTheme.oliveGreen,
            ),

            const SizedBox(height: 15),

            const Text(
              'Unable to load menu',
              style: TextStyle(
                color: AppTheme.textDark,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.textGrey),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: refreshMenu,
              child: const Text('TRY AGAIN'),
            ),
          ],
        ),
      ),
    );
  }
}
