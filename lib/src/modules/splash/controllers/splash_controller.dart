import 'dart:async';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final RxDouble progress = 0.0.obs;

  static const int _durationMs = 3000;
  static const int _tickMs = 30;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _startProgress();
  }

  void _startProgress() {
    _timer = Timer.periodic(const Duration(milliseconds: _tickMs), (timer) {
      final double increment = _tickMs / _durationMs;
      if (progress.value >= 1.0) {
        progress.value = 1.0;
        timer.cancel();
        Future.delayed(
          const Duration(milliseconds: 300),
          () => Get.offAllNamed(AppRoutes.onboarding),
        );
      } else {
        progress.value += increment;
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  /// Percentage string e.g. "73%"
  String get percentText => '${(progress.value * 100).toInt()}%';
}
