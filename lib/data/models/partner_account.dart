import 'package:freezed_annotation/freezed_annotation.dart';
import 'order.dart';

part 'partner_account.freezed.dart';
part 'partner_account.g.dart';

@freezed
class PartnerAccount with _$PartnerAccount {
  const factory PartnerAccount({
    required String id,
    @JsonKey(name: 'driver_id') required String driverId,
    required PartnerName partner,
    @JsonKey(name: 'external_driver_id') required String externalDriverId,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'token_expires_at') DateTime? tokenExpiresAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _PartnerAccount;

  factory PartnerAccount.fromJson(Map<String, dynamic> json) =>
      _$PartnerAccountFromJson(json);

  const PartnerAccount._();

  bool get isExpired =>
      tokenExpiresAt != null && tokenExpiresAt!.isBefore(DateTime.now());

  String get displayName {
    switch (partner) {
      case PartnerName.glovo:
        return 'Glovo';
      case PartnerName.boltCourier:
        return 'Bolt Courier';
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
}
