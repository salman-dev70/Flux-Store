import 'package:get/get.dart';
import 'package:flutter/material.dart';

class HomepageController extends GetxController {
  var selectedIndex = 0.obs;
  Rx currentNavIndex = 0.obs;

  final categories = [
    {'title': 'Women', 'icon': Icons.female},
    {'title': 'Men', 'icon': Icons.male},
    {'title': 'Accessories', 'icon': Icons.watch},
    {'title': 'Beauty', 'icon': Icons.brush},
  ];

  void selectCategory(int index) {
    selectedIndex.value = index;
  }

  void changeTab(int index) {
    currentNavIndex.value = index;
  }
}
