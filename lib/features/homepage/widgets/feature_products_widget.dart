import 'package:flutter/material.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';

class FeatureProductsWidget extends StatelessWidget {
  const FeatureProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> horizontalProducts = [
      {
        'img': ImagesPath.horizontal1,
        'name': StringResources.sweater,
        'price': '\$20.99',
      },
      {
        'img': ImagesPath.horizontal2,
        'name': StringResources.longSleeve,
        'price': '\$32.50',
      },
      {
        'img': ImagesPath.horizontal3,
        'name': StringResources.sportsWear,
        'price': '\$19.99',
      },
    ];
    return Container(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 35.0, right: 35.0),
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
                  final item = horizontalProducts[index];
                  return Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: _buildProductCard(
                      item['img']!,
                      item['name']!,
                      item['price']!,
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20.0),
            child: Image.asset(ImagesPath.frame1, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(String imgPath, String productName, String price) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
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
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
