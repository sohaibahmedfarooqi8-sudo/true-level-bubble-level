import 'package:ambient_light/ambient_light.dart';

class LightSensorService {
  final AmbientLight _ambientLight = AmbientLight();

  Stream<double> get lightStream {
    return _ambientLight.ambientLightStream;
  }
}
