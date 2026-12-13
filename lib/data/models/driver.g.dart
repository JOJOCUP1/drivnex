// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DriverImpl _$$DriverImplFromJson(Map<String, dynamic> json) => _$DriverImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      fullName: json['full_name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatar_url'] as String?,
      vehicleType: $enumDecode(_$VehicleTypeEnumMap, json['vehicle_type']),
      vehiclePlate: json['vehicle_plate'] as String?,
      isOnline: json['is_online'] as bool? ?? false,
      isVerified: json['is_verified'] as bool? ?? false,
      rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
      totalDeliveries: (json['total_deliveries'] as num?)?.toInt() ?? 0,
      totalEarnings: (json['total_earnings'] as num?)?.toDouble() ?? 0.0,
      stripeAccountId: json['stripe_account_id'] as String?,
      fcmToken: json['fcm_token'] as String?,
      lastSeenAt: json['last_seen_at'] == null
          ? null
          : DateTime.parse(json['last_seen_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$DriverImplToJson(_$DriverImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'full_name': instance.fullName,
      'phone': instance.phone,
      'email': instance.email,
      'avatar_url': instance.avatarUrl,
      'vehicle_type': _$VehicleTypeEnumMap[instance.vehicleType]!,
      'vehicle_plate': instance.vehiclePlate,
      'is_online': instance.isOnline,
      'is_verified': instance.isVerified,
      'rating': instance.rating,
      'total_deliveries': instance.totalDeliveries,
      'total_earnings': instance.totalEarnings,
      'stripe_account_id': instance.stripeAccountId,
      'fcm_token': instance.fcmToken,
      'last_seen_at': instance.lastSeenAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$VehicleTypeEnumMap = {
  VehicleType.bicycle: 'bicycle',
  VehicleType.scooter: 'scooter',
  VehicleType.car: 'car',
  VehicleType.van: 'van',
};
