part of '../telegram_api.dart';

/// This object contains basic information about a successful payment. Note that if the buyer initiates a chargeback with the relevant payment provider following this transaction, the funds may be debited from your balance. This is outside of Telegram's control.
@JsonSerializable()
class SuccessfulPayment {
  /// Three-letter ISO 4217 currency code, or "XTR" for payments in Telegram Stars
  final String currency;

  /// Total price in the smallest units of the currency (integer, not float/double). For example, for a price of US$ 1.45 pass amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies).
  @JsonKey(name: 'total_amount')
  final int totalAmount;

  /// Bot-specified invoice payload
  @JsonKey(name: 'invoice_payload')
  final String invoicePayload;

  /// Optional. Expiration date of the subscription, in Unix time; for recurring payments only
  @JsonKey(name: 'subscription_expiration_date')
  final int? subscriptionExpirationDate;

  /// Optional. True, if the payment is a recurring payment for a subscription
  @JsonKey(name: 'is_recurring')
  final bool? isRecurring;

  /// Optional. True, if the payment is the first payment for a subscription
  @JsonKey(name: 'is_first_recurring')
  final bool? isFirstRecurring;

  /// Optional. Identifier of the shipping option chosen by the user
  @JsonKey(name: 'shipping_option_id')
  final String? shippingOptionId;

  /// Optional. Order information provided by the user
  @JsonKey(name: 'order_info')
  final OrderInfo? orderInfo;

  /// Telegram payment identifier
  @JsonKey(name: 'telegram_payment_charge_id')
  final String telegramPaymentChargeId;

  /// Provider payment identifier
  @JsonKey(name: 'provider_payment_charge_id')
  final String providerPaymentChargeId;

  /// Constructs a [SuccessfulPayment] instance.
  const SuccessfulPayment({
    required this.currency,
    required this.totalAmount,
    required this.invoicePayload,
    required this.telegramPaymentChargeId,
    required this.providerPaymentChargeId,
    this.subscriptionExpirationDate,
    this.isRecurring,
    this.isFirstRecurring,
    this.shippingOptionId,
    this.orderInfo,
  });

  /// Creates a [SuccessfulPayment] instance from a JSON map.
  factory SuccessfulPayment.fromJson(Map<String, dynamic> json) => _$SuccessfulPaymentFromJson(json);

  /// Converts a [SuccessfulPayment] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuccessfulPaymentToJson(this);
}
