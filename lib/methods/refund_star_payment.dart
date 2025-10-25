part of '../telegram_api.dart';

/// Refunds a successful payment in Telegram Stars. Returns True on success.
@JsonSerializable()
class RefundStarPayment {
  /// Identifier of the user whose payment will be refunded
  @JsonKey(name: 'user_id')
  final int userId;

  /// Telegram payment identifier
  @JsonKey(name: 'telegram_payment_charge_id')
  final String telegramPaymentChargeId;

  /// Constructs a [RefundStarPayment] instance.
  const RefundStarPayment({required this.userId, required this.telegramPaymentChargeId});

  /// Creates a [RefundStarPayment] instance from a JSON map.
  factory RefundStarPayment.fromJson(Map<String, dynamic> json) => _$RefundStarPaymentFromJson(json);

  /// Converts a [RefundStarPayment] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RefundStarPaymentToJson(this);
}
