import 'package:flutter/material.dart';
import 'package:flux_store/features/homepage/HomePage%20controller/homepage_controller.dart';
import 'package:get/get.dart';

class BannerSlider extends StatelessWidget {
  final HomepageController controller = Get.put(HomepageController());

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Stack(
        children: [
          PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            itemCount: controller.images.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        controller.images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                    Positioned(
                      top: 30,
                      right: 30,
                      child: Text(
                        "Autumn\nCollection\n2021",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Dots
          Positioned(
            bottom: 70,
            left: 0,
            right: 0,
            child: Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.images.length,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 1.5),
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      border:
                          controller.currentPage.value == index
                              ? Border.all(color: Colors.white, width: 1.5)
                              : null,
                    ),
                    child: Center(
                      child: Container(
                        width: controller.currentPage.value == index ? 8 : 6,
                        height: controller.currentPage.value == index ? 8 : 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              controller.currentPage.value == index
                                  ? Colors.white
                                  : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
