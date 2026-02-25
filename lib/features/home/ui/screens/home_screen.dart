import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../widgets/product_card.dart';

// 1) Horizontal swipe — TabBarView handles it, Flutter's gesture arena
//    auto-picks horizontal vs vertical. No custom gesture code.
//
// 2) Vertical scroll — NestedScrollView owns it. Outer collapses header,
//    inner scrolls product list. One coordinated experience.
//
// 3) Limitations — pull-to-refresh needs scroll-to-top first (like Daraz).
//    NestedScrollView uses multiple Scrollables internally but coordinates
//    them as one (Flutter's official approach for this layout).

class HomeScreen extends StatefulWidget {
  static const String name = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final HomeController _homeController = Get.find<HomeController>();
  final List<String> _tabLabels = ['All', 'Electronics', 'Jewelery'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabLabels.length, vsync: this);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _homeController.currentTabIndex.value = _tabController.index;
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Pull-to-refresh: accept all scroll depths so the inner
      // ScrollStartNotification puts us in drag mode, then the outer
      // OverscrollNotification triggers the actual refresh.
      body: RefreshIndicator(
        onRefresh: _homeController.onRefresh,
        notificationPredicate: (notification) => true,
        color: Colors.deepOrange,
        child: NestedScrollView(
          floatHeaderSlivers: true,
          // Outer scroll: collapsible header + sticky tab bar
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverOverlapAbsorber(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
                sliver: SliverAppBar(
                  expandedHeight: 200.0,
                  floating: false,
                  pinned: true,
                  forceElevated: innerBoxIsScrolled,
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  title: const Text('Zavi Store'),

                  flexibleSpace: FlexibleSpaceBar(background: _buildBanner()),

                  // Sticky tab bar (pinned)
                  bottom: TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.white,
                    indicatorWeight: 3,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white70,
                    tabs: _tabLabels.map((label) => Tab(text: label)).toList(),
                  ),
                ),
              ),
            ];
          },

          // Inner scroll: TabBarView handles horizontal swipe between tabs
          body: TabBarView(
            controller: _tabController,
            children: List.generate(
              _tabLabels.length,
              (tabIndex) => _buildTabContent(tabIndex),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF5722), Color(0xFFE64A19)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Container(
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(21),
                ),
                child: const Row(
                  children: [
                    SizedBox(width: 14),
                    Icon(Icons.search, color: Colors.grey, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Search products...',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                '🔥 Free delivery on orders above \$50',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // CustomScrollView is outside Obx so the scroll container never rebuilds.
  // Only the content sliver (inside Obx) is reactive.
  Widget _buildTabContent(int tabIndex) {
    return SafeArea(
      top: false,
      bottom: false,
      child: Builder(
        builder: (BuildContext context) {
          return CustomScrollView(
            // PageStorageKey preserves scroll position per tab.
            key: PageStorageKey<String>('tab_$tabIndex'),
            slivers: [
              SliverOverlapInjector(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
              ),
              // Only this sliver rebuilds when state changes
              Obx(() {
                final products = _homeController.getProductsForTab(tabIndex);
                final isLoading = _homeController.isLoading.value;

                if (isLoading) {
                  return const SliverFillRemaining(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Colors.deepOrange,
                      ),
                    ),
                  );
                }

                if (products.isEmpty) {
                  return const SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.inbox, size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text(
                            'No products found',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.all(8),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => ProductCard(product: products[index]),
                      childCount: products.length,
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
