// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Order _$OrderFromJson(Map<String, dynamic> json) {
  return _Order.fromJson(json);
}

/// @nodoc
mixin _$Order {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_id')
  String? get driverId => throw _privateConstructorUsedError;
  PartnerName get partner => throw _privateConstructorUsedError;
  @JsonKey(name: 'external_order_id')
  String get externalOrderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_type')
  ServiceType get serviceType => throw _privateConstructorUsedError;
  OrderStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_address')
  String get pickupAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_lat')
  double get pickupLat => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_lng')
  double get pickupLng => throw _privateConstructorUsedError;
  @JsonKey(name: 'pickup_instructions')
  String? get pickupInstructions => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_address')
  String get dropoffAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_lat')
  double get dropoffLat => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_lng')
  double get dropoffLng => throw _privateConstructorUsedError;
  @JsonKey(name: 'dropoff_instructions')
  String? get dropoffInstructions => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_pay')
  double get basePay => throw _privateConstructorUsedError;
  double get tip => throw _privateConstructorUsedError;
  @JsonKey(name: 'surge_multiplier')
  double get surgeMultiplier => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_pay')
  double? get totalPay => throw _privateConstructorUsedError;
  @JsonKey(name: 'distance_km')
  double? get distanceKm => throw _privateConstructorUsedError;
  @JsonKey(name: 'estimated_minutes')
  int? get estimatedMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'batch_id')
  String? get batchId => throw _privateConstructorUsedError;
  @JsonKey(name: 'batch_sequence')
  int? get batchSequence => throw _privateConstructorUsedError;
  @JsonKey(name: 'accepted_at')
  DateTime? get acceptedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'picked_up_at')
  DateTime? get pickedUpAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'delivered_at')
  DateTime? get deliveredAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderCopyWith<Order> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderCopyWith<$Res> {
  factory $OrderCopyWith(Order value, $Res Function(Order) then) =
      _$OrderCopyWithImpl<$Res, Order>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'driver_id') String? driverId,
      PartnerName partner,
      @JsonKey(name: 'external_order_id') String externalOrderId,
      @JsonKey(name: 'service_type') ServiceType serviceType,
      OrderStatus status,
      @JsonKey(name: 'pickup_address') String pickupAddress,
      @JsonKey(name: 'pickup_lat') double pickupLat,
      @JsonKey(name: 'pickup_lng') double pickupLng,
      @JsonKey(name: 'pickup_instructions') String? pickupInstructions,
      @JsonKey(name: 'dropoff_address') String dropoffAddress,
      @JsonKey(name: 'dropoff_lat') double dropoffLat,
      @JsonKey(name: 'dropoff_lng') double dropoffLng,
      @JsonKey(name: 'dropoff_instructions') String? dropoffInstructions,
      @JsonKey(name: 'base_pay') double basePay,
      double tip,
      @JsonKey(name: 'surge_multiplier') double surgeMultiplier,
      @JsonKey(name: 'total_pay') double? totalPay,
      @JsonKey(name: 'distance_km') double? distanceKm,
      @JsonKey(name: 'estimated_minutes') int? estimatedMinutes,
      @JsonKey(name: 'batch_id') String? batchId,
      @JsonKey(name: 'batch_sequence') int? batchSequence,
      @JsonKey(name: 'accepted_at') DateTime? acceptedAt,
      @JsonKey(name: 'picked_up_at') DateTime? pickedUpAt,
      @JsonKey(name: 'delivered_at') DateTime? deliveredAt,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$OrderCopyWithImpl<$Res, $Val extends Order>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = freezed,
    Object? partner = null,
    Object? externalOrderId = null,
    Object? serviceType = null,
    Object? status = null,
    Object? pickupAddress = null,
    Object? pickupLat = null,
    Object? pickupLng = null,
    Object? pickupInstructions = freezed,
    Object? dropoffAddress = null,
    Object? dropoffLat = null,
    Object? dropoffLng = null,
    Object? dropoffInstructions = freezed,
    Object? basePay = null,
    Object? tip = null,
    Object? surgeMultiplier = null,
    Object? totalPay = freezed,
    Object? distanceKm = freezed,
    Object? estimatedMinutes = freezed,
    Object? batchId = freezed,
    Object? batchSequence = freezed,
    Object? acceptedAt = freezed,
    Object? pickedUpAt = freezed,
    Object? deliveredAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      partner: null == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as PartnerName,
      externalOrderId: null == externalOrderId
          ? _value.externalOrderId
          : externalOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as ServiceType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderStatus,
      pickupAddress: null == pickupAddress
          ? _value.pickupAddress
          : pickupAddress // ignore: cast_nullable_to_non_nullable
              as String,
      pickupLat: null == pickupLat
          ? _value.pickupLat
          : pickupLat // ignore: cast_nullable_to_non_nullable
              as double,
      pickupLng: null == pickupLng
          ? _value.pickupLng
          : pickupLng // ignore: cast_nullable_to_non_nullable
              as double,
      pickupInstructions: freezed == pickupInstructions
          ? _value.pickupInstructions
          : pickupInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      dropoffAddress: null == dropoffAddress
          ? _value.dropoffAddress
          : dropoffAddress // ignore: cast_nullable_to_non_nullable
              as String,
      dropoffLat: null == dropoffLat
          ? _value.dropoffLat
          : dropoffLat // ignore: cast_nullable_to_non_nullable
              as double,
      dropoffLng: null == dropoffLng
          ? _value.dropoffLng
          : dropoffLng // ignore: cast_nullable_to_non_nullable
              as double,
      dropoffInstructions: freezed == dropoffInstructions
          ? _value.dropoffInstructions
          : dropoffInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      basePay: null == basePay
          ? _value.basePay
          : basePay // ignore: cast_nullable_to_non_nullable
              as double,
      tip: null == tip
          ? _value.tip
          : tip // ignore: cast_nullable_to_non_nullable
              as double,
      surgeMultiplier: null == surgeMultiplier
          ? _value.surgeMultiplier
          : surgeMultiplier // ignore: cast_nullable_to_non_nullable
              as double,
      totalPay: freezed == totalPay
          ? _value.totalPay
          : totalPay // ignore: cast_nullable_to_non_nullable
              as double?,
      distanceKm: freezed == distanceKm
          ? _value.distanceKm
          : distanceKm // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedMinutes: freezed == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      batchId: freezed == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String?,
      batchSequence: freezed == batchSequence
          ? _value.batchSequence
          : batchSequence // ignore: cast_nullable_to_non_nullable
              as int?,
      acceptedAt: freezed == acceptedAt
          ? _value.acceptedAt
          : acceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pickedUpAt: freezed == pickedUpAt
          ? _value.pickedUpAt
          : pickedUpAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deliveredAt: freezed == deliveredAt
          ? _value.deliveredAt
          : deliveredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderImplCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$$OrderImplCopyWith(
          _$OrderImpl value, $Res Function(_$OrderImpl) then) =
      __$$OrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'driver_id') String? driverId,
      PartnerName partner,
      @JsonKey(name: 'external_order_id') String externalOrderId,
      @JsonKey(name: 'service_type') ServiceType serviceType,
      OrderStatus status,
      @JsonKey(name: 'pickup_address') String pickupAddress,
      @JsonKey(name: 'pickup_lat') double pickupLat,
      @JsonKey(name: 'pickup_lng') double pickupLng,
      @JsonKey(name: 'pickup_instructions') String? pickupInstructions,
      @JsonKey(name: 'dropoff_address') String dropoffAddress,
      @JsonKey(name: 'dropoff_lat') double dropoffLat,
      @JsonKey(name: 'dropoff_lng') double dropoffLng,
      @JsonKey(name: 'dropoff_instructions') String? dropoffInstructions,
      @JsonKey(name: 'base_pay') double basePay,
      double tip,
      @JsonKey(name: 'surge_multiplier') double surgeMultiplier,
      @JsonKey(name: 'total_pay') double? totalPay,
      @JsonKey(name: 'distance_km') double? distanceKm,
      @JsonKey(name: 'estimated_minutes') int? estimatedMinutes,
      @JsonKey(name: 'batch_id') String? batchId,
      @JsonKey(name: 'batch_sequence') int? batchSequence,
      @JsonKey(name: 'accepted_at') DateTime? acceptedAt,
      @JsonKey(name: 'picked_up_at') DateTime? pickedUpAt,
      @JsonKey(name: 'delivered_at') DateTime? deliveredAt,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$OrderImplCopyWithImpl<$Res>
    extends _$OrderCopyWithImpl<$Res, _$OrderImpl>
    implements _$$OrderImplCopyWith<$Res> {
  __$$OrderImplCopyWithImpl(
      _$OrderImpl _value, $Res Function(_$OrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = freezed,
    Object? partner = null,
    Object? externalOrderId = null,
    Object? serviceType = null,
    Object? status = null,
    Object? pickupAddress = null,
    Object? pickupLat = null,
    Object? pickupLng = null,
    Object? pickupInstructions = freezed,
    Object? dropoffAddress = null,
    Object? dropoffLat = null,
    Object? dropoffLng = null,
    Object? dropoffInstructions = freezed,
    Object? basePay = null,
    Object? tip = null,
    Object? surgeMultiplier = null,
    Object? totalPay = freezed,
    Object? distanceKm = freezed,
    Object? estimatedMinutes = freezed,
    Object? batchId = freezed,
    Object? batchSequence = freezed,
    Object? acceptedAt = freezed,
    Object? pickedUpAt = freezed,
    Object? deliveredAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$OrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      partner: null == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as PartnerName,
      externalOrderId: null == externalOrderId
          ? _value.externalOrderId
          : externalOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as ServiceType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderStatus,
      pickupAddress: null == pickupAddress
          ? _value.pickupAddress
          : pickupAddress // ignore: cast_nullable_to_non_nullable
              as String,
      pickupLat: null == pickupLat
          ? _value.pickupLat
          : pickupLat // ignore: cast_nullable_to_non_nullable
              as double,
      pickupLng: null == pickupLng
          ? _value.pickupLng
          : pickupLng // ignore: cast_nullable_to_non_nullable
              as double,
      pickupInstructions: freezed == pickupInstructions
          ? _value.pickupInstructions
          : pickupInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      dropoffAddress: null == dropoffAddress
          ? _value.dropoffAddress
          : dropoffAddress // ignore: cast_nullable_to_non_nullable
              as String,
      dropoffLat: null == dropoffLat
          ? _value.dropoffLat
          : dropoffLat // ignore: cast_nullable_to_non_nullable
              as double,
      dropoffLng: null == dropoffLng
          ? _value.dropoffLng
          : dropoffLng // ignore: cast_nullable_to_non_nullable
              as double,
      dropoffInstructions: freezed == dropoffInstructions
          ? _value.dropoffInstructions
          : dropoffInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      basePay: null == basePay
          ? _value.basePay
          : basePay // ignore: cast_nullable_to_non_nullable
              as double,
      tip: null == tip
          ? _value.tip
          : tip // ignore: cast_nullable_to_non_nullable
              as double,
      surgeMultiplier: null == surgeMultiplier
          ? _value.surgeMultiplier
          : surgeMultiplier // ignore: cast_nullable_to_non_nullable
              as double,
      totalPay: freezed == totalPay
          ? _value.totalPay
          : totalPay // ignore: cast_nullable_to_non_nullable
              as double?,
      distanceKm: freezed == distanceKm
          ? _value.distanceKm
          : distanceKm // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedMinutes: freezed == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      batchId: freezed == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String?,
      batchSequence: freezed == batchSequence
          ? _value.batchSequence
          : batchSequence // ignore: cast_nullable_to_non_nullable
              as int?,
      acceptedAt: freezed == acceptedAt
          ? _value.acceptedAt
          : acceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pickedUpAt: freezed == pickedUpAt
          ? _value.pickedUpAt
          : pickedUpAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deliveredAt: freezed == deliveredAt
          ? _value.deliveredAt
          : deliveredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderImpl extends _Order {
  const _$OrderImpl(
      {required this.id,
      @JsonKey(name: 'driver_id') this.driverId,
      required this.partner,
      @JsonKey(name: 'external_order_id') required this.externalOrderId,
      @JsonKey(name: 'service_type') required this.serviceType,
      required this.status,
      @JsonKey(name: 'pickup_address') required this.pickupAddress,
      @JsonKey(name: 'pickup_lat') required this.pickupLat,
      @JsonKey(name: 'pickup_lng') required this.pickupLng,
      @JsonKey(name: 'pickup_instructions') this.pickupInstructions,
      @JsonKey(name: 'dropoff_address') required this.dropoffAddress,
      @JsonKey(name: 'dropoff_lat') required this.dropoffLat,
      @JsonKey(name: 'dropoff_lng') required this.dropoffLng,
      @JsonKey(name: 'dropoff_instructions') this.dropoffInstructions,
      @JsonKey(name: 'base_pay') required this.basePay,
      this.tip = 0,
      @JsonKey(name: 'surge_multiplier') this.surgeMultiplier = 1.0,
      @JsonKey(name: 'total_pay') this.totalPay,
      @JsonKey(name: 'distance_km') this.distanceKm,
      @JsonKey(name: 'estimated_minutes') this.estimatedMinutes,
      @JsonKey(name: 'batch_id') this.batchId,
      @JsonKey(name: 'batch_sequence') this.batchSequence,
      @JsonKey(name: 'accepted_at') this.acceptedAt,
      @JsonKey(name: 'picked_up_at') this.pickedUpAt,
      @JsonKey(name: 'delivered_at') this.deliveredAt,
      @JsonKey(name: 'created_at') this.createdAt})
      : super._();

  factory _$OrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'driver_id')
  final String? driverId;
  @override
  final PartnerName partner;
  @override
  @JsonKey(name: 'external_order_id')
  final String externalOrderId;
  @override
  @JsonKey(name: 'service_type')
  final ServiceType serviceType;
  @override
  final OrderStatus status;
  @override
  @JsonKey(name: 'pickup_address')
  final String pickupAddress;
  @override
  @JsonKey(name: 'pickup_lat')
  final double pickupLat;
  @override
  @JsonKey(name: 'pickup_lng')
  final double pickupLng;
  @override
  @JsonKey(name: 'pickup_instructions')
  final String? pickupInstructions;
  @override
  @JsonKey(name: 'dropoff_address')
  final String dropoffAddress;
  @override
  @JsonKey(name: 'dropoff_lat')
  final double dropoffLat;
  @override
  @JsonKey(name: 'dropoff_lng')
  final double dropoffLng;
  @override
  @JsonKey(name: 'dropoff_instructions')
  final String? dropoffInstructions;
  @override
  @JsonKey(name: 'base_pay')
  final double basePay;
  @override
  @JsonKey()
  final double tip;
  @override
  @JsonKey(name: 'surge_multiplier')
  final double surgeMultiplier;
  @override
  @JsonKey(name: 'total_pay')
  final double? totalPay;
  @override
  @JsonKey(name: 'distance_km')
  final double? distanceKm;
  @override
  @JsonKey(name: 'estimated_minutes')
  final int? estimatedMinutes;
  @override
  @JsonKey(name: 'batch_id')
  final String? batchId;
  @override
  @JsonKey(name: 'batch_sequence')
  final int? batchSequence;
  @override
  @JsonKey(name: 'accepted_at')
  final DateTime? acceptedAt;
  @override
  @JsonKey(name: 'picked_up_at')
  final DateTime? pickedUpAt;
  @override
  @JsonKey(name: 'delivered_at')
  final DateTime? deliveredAt;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Order(id: $id, driverId: $driverId, partner: $partner, externalOrderId: $externalOrderId, serviceType: $serviceType, status: $status, pickupAddress: $pickupAddress, pickupLat: $pickupLat, pickupLng: $pickupLng, pickupInstructions: $pickupInstructions, dropoffAddress: $dropoffAddress, dropoffLat: $dropoffLat, dropoffLng: $dropoffLng, dropoffInstructions: $dropoffInstructions, basePay: $basePay, tip: $tip, surgeMultiplier: $surgeMultiplier, totalPay: $totalPay, distanceKm: $distanceKm, estimatedMinutes: $estimatedMinutes, batchId: $batchId, batchSequence: $batchSequence, acceptedAt: $acceptedAt, pickedUpAt: $pickedUpAt, deliveredAt: $deliveredAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.partner, partner) || other.partner == partner) &&
            (identical(other.externalOrderId, externalOrderId) ||
                other.externalOrderId == externalOrderId) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pickupAddress, pickupAddress) ||
                other.pickupAddress == pickupAddress) &&
            (identical(other.pickupLat, pickupLat) ||
                other.pickupLat == pickupLat) &&
            (identical(other.pickupLng, pickupLng) ||
                other.pickupLng == pickupLng) &&
            (identical(other.pickupInstructions, pickupInstructions) ||
                other.pickupInstructions == pickupInstructions) &&
            (identical(other.dropoffAddress, dropoffAddress) ||
                other.dropoffAddress == dropoffAddress) &&
            (identical(other.dropoffLat, dropoffLat) ||
                other.dropoffLat == dropoffLat) &&
            (identical(other.dropoffLng, dropoffLng) ||
                other.dropoffLng == dropoffLng) &&
            (identical(other.dropoffInstructions, dropoffInstructions) ||
                other.dropoffInstructions == dropoffInstructions) &&
            (identical(other.basePay, basePay) || other.basePay == basePay) &&
            (identical(other.tip, tip) || other.tip == tip) &&
            (identical(other.surgeMultiplier, surgeMultiplier) ||
                other.surgeMultiplier == surgeMultiplier) &&
            (identical(other.totalPay, totalPay) ||
                other.totalPay == totalPay) &&
            (identical(other.distanceKm, distanceKm) ||
                other.distanceKm == distanceKm) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            (identical(other.batchSequence, batchSequence) ||
                other.batchSequence == batchSequence) &&
            (identical(other.acceptedAt, acceptedAt) ||
                other.acceptedAt == acceptedAt) &&
            (identical(other.pickedUpAt, pickedUpAt) ||
                other.pickedUpAt == pickedUpAt) &&
            (identical(other.deliveredAt, deliveredAt) ||
                other.deliveredAt == deliveredAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        driverId,
        partner,
        externalOrderId,
        serviceType,
        status,
        pickupAddress,
        pickupLat,
        pickupLng,
        pickupInstructions,
        dropoffAddress,
        dropoffLat,
        dropoffLng,
        dropoffInstructions,
        basePay,
        tip,
        surgeMultiplier,
        totalPay,
        distanceKm,
        estimatedMinutes,
        batchId,
        batchSequence,
        acceptedAt,
        pickedUpAt,
        deliveredAt,
        createdAt
      ]);

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      __$$OrderImplCopyWithImpl<_$OrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderImplToJson(
      this,
    );
  }
}

abstract class _Order extends Order {
  const factory _Order(
      {required final String id,
      @JsonKey(name: 'driver_id') final String? driverId,
      required final PartnerName partner,
      @JsonKey(name: 'external_order_id') required final String externalOrderId,
      @JsonKey(name: 'service_type') required final ServiceType serviceType,
      required final OrderStatus status,
      @JsonKey(name: 'pickup_address') required final String pickupAddress,
      @JsonKey(name: 'pickup_lat') required final double pickupLat,
      @JsonKey(name: 'pickup_lng') required final double pickupLng,
      @JsonKey(name: 'pickup_instructions') final String? pickupInstructions,
      @JsonKey(name: 'dropoff_address') required final String dropoffAddress,
      @JsonKey(name: 'dropoff_lat') required final double dropoffLat,
      @JsonKey(name: 'dropoff_lng') required final double dropoffLng,
      @JsonKey(name: 'dropoff_instructions') final String? dropoffInstructions,
      @JsonKey(name: 'base_pay') required final double basePay,
      final double tip,
      @JsonKey(name: 'surge_multiplier') final double surgeMultiplier,
      @JsonKey(name: 'total_pay') final double? totalPay,
      @JsonKey(name: 'distance_km') final double? distanceKm,
      @JsonKey(name: 'estimated_minutes') final int? estimatedMinutes,
      @JsonKey(name: 'batch_id') final String? batchId,
      @JsonKey(name: 'batch_sequence') final int? batchSequence,
      @JsonKey(name: 'accepted_at') final DateTime? acceptedAt,
      @JsonKey(name: 'picked_up_at') final DateTime? pickedUpAt,
      @JsonKey(name: 'delivered_at') final DateTime? deliveredAt,
      @JsonKey(name: 'created_at') final DateTime? createdAt}) = _$OrderImpl;
  const _Order._() : super._();

  factory _Order.fromJson(Map<String, dynamic> json) = _$OrderImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'driver_id')
  String? get driverId;
  @override
  PartnerName get partner;
  @override
  @JsonKey(name: 'external_order_id')
  String get externalOrderId;
  @override
  @JsonKey(name: 'service_type')
  ServiceType get serviceType;
  @override
  OrderStatus get status;
  @override
  @JsonKey(name: 'pickup_address')
  String get pickupAddress;
  @override
  @JsonKey(name: 'pickup_lat')
  double get pickupLat;
  @override
  @JsonKey(name: 'pickup_lng')
  double get pickupLng;
  @override
  @JsonKey(name: 'pickup_instructions')
  String? get pickupInstructions;
  @override
  @JsonKey(name: 'dropoff_address')
  String get dropoffAddress;
  @override
  @JsonKey(name: 'dropoff_lat')
  double get dropoffLat;
  @override
  @JsonKey(name: 'dropoff_lng')
  double get dropoffLng;
  @override
  @JsonKey(name: 'dropoff_instructions')
  String? get dropoffInstructions;
  @override
  @JsonKey(name: 'base_pay')
  double get basePay;
  @override
  double get tip;
  @override
  @JsonKey(name: 'surge_multiplier')
  double get surgeMultiplier;
  @override
  @JsonKey(name: 'total_pay')
  double? get totalPay;
  @override
  @JsonKey(name: 'distance_km')
  double? get distanceKm;
  @override
  @JsonKey(name: 'estimated_minutes')
  int? get estimatedMinutes;
  @override
  @JsonKey(name: 'batch_id')
  String? get batchId;
  @override
  @JsonKey(name: 'batch_sequence')
  int? get batchSequence;
  @override
  @JsonKey(name: 'accepted_at')
  DateTime? get acceptedAt;
  @override
  @JsonKey(name: 'picked_up_at')
  DateTime? get pickedUpAt;
  @override
  @JsonKey(name: 'delivered_at')
  DateTime? get deliveredAt;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
