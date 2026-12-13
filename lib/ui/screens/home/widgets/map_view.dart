import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/order.dart';
import '../../../../providers/order_provider.dart';
import '../../../../providers/location_provider.dart';

class DrivnexMapView extends ConsumerStatefulWidget {
  const DrivnexMapView({super.key});

  @override
  ConsumerState<DrivnexMapView> createState() => _DrivnexMapViewState();
}

class _DrivnexMapViewState extends ConsumerState<DrivnexMapView> {
  GoogleMapController? _controller;
  final Set<Marker> _markers = {};

  static const _defaultPosition = LatLng(55.9334, 23.3136); // Šiauliai, LT

  @override
  Widget build(BuildContext context) {
    final orders = ref.watch(liveOrdersProvider);
    final location = ref.watch(locationProvider);

    orders.whenData(_updateMarkers);

    final initialTarget = location != null
        ? LatLng(location.latitude, location.longitude)
        : _defaultPosition;

    return GoogleMap(
      initialCameraPosition: CameraPosition(target: initialTarget, zoom: 13.0),
      markers: _markers,
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      mapType: MapType.normal,
      zoomControlsEnabled: false,
      compassEnabled: false,
      onMapCreated: (c) {
        _controller = c;
        _setMapStyle(c);
      },
    );
  }

  void _updateMarkers(List<Order> orders) {
    setState(() {
      _markers.clear();
      for (final order in orders) {
        _markers.add(Marker(
          markerId: MarkerId(order.id),
          position: LatLng(order.pickupLat, order.pickupLng),
          infoWindow: InfoWindow(
            title:
                '${_partnerLabel(order.partner)} — €${order.computedTotalPay.toStringAsFixed(2)}',
            snippet: order.pickupAddress,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
              _hueForPartner(order.partner)),
        ));
      }
    });
  }

  String _partnerLabel(PartnerName p) {
    switch (p) {
      case PartnerName.glovo:
        return 'Glovo';
      case PartnerName.boltCourier:
        return 'Bolt';
      case PartnerName.boltTaxi:
        return 'Bolt Taxi';
      case PartnerName.wolt:
        return 'Wolt';
      case PartnerName.uber:
        return 'Uber';
      case PartnerName.instabox:
        return 'Instabox';
    }
  }

  double _hueForPartner(PartnerName p) {
    switch (p) {
      case PartnerName.glovo:
        return BitmapDescriptor.hueYellow;
      case PartnerName.boltCourier:
      case PartnerName.boltTaxi:
        return BitmapDescriptor.hueGreen;
      case PartnerName.wolt:
        return BitmapDescriptor.hueAzure;
      case PartnerName.uber:
        return BitmapDescriptor.hueViolet;
      case PartnerName.instabox:
        return BitmapDescriptor.hueOrange;
    }
  }

  Future<void> _setMapStyle(GoogleMapController controller) async {
    // Dark map style
    await controller.setMapStyle(_darkMapStyle);
  }

  static const _darkMapStyle = '''[
    {"elementType":"geometry","stylers":[{"color":"#1a1a2e"}]},
    {"elementType":"labels.text.fill","stylers":[{"color":"#8a8a9a"}]},
    {"elementType":"labels.text.stroke","stylers":[{"color":"#1a1a2e"}]},
    {"featureType":"road","elementType":"geometry","stylers":[{"color":"#2a2a3e"}]},
    {"featureType":"water","elementType":"geometry","stylers":[{"color":"#0d0d1f"}]},
    {"featureType":"poi","stylers":[{"visibility":"off"}]}
  ]''';
}
