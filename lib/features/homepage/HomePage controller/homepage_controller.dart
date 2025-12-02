import 'package:flux_store/utils/imagesPaths/images_path.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomepageController extends GetxController {
  var selectedIndex = 0.obs;
  Rx currentNavIndex = 0.obs;

  RxInt currentPage = 0.obs;
  PageController pageController = PageController();

  final categories = [
    {'title': 'Women', 'icon': Icons.female},
    {'title': 'Men', 'icon': Icons.male},
    {'title': 'Accessories', 'icon': Icons.watch},
    {'title': 'Beauty', 'icon': Icons.brush},
  ];

  final List<String> images = [
    ImagesPath.cover,
    ImagesPath.cover,
    ImagesPath.cover,
  ];

  void selectCategory(int index) {
    selectedIndex.value = index;
  }

  void changeTab(int index) {
    currentNavIndex.value = index;
  }

  void resetToHome() {
    currentNavIndex.value = 0;
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }
}
