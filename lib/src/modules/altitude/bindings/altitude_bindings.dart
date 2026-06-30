import 'package:get/get.dart';
import '../controllers/altitude_controller.dart';

class AltitudeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AltitudeController>(() => AltitudeController());
  }
}
