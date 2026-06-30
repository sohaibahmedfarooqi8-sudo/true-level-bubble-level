import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:location/location.dart' as loc;

enum LocationStatus { loading, granted, denied, deniedForever, serviceDisabled }

class AltitudeController extends GetxController {
  final Rx<LocationStatus> status = LocationStatus.loading.obs;

  final RxDouble altitude = 0.0.obs;
  final RxDouble accuracy = 0.0.obs;
  final RxDouble latitude = 0.0.obs;
  final RxDouble longitude = 0.0.obs;

  StreamSubscription<Position>? _positionStream;
  final loc.Location _location = loc.Location();

  @override
  void onInit() {
    super.onInit();
    initLocation();
  }

  @override
  void onClose() {
    _positionStream?.cancel();
    super.onClose();
  }

  Future<void> initLocation() async {
    status.value = LocationStatus.loading;

    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        status.value = LocationStatus.serviceDisabled;
        return;
      }
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      status.value = LocationStatus.denied;
      return;
    }

    if (permission == LocationPermission.deniedForever) {
      status.value = LocationStatus.deniedForever;
      return;
    }

    _startLiveUpdates();
  }

  void _startLiveUpdates() {
    // ✅ REMOVED: status.value = LocationStatus.granted was here before —
    // it switched the UI to show the gauge BEFORE any real GPS data
    // arrived, so the screen displayed default 0.0 values for several
    // seconds while waiting for the stream's first actual reading.
    // status now stays "loading" until the FIRST real position event.

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 1,
    );

    _positionStream = Geolocator.getPositionStream(locationSettings: settings)
        .listen(
          (Position position) {
            altitude.value = position.altitude;
            accuracy.value = position.altitudeAccuracy;
            latitude.value = position.latitude;
            longitude.value = position.longitude;

            // ✅ Only switch to "granted" (showing the gauge) once we
            // actually HAVE real data to display — this is what makes
            // the spinner show for the full 4-5 seconds instead of a
            // screen full of zeros.
            if (status.value != LocationStatus.granted) {
              status.value = LocationStatus.granted;
            }
          },
          onError: (_) {
            status.value = LocationStatus.denied;
          },
        );
  }

  Future<void> openSettings() async {
    await Geolocator.openAppSettings();
  }

  void retry() => initLocation();
}
