import 'package:flutter/material.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/widgets/product_card.dart';
import 'package:flux_store/utils/StringResources/String_resources.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';

class CollectionPage extends StatelessWidget {
  const CollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        "image": ImagesPath.fav1,
        "title": "Knitted Vest Dress",
        "price": "\$85.00",
        "rating": 50,
      },
      {
        "image": ImagesPath.fav2,
        "title": "Knitted Dress",
        "price": "\$64.00",
        "rating": 39,
      },
      {
        "image": ImagesPath.fav3,
        "title": "Ribbed Top",
        "price": "\$25.00",
        "rating": 37,
      },
      {
        "image": ImagesPath.fav4,
        "title": "Crop top beige",
        "price": "\$24.00",
        "rating": 39,
      },
      {
        "image": ImagesPath.fav1,
        "title": "Knitted Vest Dress",
        "price": "\$85.00",
        "rating": 50,
      },
      {
        "image": ImagesPath.fav2,
        "title": "Knitted Dress",
        "price": "\$64.00",
        "rating": 39,
      },
      {
        "image": ImagesPath.fav3,
        "title": "Ribbed Top",
        "price": "\$25.00",
        "rating": 37,
      },
      {
        "image": ImagesPath.fav4,
        "title": "Crop top beige",
        "price": "\$24.00",
        "rating": 39,
      },
    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.only(left: 15),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: GestureDetector(
            onTap: () {},
            child: Image.asset(ImagesPath.back),
          ),
        ),
      ),

      // ---------------- BODY -------------------
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  height: 250,
                  width: double.infinity,
                  child: Image.asset(ImagesPath.cover, fit: BoxFit.cover),
                ),
              ),

              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 20,
                          childAspectRatio: 0.65,
                        ),
                    itemBuilder: (context, index) {
                      final p = products[index];
                      return ProductCard(
                        image: p["image"],
                        title: p["title"],
                        price: p["price"],
                        rating: p["rating"],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            top: 210,
            left: 0,
            right: 0,
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------
