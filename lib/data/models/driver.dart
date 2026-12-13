import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver.freezed.dart';
part 'driver.g.dart';

enum VehicleType {
  @JsonValue('bicycle') bicycle,
  @JsonValue('scooter') scooter,
  @JsonValue('car') car,
  @JsonValue('van') van,
}

@freezed
class Driver with _$Driver {
  const factory Driver({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'full_name') required String fullName,
    required String phone,
    required String email,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'vehicle_type') required VehicleType vehicleType,
    @JsonKey(name: 'vehicle_plate') String? vehiclePlate,
    @JsonKey(name: 'is_online') @Default(false) bool isOnline,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @Default(5.0) double rating,
    @JsonKey(name: 'total_deliveries') @Default(0) int totalDeliveries,
    @JsonKey(name: 'total_earnings') @Default(0.0) double totalEarnings,
    @JsonKey(name: 'stripe_account_id') String? stripeAccountId,
    @JsonKey(name: 'fcm_token') String? fcmToken,
    @JsonKey(name: 'last_seen_at') DateTime? lastSeenAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Driver;

  factory Driver.fromJson(Map<String, dynamic> json) => _$DriverFromJson(json);
}
