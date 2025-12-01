import 'package:flutter/material.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';

class RecommendedProductWidget extends StatelessWidget {
  const RecommendedProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> horizontalProducts = [
      {
        'img': ImagesPath.recom1,
        'name': 'White fashion hoodie',
        'price': '\$20.99',
      },
      {'img': ImagesPath.recom2, 'name': 'Cotton shirt', 'price': '\$32.50'},
      {
        'img': ImagesPath.recom3,
        'name': 'White fashion hoodie',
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
        ],
      ),
    );
  }

  Widget _buildProductCard(String imgPath, String productName, String price) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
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
