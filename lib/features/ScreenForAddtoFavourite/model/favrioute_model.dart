import 'package:get/get_rx/src/rx_types/rx_types.dart';

class ProductFavrt {
  final String name;
  final String image;
  final String price;
  RxBool isFavorite;

  ProductFavrt({
    required this.name,
    required this.image,
    required this.price,
    bool favorite = false,
  }) : isFavorite = favorite.obs;
}
