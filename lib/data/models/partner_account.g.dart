// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partner_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartnerAccountImpl _$$PartnerAccountImplFromJson(Map<String, dynamic> json) =>
    _$PartnerAccountImpl(
      id: json['id'] as String,
      driverId: json['driver_id'] as String,
      partner: $enumDecode(_$PartnerNameEnumMap, json['partner']),
      externalDriverId: json['external_driver_id'] as String,
      isActive: json['is_active'] as bool? ?? true,
      tokenExpiresAt: json['token_expires_at'] == null
          ? null
          : DateTime.parse(json['token_expires_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$PartnerAccountImplToJson(
        _$PartnerAccountImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'driver_id': instance.driverId,
      'partner': _$PartnerNameEnumMap[instance.partner]!,
      'external_driver_id': instance.externalDriverId,
      'is_active': instance.isActive,
      'token_expires_at': instance.tokenExpiresAt?.toIso8601String(),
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
