part of '../telegram_api.dart';

/// This object contains basic information about a refunded payment.
@JsonSerializable()
class RefundedPayment {
  /// Three-letter ISO 4217 currency code, or "XTR" for payments in Telegram Stars. Currently, always "XTR"
  final String currency;

  /// Total refunded price in the smallest units of the currency (integer, not float/double). For example, for a price of US$ 1.45, total_amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies).
  @JsonKey(name: 'total_amount')
  final int totalAmount;

  /// Bot-specified invoice payload
  @JsonKey(name: 'invoice_payload')
  final String invoicePayload;

  /// Telegram payment identifier
  @JsonKey(name: 'telegram_payment_charge_id')
  final String telegramPaymentChargeId;

  /// Optional. Provider payment identifier
  @JsonKey(name: 'provider_payment_charge_id')
  final String? providerPaymentChargeId;

  /// Constructs a [RefundedPayment] instance.
  const RefundedPayment({
    required this.currency,
    required this.totalAmount,
    required this.invoicePayload,
    required this.telegramPaymentChargeId,
    this.providerPaymentChargeId,
  });

  /// Creates a [RefundedPayment] instance from a JSON map.
  factory RefundedPayment.fromJson(Map<String, dynamic> json) => _$RefundedPaymentFromJson(json);

  /// Converts a [RefundedPayment] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RefundedPaymentToJson(this);
}
