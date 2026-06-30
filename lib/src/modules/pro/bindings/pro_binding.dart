import 'package:get/get.dart';
import '../controllers/pro_controller.dart';

class ProBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProController>(() => ProController());
  }
}
