import 'package:flux_store/features/productDetail%20page/model/product_model.dart';
import 'package:get/get.dart';

import 'package:flux_store/utils/imagesPaths/images_path.dart';

class FavoritesController extends GetxController {
  // Main product list (whole app uses SAME model)
  var products =
      <Product>[
        Product(
          name: 'White Hoodie',
          image: ImagesPath.horizontal1,
          price: '\$20.99',
          rating: 4.5,
          reviewCount: 45,
          description: 'Comfortable white hoodie.',
        ),
        Product(
          name: 'Cotton Shirt',
          image: ImagesPath.horizontal2,
          price: '\$32.50',
          rating: 4.2,
          reviewCount: 60,
          description: 'Soft cotton shirt.',
        ),
        Product(
          name: 'Sports Wear',
          image: ImagesPath.horizontal3,
          price: '\$80.00',
          rating: 4.7,
          reviewCount: 30,
          description: 'High quality sportswear.',
        ),
        Product(
          name: 'Jeans',
          image: ImagesPath.horizontal1,
          price: '\$45.00',
          rating: 4.0,
          reviewCount: 100,
          description: 'Denim Blue Jeans.',
        ),
        Product(
          name: 'White Hoodie',
          image: ImagesPath.horizontal1,
          price: '\$20.99',
          rating: 4.5,
          reviewCount: 45,
          description: 'Comfortable white hoodie.',
        ),
        Product(
          name: 'Cotton Shirt',
          image: ImagesPath.horizontal2,
          price: '\$32.50',
          rating: 4.2,
          reviewCount: 60,
          description: 'Soft cotton shirt.',
        ),
        Product(
          name: 'Sports Wear',
          image: ImagesPath.horizontal3,
          price: '\$80.00',
          rating: 4.7,
          reviewCount: 30,
          description: 'High quality sportswear.',
        ),
        Product(
          name: 'Jeans',
          image: ImagesPath.horizontal1,
          price: '\$45.00',
          rating: 4.0,
          reviewCount: 100,
          description: 'Denim Blue Jeans.',
        ),
        Product(
          name: 'White Hoodie',
          image: ImagesPath.horizontal1,
          price: '\$20.99',
          rating: 4.5,
          reviewCount: 45,
          description: 'Comfortable white hoodie.',
        ),
        Product(
          name: 'Cotton Shirt',
          image: ImagesPath.horizontal2,
          price: '\$32.50',
          rating: 4.2,
          reviewCount: 60,
          description: 'Soft cotton shirt.',
        ),
        Product(
          name: 'Sports Wear',
          image: ImagesPath.horizontal3,
          price: '\$80.00',
          rating: 4.7,
          reviewCount: 30,
          description: 'High quality sportswear.',
        ),
        Product(
          name: 'Jeans',
          image: ImagesPath.horizontal1,
          price: '\$45.00',
          rating: 4.0,
          reviewCount: 100,
          description: 'Denim Blue Jeans.',
        ),
      ].obs;

  // Toggle favorite
  void toggleFavorite(Product product) {
    product.isFavorite.toggle();
  }

  // Only favorite products
  List<Product> get favoriteItems =>
      products.where((p) => p.isFavorite.value).toList();
}
