import 'package:get/get.dart';
import '../controllers/houses_controller.dart';

class HousesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HousesController>(() => HousesController());
  }
}
