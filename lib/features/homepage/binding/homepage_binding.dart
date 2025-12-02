import 'package:flutter/material.dart';
import 'package:flux_store/features/homepage/HomePage%20controller/homepage_controller.dart';
import 'package:get/instance_manager.dart';

class HomepageBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<HomepageController>(() => HomepageController());
  }
}
