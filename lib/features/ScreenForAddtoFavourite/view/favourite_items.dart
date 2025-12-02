import 'package:flutter/material.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/controller/favrt_controller.dart';
import 'package:flux_store/features/productDetail%20page/view/product_detail_screen.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:get/get.dart';

class FavoritesScreen extends StatelessWidget {
  final controller = Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favorites'), centerTitle: true),
      body: Obx(() {
        final favItems =
            controller.products.where((p) => p.isFavorite.value).toList();
        if (favItems.isEmpty) {
          return Center(child: Text('No favorite products yet.'));
        }
        return ListView.builder(
          itemCount: favItems.length,
          itemBuilder: (context, index) {
            final product = favItems[index];
            return ListTile(
              leading: Image.asset(product.image, width: 50, fit: BoxFit.cover),
              title: Text(product.name),
              subtitle: Text(product.price),
              trailing: Obx(
                () => IconButton(
                  icon: Icon(
                    product.isFavorite.value
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: product.isFavorite.value ? Colors.red : Colors.grey,
                  ),
                  onPressed: () => controller.toggleFavorite(product),
                ),
              ),
              onTap: () {
                Get.toNamed(AppRoutes.productDetail, arguments: product);
              },
            );
          },
        );
      }),
    );
  }
}
