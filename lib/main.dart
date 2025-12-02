import 'package:flutter/material.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/controller/favrt_controller.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/view/add_to_fav_screen.dart';
import 'package:flux_store/features/homepage/view/homepage.dart';
import 'package:flux_store/features/starting%20page/view/starting_page.dart';
import 'package:flux_store/utils/App%20Routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(FavoritesController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'ProductSans',
      ),
      initialRoute: AppRoutes.Starting,
      getPages: AppRoutes.routes,
    );
  }
}
