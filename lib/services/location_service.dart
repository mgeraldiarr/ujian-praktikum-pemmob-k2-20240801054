import 'package:geolocator/geolocator.dart';

import '../constants.dart';

class LocationResult {
  final double latitude;
  final double longitude;

  /// true jika memakai koordinat fallback kampus.
  final bool isFallback;

  const LocationResult(this.latitude, this.longitude, {this.isFallback = false});
}

/// Location Based Service menggunakan geolocator,
/// dengan fallback koordinat kampus bila izin ditolak / GPS tidak tersedia.
class LocationService {
  static const _fallback = LocationResult(
    AppConstants.campusLatitude,
    AppConstants.campusLongitude,
    isFallback: true,
  );

  Future<LocationResult> getCurrentLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return _fallback;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return _fallback;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return LocationResult(pos.latitude, pos.longitude);
    } catch (_) {
      return _fallback;
    }
  }
}
