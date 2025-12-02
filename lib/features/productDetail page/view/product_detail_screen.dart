import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flux_store/features/productDetail%20page/product%20detail%20controller/product_detail_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductDetailController controller =
      Get.find<ProductDetailController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProductImageSection(),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            offset: Offset(2, 0),
                          ),
                        ],
                      ),

                      child: Padding(
                        padding: EdgeInsets.only(top: 50, left: 25, right: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    controller.product.name,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: 'ProductSans',
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                Text(
                                  controller.product.price,
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontFamily: 'ProductSans',
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Row(
                              children: [
                                ...List.generate(
                                  5,
                                  (index) => Icon(
                                    Icons.star,
                                    color: Color(0xFF4CAF50),
                                    size: 24,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  '(${controller.product.reviewCount})',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                    fontFamily: 'ProductSans',
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Color',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: 'ProductSans',
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                Text(
                                  'Size',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: 'ProductSans',
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(
                                  () => Row(
                                    children: List.generate(
                                      controller.colors.length,
                                      (index) => GestureDetector(
                                        onTap:
                                            () => controller.selectColor(index),
                                        child: Container(
                                          margin: EdgeInsets.only(right: 12),
                                          width: 36, // thoda bada outer circle
                                          height: 36,
                                          alignment: Alignment.center,
                                          decoration:
                                              controller
                                                          .selectedColorIndex
                                                          .value ==
                                                      index
                                                  ? BoxDecoration(
                                                    color: Colors.white,
                                                    shape: BoxShape.circle,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withOpacity(0.2),
                                                        blurRadius: 6,
                                                        offset: Offset(0, 3),
                                                      ),
                                                    ],
                                                  )
                                                  : null,
                                          child: Container(
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: controller.colors[index],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                Obx(
                                  () => Row(
                                    children: List.generate(
                                      controller.sizes.length,
                                      (index) => GestureDetector(
                                        onTap:
                                            () => controller.selectSize(index),
                                        child: Container(
                                          margin: EdgeInsets.only(left: 12),
                                          width: 30,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:
                                                controller
                                                            .selectedSizeIndex
                                                            .value ==
                                                        index
                                                    ? Colors.grey.shade800
                                                    : Colors.grey.shade200,
                                          ),
                                          child: Center(
                                            child: Text(
                                              controller.sizes[index],
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontFamily: 'ProductSans',
                                                color:
                                                    controller
                                                                .selectedSizeIndex
                                                                .value ==
                                                            index
                                                        ? Colors.white
                                                        : Colors.grey.shade400,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 30),
                            _buildExpandableSection('Description'),
                            SizedBox(height: 16),
                            _buildExpandableSection('Reviews'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              // padding: EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () {
                  Get.snackbar(
                    'Success',
                    '${controller.product.name} added to cart',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2D2D2D),
                  padding: EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Add To Cart',
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'ProductSans',
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImageSection() {
    return Container(
      height: 450,
      child: Stack(
        children: [
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 350,
                  height: 350,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFF5E6D3).withOpacity(0.3),
                  ),
                ),
                Hero(
                  tag:
                      'productHero_${controller.product.name}_${controller.product.price}',
                  child: Image.asset(
                    controller.product.image,
                    fit: BoxFit.contain,
                    height: 500,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(Icons.arrow_back, color: Colors.black),
              ),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: Obx(
              () => GestureDetector(
                onTap: () => controller.toggleFavorite(),
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    controller.isFavorite.value
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color:
                        controller.isFavorite.value ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection(String title) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontFamily: 'ProductSans',
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}
