import 'package:get/get.dart';

class RulerController extends GetxController {
  static const double windowSize = 10.0; // visible range size (0–10)
  static const double maxValue = 10000.0;
  static const double minValue = 0.0;

  final RxDouble windowBase = 0.0.obs; // current window start (0, 10, 20...)
  final RxDouble markerOffset = 0.0.obs; // position within window (0–10)
  final RxString unit = 'cm'.obs; // 'cm' or 'in'

  double get currentValue => windowBase.value + markerOffset.value;

  void updateMarker(double newOffset) {
    // Dragging down past bottom of window → shift window up, snap marker to top
    if (newOffset >= windowSize) {
      final double overflow = newOffset - windowSize;
      if (windowBase.value + windowSize >= maxValue) {
        markerOffset.value = windowSize; // hard stop at max
        windowBase.value = maxValue - windowSize;
        return;
      }
      windowBase.value += windowSize;
      markerOffset.value = overflow.clamp(0.0, windowSize);
      return;
    }

    // Dragging up past top of window → shift window down, snap marker to bottom
    if (newOffset <= 0) {
      final double underflow = newOffset.abs();
      if (windowBase.value - windowSize < minValue) {
        markerOffset.value = 0.0; // hard stop at min
        windowBase.value = minValue;
        return;
      }
      windowBase.value -= windowSize;
      markerOffset.value = (windowSize - underflow).clamp(0.0, windowSize);
      return;
    }

    markerOffset.value = newOffset;
  }

  void toggleUnit(String selected) {
    unit.value = selected; // label-only change, no conversion
  }
}
