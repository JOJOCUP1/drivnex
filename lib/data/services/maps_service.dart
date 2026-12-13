import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MapsService {
  static final _dio = Dio();
  static String get _apiKey => dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '';

  /// Get directions between two points, returns encoded polyline
  static Future<DirectionsResult?> getDirections({
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
  }) async {
    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/directions/json',
        queryParameters: {
          'origin': '$originLat,$originLng',
          'destination': '$destLat,$destLng',
          'mode': 'driving',
          'key': _apiKey,
        },
      );
      final data = response.data as Map<String, dynamic>;
      if (data['status'] == 'OK' && data['routes'].isNotEmpty) {
        final route = data['routes'][0];
        final leg = route['legs'][0];
        return DirectionsResult(
          polyline: route['overview_polyline']['points'],
          distanceText: leg['distance']['text'],
          distanceMeters: leg['distance']['value'],
          durationText: leg['duration']['text'],
          durationSeconds: leg['duration']['value'],
        );
      }
    } catch (e) {
      // Fail silently
    }
    return null;
  }

  /// Get place details from coordinates
  static Future<String?> reverseGeocode(double lat, double lng) async {
    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/geocode/json',
        queryParameters: {
          'latlng': '$lat,$lng',
          'key': _apiKey,
        },
      );
      final data = response.data as Map<String, dynamic>;
      if (data['status'] == 'OK' && data['results'].isNotEmpty) {
        return data['results'][0]['formatted_address'];
      }
    } catch (e) {
      // Fail silently
    }
    return null;
  }

  /// Open navigation in Google Maps app
  static String navigationUrl(double lat, double lng) =>
      'google.navigation:q=$lat,$lng&mode=d';

  /// Calculate distance between two points (Haversine formula)
  static double haversineKm(
      double lat1, double lon1, double lat2, double lon2) {
    const R = 6371.0;
    final dLat = (lat2 - lat1) * 3.141592653589793 / 180;
    final dLon = (lon2 - lon1) * 3.141592653589793 / 180;
    final a = _sin2(dLat / 2) +
        _cos(lat1) * _cos(lat2) * _sin2(dLon / 2);
    return R * 2 * _atan2(_sqrt(a), _sqrt(1 - a));
  }

  static double _sin2(double x) => _sin(x) * _sin(x);
  static double _sin(double x) => x - x * x * x / 6;
  static double _cos(double x) => 1 - x * x / 2;
  static double _sqrt(double x) => x < 0 ? 0 : x * x;
  static double _atan2(double y, double x) => y / (x == 0 ? 0.0001 : x);
}

class DirectionsResult {
  final String polyline;
  final String distanceText;
  final int distanceMeters;
  final String durationText;
  final int durationSeconds;

  const DirectionsResult({
    required this.polyline,
    required this.distanceText,
    required this.distanceMeters,
    required this.durationText,
    required this.durationSeconds,
  });
}
