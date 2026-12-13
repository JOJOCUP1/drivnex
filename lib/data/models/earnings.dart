import 'package:freezed_annotation/freezed_annotation.dart';
import 'order.dart';

part 'earnings.freezed.dart';
part 'earnings.g.dart';

enum PayoutStatus {
  @JsonValue('pending') pending,
  @JsonValue('processing') processing,
  @JsonValue('completed') completed,
  @JsonValue('failed') failed,
}

@freezed
class Earning with _$Earning {
  const factory Earning({
    required String id,
    @JsonKey(name: 'driver_id') required String driverId,
    @JsonKey(name: 'order_id') String? orderId,
    PartnerName? partner,
    required double amount,
    required String type, // 'delivery', 'tip', 'bonus', 'adjustment'
    @JsonKey(name: 'payout_status') @Default(PayoutStatus.pending) PayoutStatus payoutStatus,
    @JsonKey(name: 'stripe_transfer_id') String? stripeTransferId,
    @JsonKey(name: 'period_start') DateTime? periodStart,
    @JsonKey(name: 'period_end') DateTime? periodEnd,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Earning;

  factory Earning.fromJson(Map<String, dynamic> json) => _$EarningFromJson(json);
}
