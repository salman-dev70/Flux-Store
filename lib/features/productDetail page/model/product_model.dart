// lib/models/product.dart
import 'package:get/get.dart';

class Product {
  final String name;
  final String price;
  final String image;
  final double rating;
  final int reviewCount;
  final String description;
  RxBool isFavorite;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.description,
    bool favorite = false,
  }) : isFavorite = favorite.obs;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          image == other.image &&
          price == other.price;

  @override
  int get hashCode => name.hashCode ^ image.hashCode ^ price.hashCode;
}
