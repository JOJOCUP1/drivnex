import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LocationService {
  static StreamSubscription<Position>? _subscription;
  static Position? _lastPosition;

  static Position? get lastPosition => _lastPosition;

  static Future<bool> checkPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  static Future<Position?> getCurrentPosition() async {
    final hasPermission = await checkPermission();
    if (!hasPermission) return null;
    return Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  static Future<void> startTracking(String driverId) async {
    final hasPermission = await checkPermission();
    if (!hasPermission) return;

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // update every 10 meters
    );

    _subscription =
        Geolocator.getPositionStream(locationSettings: settings).listen(
      (Position position) async {
        _lastPosition = position;
        try {
          await Supabase.instance.client.rpc(
            'update_driver_location',
            params: {
              'p_driver_id': driverId,
              'p_lat': position.latitude,
              'p_lng': position.longitude,
              'p_speed': position.speed * 3.6, // m/s → km/h
              'p_heading': position.heading,
            },
          );
        } catch (e) {
          // Log silently — don't crash app on location update failure
        }
      },
    );
  }

  static void stopTracking() {
    _subscription?.cancel();
    _subscription = null;
  }
}
