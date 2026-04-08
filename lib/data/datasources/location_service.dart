import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<(double, double)> currentLatLong() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return (0.0, 0.0);

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return (0.0, 0.0);
      }

      final position = await Geolocator.getCurrentPosition();
      return (position.latitude, position.longitude);
    } catch (_) {
      return (0.0, 0.0);
    }
  }
}
