import 'package:get/get.dart';

import '../controllers/light_meter_controller.dart';

class LightMeterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LightMeterController>(() => LightMeterController());
  }
}
