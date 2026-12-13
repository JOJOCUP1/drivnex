// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'earnings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Earning _$EarningFromJson(Map<String, dynamic> json) {
  return _Earning.fromJson(json);
}

/// @nodoc
mixin _$Earning {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_id')
  String get driverId => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String? get orderId => throw _privateConstructorUsedError;
  PartnerName? get partner => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // 'delivery', 'tip', 'bonus', 'adjustment'
  @JsonKey(name: 'payout_status')
  PayoutStatus get payoutStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'stripe_transfer_id')
  String? get stripeTransferId => throw _privateConstructorUsedError;
  @JsonKey(name: 'period_start')
  DateTime? get periodStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'period_end')
  DateTime? get periodEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Earning to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Earning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EarningCopyWith<Earning> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EarningCopyWith<$Res> {
  factory $EarningCopyWith(Earning value, $Res Function(Earning) then) =
      _$EarningCopyWithImpl<$Res, Earning>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'driver_id') String driverId,
      @JsonKey(name: 'order_id') String? orderId,
      PartnerName? partner,
      double amount,
      String type,
      @JsonKey(name: 'payout_status') PayoutStatus payoutStatus,
      @JsonKey(name: 'stripe_transfer_id') String? stripeTransferId,
      @JsonKey(name: 'period_start') DateTime? periodStart,
      @JsonKey(name: 'period_end') DateTime? periodEnd,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$EarningCopyWithImpl<$Res, $Val extends Earning>
    implements $EarningCopyWith<$Res> {
  _$EarningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Earning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? orderId = freezed,
    Object? partner = freezed,
    Object? amount = null,
    Object? type = null,
    Object? payoutStatus = null,
    Object? stripeTransferId = freezed,
    Object? periodStart = freezed,
    Object? periodEnd = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      partner: freezed == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as PartnerName?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      payoutStatus: null == payoutStatus
          ? _value.payoutStatus
          : payoutStatus // ignore: cast_nullable_to_non_nullable
              as PayoutStatus,
      stripeTransferId: freezed == stripeTransferId
          ? _value.stripeTransferId
          : stripeTransferId // ignore: cast_nullable_to_non_nullable
              as String?,
      periodStart: freezed == periodStart
          ? _value.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      periodEnd: freezed == periodEnd
          ? _value.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EarningImplCopyWith<$Res> implements $EarningCopyWith<$Res> {
  factory _$$EarningImplCopyWith(
          _$EarningImpl value, $Res Function(_$EarningImpl) then) =
      __$$EarningImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'driver_id') String driverId,
      @JsonKey(name: 'order_id') String? orderId,
      PartnerName? partner,
      double amount,
      String type,
      @JsonKey(name: 'payout_status') PayoutStatus payoutStatus,
      @JsonKey(name: 'stripe_transfer_id') String? stripeTransferId,
      @JsonKey(name: 'period_start') DateTime? periodStart,
      @JsonKey(name: 'period_end') DateTime? periodEnd,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$EarningImplCopyWithImpl<$Res>
    extends _$EarningCopyWithImpl<$Res, _$EarningImpl>
    implements _$$EarningImplCopyWith<$Res> {
  __$$EarningImplCopyWithImpl(
      _$EarningImpl _value, $Res Function(_$EarningImpl) _then)
      : super(_value, _then);

  /// Create a copy of Earning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? orderId = freezed,
    Object? partner = freezed,
    Object? amount = null,
    Object? type = null,
    Object? payoutStatus = null,
    Object? stripeTransferId = freezed,
    Object? periodStart = freezed,
    Object? periodEnd = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$EarningImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: freezed == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String?,
      partner: freezed == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as PartnerName?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      payoutStatus: null == payoutStatus
          ? _value.payoutStatus
          : payoutStatus // ignore: cast_nullable_to_non_nullable
              as PayoutStatus,
      stripeTransferId: freezed == stripeTransferId
          ? _value.stripeTransferId
          : stripeTransferId // ignore: cast_nullable_to_non_nullable
              as String?,
      periodStart: freezed == periodStart
          ? _value.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      periodEnd: freezed == periodEnd
          ? _value.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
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
class _$EarningImpl implements _Earning {
  const _$EarningImpl(
      {required this.id,
      @JsonKey(name: 'driver_id') required this.driverId,
      @JsonKey(name: 'order_id') this.orderId,
      this.partner,
      required this.amount,
      required this.type,
      @JsonKey(name: 'payout_status') this.payoutStatus = PayoutStatus.pending,
      @JsonKey(name: 'stripe_transfer_id') this.stripeTransferId,
      @JsonKey(name: 'period_start') this.periodStart,
      @JsonKey(name: 'period_end') this.periodEnd,
      @JsonKey(name: 'created_at') this.createdAt});

  factory _$EarningImpl.fromJson(Map<String, dynamic> json) =>
      _$$EarningImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'driver_id')
  final String driverId;
  @override
  @JsonKey(name: 'order_id')
  final String? orderId;
  @override
  final PartnerName? partner;
  @override
  final double amount;
  @override
  final String type;
// 'delivery', 'tip', 'bonus', 'adjustment'
  @override
  @JsonKey(name: 'payout_status')
  final PayoutStatus payoutStatus;
  @override
  @JsonKey(name: 'stripe_transfer_id')
  final String? stripeTransferId;
  @override
  @JsonKey(name: 'period_start')
  final DateTime? periodStart;
  @override
  @JsonKey(name: 'period_end')
  final DateTime? periodEnd;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Earning(id: $id, driverId: $driverId, orderId: $orderId, partner: $partner, amount: $amount, type: $type, payoutStatus: $payoutStatus, stripeTransferId: $stripeTransferId, periodStart: $periodStart, periodEnd: $periodEnd, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EarningImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.partner, partner) || other.partner == partner) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.payoutStatus, payoutStatus) ||
                other.payoutStatus == payoutStatus) &&
            (identical(other.stripeTransferId, stripeTransferId) ||
                other.stripeTransferId == stripeTransferId) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      driverId,
      orderId,
      partner,
      amount,
      type,
      payoutStatus,
      stripeTransferId,
      periodStart,
      periodEnd,
      createdAt);

  /// Create a copy of Earning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EarningImplCopyWith<_$EarningImpl> get copyWith =>
      __$$EarningImplCopyWithImpl<_$EarningImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EarningImplToJson(
      this,
    );
  }
}

abstract class _Earning implements Earning {
  const factory _Earning(
      {required final String id,
      @JsonKey(name: 'driver_id') required final String driverId,
      @JsonKey(name: 'order_id') final String? orderId,
      final PartnerName? partner,
      required final double amount,
      required final String type,
      @JsonKey(name: 'payout_status') final PayoutStatus payoutStatus,
      @JsonKey(name: 'stripe_transfer_id') final String? stripeTransferId,
      @JsonKey(name: 'period_start') final DateTime? periodStart,
      @JsonKey(name: 'period_end') final DateTime? periodEnd,
      @JsonKey(name: 'created_at') final DateTime? createdAt}) = _$EarningImpl;

  factory _Earning.fromJson(Map<String, dynamic> json) = _$EarningImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'driver_id')
  String get driverId;
  @override
  @JsonKey(name: 'order_id')
  String? get orderId;
  @override
  PartnerName? get partner;
  @override
  double get amount;
  @override
  String get type; // 'delivery', 'tip', 'bonus', 'adjustment'
  @override
  @JsonKey(name: 'payout_status')
  PayoutStatus get payoutStatus;
  @override
  @JsonKey(name: 'stripe_transfer_id')
  String? get stripeTransferId;
  @override
  @JsonKey(name: 'period_start')
  DateTime? get periodStart;
  @override
  @JsonKey(name: 'period_end')
  DateTime? get periodEnd;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of Earning
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EarningImplCopyWith<_$EarningImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
