import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/home/presentation/widgets/home_top_body.dart';
import 'package:task/features/home/presentation/widgets/search_bar.dart';
import '../controller/home_controller.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  final controller = Get.put(HomeController());

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomSearchAppBar(controller: controller.searchController),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return RefreshIndicator(
          onRefresh: controller.refresh,

          notificationPredicate: (notification) => notification.depth == 2,
          child: NestedScrollView(
            controller: controller.scrollController,
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverToBoxAdapter(child: HomeTopBody()),
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  TabBar(
                    padding: EdgeInsets.all(0),
                    controller: controller.tabController,
                    indicatorColor: Colors.orange,
                    labelColor: Colors.orange,
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: "All"),
                      Tab(text: "Electronics"),
                      Tab(text: "Jewelery"),
                      Tab(text: "Mens"),
                    ],
                  ),
                ),
              ),
            ],
            body: Padding(
              padding: const EdgeInsets.only(
                left: 10,
                top: 5,
                right: 10,
                bottom: 20,
              ),
              child: TabBarView(
                controller: controller.tabController,
                children: [
                  grid(controller.allProduct),
                  grid(controller.electronics),
                  grid(controller.jewelery),
                  grid(controller.mens),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget grid(List list) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: .7,
      ),
      itemCount: list.length,
      itemBuilder: (_, i) => ProductCard(product: list[i]),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _TabBarDelegate(this.tabBar);

  @override
  Widget build(BuildContext context, double s, bool o) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(old) => false;
}
