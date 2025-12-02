import 'package:flutter/material.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/controller/favrt_controller.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/view/favourite_items.dart';
import 'package:flux_store/features/homepage/HomePage%20controller/homepage_controller.dart';
import 'package:flux_store/features/homepage/widgets/banner_slider_widget.dart';
import 'package:flux_store/features/homepage/widgets/bottom_nav_bar_widget.dart';
import 'package:flux_store/features/homepage/widgets/category_widget.dart';
import 'package:flux_store/features/homepage/widgets/feature_products_widget.dart';
import 'package:flux_store/features/homepage/widgets/recommended_product_widget.dart';
import 'package:flux_store/features/homepage/widgets/top_collections_widget.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomepageController());
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomBottomNav(),
      body: CustomScrollView(
        slivers: [
          // app bar
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.white,
            expandedHeight: 50,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                StringResources.title,
                style: TextStyle(
                  fontFamily: 'ProductSans',
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                ),
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Image.asset(ImagesPath.menu, height: 24, width: 24),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Obx(() {
                  final favController = Get.find<FavoritesController>();
                  final favCount = favController.favoriteItems.length;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IconButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.favoritesScreen);
                        },
                        icon: Icon(Icons.favorite_border, size: 30),
                      ),
                      if (favCount > 0)
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Center(
                              child: Text(
                                '$favCount',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                }),
              ),
            ],
          ),

          // ===============Content=============
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 9.0, right: 9, top: 15),
              child: Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(controller.categories.length, (
                    index,
                  ) {
                    final cat = controller.categories[index];

                    return CategoryAvatar(
                      title: cat['title'] as String,
                      icon: cat['icon'] as IconData,
                      isSelected: controller.selectedIndex.value == index,
                      onTap: () => controller.selectCategory(index),
                    );
                  }),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 30),
              child: BannerSlider(),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 20),
              child: FeatureProductsWidget(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 20),
              child: RecommendedProductWidget(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 20),
              child: TopCollectionsWidget(),
            ),
          ),
        ],
      ),
    );
  }
}
