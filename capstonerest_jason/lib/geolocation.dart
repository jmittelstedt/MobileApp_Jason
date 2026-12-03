import 'package:geolocator/geolocator.dart';

Future<Position> getCurrentPosition() async {
  // 1. Is location turned on at the device level?
  final serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('Location services are disabled.');
  }

  // 2. Check / request permission
  var permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Location permission denied.');
    }
  }
  if (permission == LocationPermission.deniedForever) {
    // User must enable it manually in system settings
    return Future.error('Location permission permanently denied.');
  }

  // 3. Get the position
  return Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
      timeLimit: Duration(seconds: 15),
    ),
  );
}
