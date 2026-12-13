// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'partner_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PartnerAccount _$PartnerAccountFromJson(Map<String, dynamic> json) {
  return _PartnerAccount.fromJson(json);
}

/// @nodoc
mixin _$PartnerAccount {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'driver_id')
  String get driverId => throw _privateConstructorUsedError;
  PartnerName get partner => throw _privateConstructorUsedError;
  @JsonKey(name: 'external_driver_id')
  String get externalDriverId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'token_expires_at')
  DateTime? get tokenExpiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this PartnerAccount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartnerAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartnerAccountCopyWith<PartnerAccount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerAccountCopyWith<$Res> {
  factory $PartnerAccountCopyWith(
          PartnerAccount value, $Res Function(PartnerAccount) then) =
      _$PartnerAccountCopyWithImpl<$Res, PartnerAccount>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'driver_id') String driverId,
      PartnerName partner,
      @JsonKey(name: 'external_driver_id') String externalDriverId,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'token_expires_at') DateTime? tokenExpiresAt,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$PartnerAccountCopyWithImpl<$Res, $Val extends PartnerAccount>
    implements $PartnerAccountCopyWith<$Res> {
  _$PartnerAccountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartnerAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? partner = null,
    Object? externalDriverId = null,
    Object? isActive = null,
    Object? tokenExpiresAt = freezed,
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
      partner: null == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as PartnerName,
      externalDriverId: null == externalDriverId
          ? _value.externalDriverId
          : externalDriverId // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      tokenExpiresAt: freezed == tokenExpiresAt
          ? _value.tokenExpiresAt
          : tokenExpiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PartnerAccountImplCopyWith<$Res>
    implements $PartnerAccountCopyWith<$Res> {
  factory _$$PartnerAccountImplCopyWith(_$PartnerAccountImpl value,
          $Res Function(_$PartnerAccountImpl) then) =
      __$$PartnerAccountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'driver_id') String driverId,
      PartnerName partner,
      @JsonKey(name: 'external_driver_id') String externalDriverId,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'token_expires_at') DateTime? tokenExpiresAt,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$PartnerAccountImplCopyWithImpl<$Res>
    extends _$PartnerAccountCopyWithImpl<$Res, _$PartnerAccountImpl>
    implements _$$PartnerAccountImplCopyWith<$Res> {
  __$$PartnerAccountImplCopyWithImpl(
      _$PartnerAccountImpl _value, $Res Function(_$PartnerAccountImpl) _then)
      : super(_value, _then);

  /// Create a copy of PartnerAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? partner = null,
    Object? externalDriverId = null,
    Object? isActive = null,
    Object? tokenExpiresAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$PartnerAccountImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      partner: null == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as PartnerName,
      externalDriverId: null == externalDriverId
          ? _value.externalDriverId
          : externalDriverId // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      tokenExpiresAt: freezed == tokenExpiresAt
          ? _value.tokenExpiresAt
          : tokenExpiresAt // ignore: cast_nullable_to_non_nullable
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
class _$PartnerAccountImpl extends _PartnerAccount {
  const _$PartnerAccountImpl(
      {required this.id,
      @JsonKey(name: 'driver_id') required this.driverId,
      required this.partner,
      @JsonKey(name: 'external_driver_id') required this.externalDriverId,
      @JsonKey(name: 'is_active') this.isActive = true,
      @JsonKey(name: 'token_expires_at') this.tokenExpiresAt,
      @JsonKey(name: 'created_at') this.createdAt})
      : super._();

  factory _$PartnerAccountImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartnerAccountImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'driver_id')
  final String driverId;
  @override
  final PartnerName partner;
  @override
  @JsonKey(name: 'external_driver_id')
  final String externalDriverId;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'token_expires_at')
  final DateTime? tokenExpiresAt;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'PartnerAccount(id: $id, driverId: $driverId, partner: $partner, externalDriverId: $externalDriverId, isActive: $isActive, tokenExpiresAt: $tokenExpiresAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartnerAccountImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.partner, partner) || other.partner == partner) &&
            (identical(other.externalDriverId, externalDriverId) ||
                other.externalDriverId == externalDriverId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.tokenExpiresAt, tokenExpiresAt) ||
                other.tokenExpiresAt == tokenExpiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, driverId, partner,
      externalDriverId, isActive, tokenExpiresAt, createdAt);

  /// Create a copy of PartnerAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartnerAccountImplCopyWith<_$PartnerAccountImpl> get copyWith =>
      __$$PartnerAccountImplCopyWithImpl<_$PartnerAccountImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartnerAccountImplToJson(
      this,
    );
  }
}

abstract class _PartnerAccount extends PartnerAccount {
  const factory _PartnerAccount(
          {required final String id,
          @JsonKey(name: 'driver_id') required final String driverId,
          required final PartnerName partner,
          @JsonKey(name: 'external_driver_id')
          required final String externalDriverId,
          @JsonKey(name: 'is_active') final bool isActive,
          @JsonKey(name: 'token_expires_at') final DateTime? tokenExpiresAt,
          @JsonKey(name: 'created_at') final DateTime? createdAt}) =
      _$PartnerAccountImpl;
  const _PartnerAccount._() : super._();

  factory _PartnerAccount.fromJson(Map<String, dynamic> json) =
      _$PartnerAccountImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'driver_id')
  String get driverId;
  @override
  PartnerName get partner;
  @override
  @JsonKey(name: 'external_driver_id')
  String get externalDriverId;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'token_expires_at')
  DateTime? get tokenExpiresAt;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of PartnerAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartnerAccountImplCopyWith<_$PartnerAccountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
