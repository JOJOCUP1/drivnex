// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderImpl _$$OrderImplFromJson(Map<String, dynamic> json) => _$OrderImpl(
      id: json['id'] as String,
      driverId: json['driver_id'] as String?,
      partner: $enumDecode(_$PartnerNameEnumMap, json['partner']),
      externalOrderId: json['external_order_id'] as String,
      serviceType: $enumDecode(_$ServiceTypeEnumMap, json['service_type']),
      status: $enumDecode(_$OrderStatusEnumMap, json['status']),
      pickupAddress: json['pickup_address'] as String,
      pickupLat: (json['pickup_lat'] as num).toDouble(),
      pickupLng: (json['pickup_lng'] as num).toDouble(),
      pickupInstructions: json['pickup_instructions'] as String?,
      dropoffAddress: json['dropoff_address'] as String,
      dropoffLat: (json['dropoff_lat'] as num).toDouble(),
      dropoffLng: (json['dropoff_lng'] as num).toDouble(),
      dropoffInstructions: json['dropoff_instructions'] as String?,
      basePay: (json['base_pay'] as num).toDouble(),
      tip: (json['tip'] as num?)?.toDouble() ?? 0,
      surgeMultiplier: (json['surge_multiplier'] as num?)?.toDouble() ?? 1.0,
      totalPay: (json['total_pay'] as num?)?.toDouble(),
      distanceKm: (json['distance_km'] as num?)?.toDouble(),
      estimatedMinutes: (json['estimated_minutes'] as num?)?.toInt(),
      batchId: json['batch_id'] as String?,
      batchSequence: (json['batch_sequence'] as num?)?.toInt(),
      acceptedAt: json['accepted_at'] == null
          ? null
          : DateTime.parse(json['accepted_at'] as String),
      pickedUpAt: json['picked_up_at'] == null
          ? null
          : DateTime.parse(json['picked_up_at'] as String),
      deliveredAt: json['delivered_at'] == null
          ? null
          : DateTime.parse(json['delivered_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$OrderImplToJson(_$OrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'driver_id': instance.driverId,
      'partner': _$PartnerNameEnumMap[instance.partner]!,
      'external_order_id': instance.externalOrderId,
      'service_type': _$ServiceTypeEnumMap[instance.serviceType]!,
      'status': _$OrderStatusEnumMap[instance.status]!,
      'pickup_address': instance.pickupAddress,
      'pickup_lat': instance.pickupLat,
      'pickup_lng': instance.pickupLng,
      'pickup_instructions': instance.pickupInstructions,
      'dropoff_address': instance.dropoffAddress,
      'dropoff_lat': instance.dropoffLat,
      'dropoff_lng': instance.dropoffLng,
      'dropoff_instructions': instance.dropoffInstructions,
      'base_pay': instance.basePay,
      'tip': instance.tip,
      'surge_multiplier': instance.surgeMultiplier,
      'total_pay': instance.totalPay,
      'distance_km': instance.distanceKm,
      'estimated_minutes': instance.estimatedMinutes,
      'batch_id': instance.batchId,
      'batch_sequence': instance.batchSequence,
      'accepted_at': instance.acceptedAt?.toIso8601String(),
      'picked_up_at': instance.pickedUpAt?.toIso8601String(),
      'delivered_at': instance.deliveredAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$PartnerNameEnumMap = {
  PartnerName.glovo: 'glovo',
  PartnerName.boltCourier: 'bolt_courier',
  PartnerName.boltTaxi: 'bolt_taxi',
  PartnerName.wolt: 'wolt',
  PartnerName.uber: 'uber',
  PartnerName.instabox: 'instabox',
};

const _$ServiceTypeEnumMap = {
  ServiceType.courier: 'courier',
  ServiceType.taxi: 'taxi',
  ServiceType.multiDrop: 'multi_drop',
};

const _$OrderStatusEnumMap = {
  OrderStatus.pending: 'pending',
  OrderStatus.accepted: 'accepted',
  OrderStatus.pickedUp: 'picked_up',
  OrderStatus.inTransit: 'in_transit',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
  OrderStatus.failed: 'failed',
};
