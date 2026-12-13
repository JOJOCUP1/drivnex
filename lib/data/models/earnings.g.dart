// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earnings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EarningImpl _$$EarningImplFromJson(Map<String, dynamic> json) =>
    _$EarningImpl(
      id: json['id'] as String,
      driverId: json['driver_id'] as String,
      orderId: json['order_id'] as String?,
      partner: $enumDecodeNullable(_$PartnerNameEnumMap, json['partner']),
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] as String,
      payoutStatus:
          $enumDecodeNullable(_$PayoutStatusEnumMap, json['payout_status']) ??
              PayoutStatus.pending,
      stripeTransferId: json['stripe_transfer_id'] as String?,
      periodStart: json['period_start'] == null
          ? null
          : DateTime.parse(json['period_start'] as String),
      periodEnd: json['period_end'] == null
          ? null
          : DateTime.parse(json['period_end'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$EarningImplToJson(_$EarningImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'driver_id': instance.driverId,
      'order_id': instance.orderId,
      'partner': _$PartnerNameEnumMap[instance.partner],
      'amount': instance.amount,
      'type': instance.type,
      'payout_status': _$PayoutStatusEnumMap[instance.payoutStatus]!,
      'stripe_transfer_id': instance.stripeTransferId,
      'period_start': instance.periodStart?.toIso8601String(),
      'period_end': instance.periodEnd?.toIso8601String(),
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

const _$PayoutStatusEnumMap = {
  PayoutStatus.pending: 'pending',
  PayoutStatus.processing: 'processing',
  PayoutStatus.completed: 'completed',
  PayoutStatus.failed: 'failed',
};
