import 'package:flux_store/features/ScreenForAddtoFavourite/controller/favrt_controller.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/view/add_to_fav_screen.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/view/favourite_items.dart';
import 'package:flux_store/features/homepage/HomePage%20controller/homepage_controller.dart';
import 'package:flux_store/features/homepage/view/homepage.dart';
import 'package:flux_store/features/productDetail%20page/product%20detail%20controller/product_detail_controller.dart';
import 'package:flux_store/features/productDetail%20page/view/product_detail_screen.dart';
import 'package:flux_store/features/starting%20page/view/starting_page.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AppRoutes {
  static const String Starting = '/starting';
  static const String homePage = '/homepage';
  static const String productDetail = '/product-detail';
  static const String addToFav = '/add-to_fav';
  static const String favoritesScreen = '/favorites-screen';

  static final routes = [
    /// Starting Page---------------
    GetPage(name: Starting, page: () => StartingPage()),

    /// Home Page---------------
    ///
    GetPage(
      name: homePage,
      binding: BindingsBuilder(() {
        Get.put(HomepageController());
      }),
      page: () => Homepage(),
    ),

    /// Product Detail Page---------------
    GetPage(
      name: AppRoutes.productDetail,
      page: () => ProductDetailPage(),

      binding: BindingsBuilder(() {
        Get.put(ProductDetailController());
      }),

      transition: Transition.rightToLeft,
    ),

    // add to fav screen
    GetPage(
      name: addToFav,
      page: () => ProductGridBannerPage(),
      binding: BindingsBuilder(() {
        Get.put(FavoritesController(), permanent: true);
      }),
    ),

    // show favrt items
    GetPage(
      name: favoritesScreen,
      page: () => FavoritesScreen(),
      binding: BindingsBuilder(() {
        if (!Get.isRegistered<FavoritesController>()) {
          Get.put(FavoritesController(), permanent: true);
        }
      }),
    ),
  ];
}
