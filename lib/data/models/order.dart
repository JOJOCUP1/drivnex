import 'package:freezed_annotation/freezed_annotation.dart';

part 'order.freezed.dart';
part 'order.g.dart';

enum OrderStatus {
  @JsonValue('pending') pending,
  @JsonValue('accepted') accepted,
  @JsonValue('picked_up') pickedUp,
  @JsonValue('in_transit') inTransit,
  @JsonValue('delivered') delivered,
  @JsonValue('cancelled') cancelled,
  @JsonValue('failed') failed,
}

enum ServiceType {
  @JsonValue('courier') courier,
  @JsonValue('taxi') taxi,
  @JsonValue('multi_drop') multiDrop,
}

enum PartnerName {
  @JsonValue('glovo') glovo,
  @JsonValue('bolt_courier') boltCourier,
  @JsonValue('bolt_taxi') boltTaxi,
  @JsonValue('wolt') wolt,
  @JsonValue('uber') uber,
  @JsonValue('instabox') instabox,
}

@freezed
class Order with _$Order {
  const factory Order({
    required String id,
    @JsonKey(name: 'driver_id') String? driverId,
    required PartnerName partner,
    @JsonKey(name: 'external_order_id') required String externalOrderId,
    @JsonKey(name: 'service_type') required ServiceType serviceType,
    required OrderStatus status,
    @JsonKey(name: 'pickup_address') required String pickupAddress,
    @JsonKey(name: 'pickup_lat') required double pickupLat,
    @JsonKey(name: 'pickup_lng') required double pickupLng,
    @JsonKey(name: 'pickup_instructions') String? pickupInstructions,
    @JsonKey(name: 'dropoff_address') required String dropoffAddress,
    @JsonKey(name: 'dropoff_lat') required double dropoffLat,
    @JsonKey(name: 'dropoff_lng') required double dropoffLng,
    @JsonKey(name: 'dropoff_instructions') String? dropoffInstructions,
    @JsonKey(name: 'base_pay') required double basePay,
    @Default(0) double tip,
    @JsonKey(name: 'surge_multiplier') @Default(1.0) double surgeMultiplier,
    @JsonKey(name: 'total_pay') double? totalPay,
    @JsonKey(name: 'distance_km') double? distanceKm,
    @JsonKey(name: 'estimated_minutes') int? estimatedMinutes,
    @JsonKey(name: 'batch_id') String? batchId,
    @JsonKey(name: 'batch_sequence') int? batchSequence,
    @JsonKey(name: 'accepted_at') DateTime? acceptedAt,
    @JsonKey(name: 'picked_up_at') DateTime? pickedUpAt,
    @JsonKey(name: 'delivered_at') DateTime? deliveredAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  const Order._();

  double get computedTotalPay => totalPay ?? (basePay + tip) * surgeMultiplier;
  bool get isMultiDrop => serviceType == ServiceType.multiDrop;
  bool get canAccept => status == OrderStatus.pending && driverId == null;
}
