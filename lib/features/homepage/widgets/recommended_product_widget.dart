import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flux_store/features/productDetail%20page/model/product_model.dart';
import 'package:flux_store/features/productDetail%20page/view/product_detail_screen.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class RecommendedProductWidget extends StatelessWidget {
  const RecommendedProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> horizontalProducts = [
      Product(
        name: 'White Fashion hoodie',
        price: '\$20.99',
        image: ImagesPath.recom1,
        rating: 4.5,
        reviewCount: 45,
        description: 'Comfortable sweater for everyday wear',
      ),
      Product(
        name: 'Cotton Shirt',
        price: '\$32.50',
        image: ImagesPath.recom2,
        rating: 4.8,
        reviewCount: 62,
        description: 'Stylish long sleeve shirt',
      ),
      Product(
        name: 'White Fashion hoodie',
        price: '\$80.00',
        image: ImagesPath.recom3,
        rating: 5.0,
        reviewCount: 83,
        description: 'Complete sportwear set for active lifestyle',
      ),
    ];

    return Container(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 15.0, right: 25.0),
            child: Row(
              children: [
                Text(
                  StringResources.recommended,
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
            padding: const EdgeInsets.only(top: 30.0),
            child: SizedBox(
              height: 100,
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
        ],
      ),
    );
  }

  Widget _buildProductCard(String imgPath, String productName, String price) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Hero(
          tag: 'productHero_${productName}_$price',
          child: Container(
            width: 100,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: AssetImage(imgPath),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 12.0, top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
          ),
        ),
      ],
    );
  }
}
