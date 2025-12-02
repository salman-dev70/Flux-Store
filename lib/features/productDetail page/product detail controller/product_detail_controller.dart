import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flux_store/features/productDetail%20page/model/product_model.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ProductDetailController extends GetxController {
  var selectedColorIndex = 0.obs;
  var selectedSizeIndex = 2.obs;
  var currentImageIndex = 0.obs;
  var isFavorite = false.obs;

  late Product product;

  final List<Color> colors = [
    Color(0xFFD4B5A0),
    Colors.black,
    Color(0xFFE57373),
  ];

  final List<String> sizes = ['S', 'M', 'L'];

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments as Product;
  }

  void selectColor(int index) {
    selectedColorIndex.value = index;
  }

  void selectSize(int index) {
    selectedSizeIndex.value = index;
  }

  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }

  void changeImage(int index) {
    currentImageIndex.value = index;
  }
}
