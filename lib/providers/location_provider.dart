import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/services/location_service.dart';

part 'location_provider.g.dart';

@riverpod
class Location extends _$Location {
  @override
  Position? build() {
    return LocationService.lastPosition;
  }

  Future<Position?> fetchCurrentLocation() async {
    final position = await LocationService.getCurrentPosition();
    state = position;
    return position;
  }

  void updatePosition(Position position) {
    state = position;
  }
}
