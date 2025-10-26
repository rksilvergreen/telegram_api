part of '../telegram_api.dart';

/// This object contains information about an incoming pre-checkout query.
@JsonSerializable()
class PreCheckoutQuery {
  /// Unique query identifier
  final String id;

  /// User who sent the query
  final User from;

  /// Three-letter ISO 4217 currency code, or "XTR" for payments in Telegram Stars
  final String currency;

  /// Total price in the smallest units of the currency (integer, not float/double). For example, for a price of US$ 1.45 pass amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies).
  @JsonKey(name: 'total_amount')
  final int totalAmount;

  /// Bot-specified invoice payload
  @JsonKey(name: 'invoice_payload')
  final String invoicePayload;

  /// Optional. Identifier of the shipping option chosen by the user
  @JsonKey(name: 'shipping_option_id')
  final String? shippingOptionId;

  /// Optional. Order information provided by the user
  @JsonKey(name: 'order_info')
  final OrderInfo? orderInfo;

  /// Constructs a [PreCheckoutQuery] instance.
  const PreCheckoutQuery({
    required this.id,
    required this.from,
    required this.currency,
    required this.totalAmount,
    required this.invoicePayload,
    this.shippingOptionId,
    this.orderInfo,
  });

  /// Creates a [PreCheckoutQuery] instance from a JSON map.
  factory PreCheckoutQuery.fromJson(Map<String, dynamic> json) => _$PreCheckoutQueryFromJson(json);

  /// Converts a [PreCheckoutQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PreCheckoutQueryToJson(this);
}
