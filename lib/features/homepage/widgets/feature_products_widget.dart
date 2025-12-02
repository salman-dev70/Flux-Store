import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flux_store/features/productDetail%20page/model/product_model.dart';
import 'package:flux_store/features/productDetail%20page/view/product_detail_screen.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class FeatureProductsWidget extends StatelessWidget {
  const FeatureProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> horizontalProducts = [
      Product(
        name: StringResources.sweater,
        price: '\$20.99',
        image: ImagesPath.horizontal1,
        rating: 4.5,
        reviewCount: 45,
        description: 'Comfortable sweater for everyday wear',
      ),
      Product(
        name: StringResources.longSleeve,
        price: '\$32.50',
        image: ImagesPath.horizontal2,
        rating: 4.8,
        reviewCount: 62,
        description: 'Stylish long sleeve shirt',
      ),
      Product(
        name: StringResources.sportsWear,
        price: '\$80.00',
        image: ImagesPath.horizontal3,
        rating: 5.0,
        reviewCount: 83,
        description: 'Complete sportwear set for active lifestyle',
      ),
    ];
    return Container(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 15.0, right: 30.0),
            child: Row(
              children: [
                Text(
                  StringResources.featureProducts,
                  style: TextStyle(
                    fontSize: 25,
                    fontFamily: 'ProductSans',

                    color: Colors.black,
                  ),
                ),
                Spacer(),
                Text(
                  StringResources.showall,
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'ProductSans',
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: horizontalProducts.length,
                itemBuilder: (context, index) {
                  final product = horizontalProducts[index];
                  return Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: GestureDetector(
                      onTap: () {
                        Get.toNamed(
                          AppRoutes.productDetail,
                          arguments: product,
                        );
                        log('Navigating to product detail for ${product.name}');
                      },
                      child: _buildProductCard(
                        product.image,
                        product.name,
                        product.price,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20.0),
            child: Stack(
              children: [
                // BACKGROUND CONTAINER
                Container(
                  height: 171,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F8FA),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                // BIG FADED CIRCLE
                Positioned(
                  right: 30,
                  top: 10,
                  child: CircleAvatar(
                    backgroundColor: const Color.fromARGB(19, 177, 175, 175),
                    radius: 70,
                  ),
                ),

                Positioned(
                  right: 45,
                  top: 25,
                  child: CircleAvatar(
                    backgroundColor: const Color.fromARGB(33, 172, 170, 170),
                    radius: 55,
                  ),
                ),

                Positioned(
                  bottom: 0,
                  right: 35,
                  child: Image.asset(
                    ImagesPath.firstBan,
                    width: 119,
                    height: 158,
                    fit: BoxFit.cover,
                  ),
                ),

                Positioned(
                  left: 20,
                  top: 30,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // VERTICAL LINE
                      Container(
                        width: 1,
                        height: 15,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(width: 10),

                      // TEXTS
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            StringResources.newCollection,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                              letterSpacing: 1,
                              fontFamily: 'ProductSans',
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                          SizedBox(height: 25),
                          Text(
                            StringResources.hangout,
                            style: TextStyle(
                              color: Color(0xFF353945),
                              fontSize: 25,
                              height: 1.1,
                              fontFamily: 'ProductSans',
                              fontWeight: FontWeight.w300,
                              //fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(String imgPath, String productName, String price) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Hero(
          tag: 'productHero_${productName}_$price', // Unique tag
          child: Container(
            width: 150,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: AssetImage(imgPath),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          productName,
          style: TextStyle(
            fontSize: 16,
            fontFamily: 'ProductSans',
            color: Colors.black,
          ),
        ),
        SizedBox(height: 5),
        Text(
          price,
          style: TextStyle(
            fontSize: 14,
            fontFamily: 'ProductSans',
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
