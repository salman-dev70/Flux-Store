import 'package:flutter/material.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/controller/favrt_controller.dart';
import 'package:flux_store/features/productDetail%20page/view/product_detail_screen.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';
import 'package:get/get.dart';

class ProductGridBannerPage extends StatelessWidget {
  final favController = Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  child: Image.asset(ImagesPath.cover, fit: BoxFit.cover),
                ),

                // TITLE
                Positioned(
                  top: 30,
                  right: 50,
                  child: Text(
                    StringResources.autumn,
                    style: TextStyle(
                      fontFamily: 'ProductSans',
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: Offset(0, -50),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: Offset(2, 0),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Obx(
                    () => GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: favController.products.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.62,
                      ),
                      itemBuilder: (context, index) {
                        final product = favController.products[index];
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(
                              AppRoutes.productDetail,
                              arguments: product,
                            );
                          },
                          child: Stack(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 200,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: Image.asset(
                                        product.image,
                                        height: 190,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          product.price,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Obx(
                                  () => GestureDetector(
                                    onTap:
                                        () => favController.toggleFavorite(
                                          product,
                                        ),
                                    child: CircleAvatar(
                                      radius: 15,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                        product.isFavorite.value
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color:
                                            product.isFavorite.value
                                                ? Colors.red
                                                : Colors.grey,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
