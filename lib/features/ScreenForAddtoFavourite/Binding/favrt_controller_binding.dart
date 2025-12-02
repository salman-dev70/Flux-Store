import 'package:flux_store/features/ScreenForAddtoFavourite/controller/favrt_controller.dart';
import 'package:get/get.dart';

class FavrtControllerBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<FavoritesController>(() => FavoritesController());
  }
}
