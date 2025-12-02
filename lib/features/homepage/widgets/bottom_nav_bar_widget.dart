import 'package:flutter/material.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:get/get.dart';
import '../HomePage controller/homepage_controller.dart';
import 'package:flux_store/utils/imagesPaths/images_path.dart';

class CustomBottomNav extends StatelessWidget {
  CustomBottomNav({super.key});

  final controller = Get.find<HomepageController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 3, spreadRadius: 1),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            navItem(0, ImagesPath.simpleHome, ImagesPath.selectedHome),
            navItem(1, '', ''),
            navItem(2, '', ''),
            navItem(3, ImagesPath.simplePerson, ImagesPath.selectedPerson),
          ],
        ),
      ),
    );
  }

  Widget navItem(int index, String iconPath, String selectedIconPath) {
    bool isSelected = controller.currentNavIndex.value == index;

    if (index == 1) {
      return GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Icon(
          Icons.search,
          size: 28,
          color: isSelected ? Colors.black : Colors.grey[200],
        ),
      );
    } else if (index == 2) {
      // Shopping Bag tab
      return GestureDetector(
        onTap: () {
          controller.changeTab(index);

          Get.toNamed(AppRoutes.addToFav)?.then((_) {
            controller.resetToHome();
          });
        },

        child: Icon(
          Icons.shopping_bag_outlined,
          size: 28,
          color: isSelected ? Colors.black : Colors.grey[200],
        ),
      );
    } else {
      // Home & Profile → images
      return GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Image.asset(
          isSelected ? selectedIconPath : iconPath,
          height: 28,
          width: 28,
        ),
      );
    }
  }
}
