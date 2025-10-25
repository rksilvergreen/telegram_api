part of '../telegram_api.dart';

/// This object contains basic information about an invoice.
@JsonSerializable()
class Invoice {
  /// Product name
  final String title;

  /// Product description
  final String description;

  /// Unique bot deep-linking parameter that can be used to generate this invoice
  @JsonKey(name: 'start_parameter')
  final String startParameter;

  /// Three-letter ISO 4217 currency code, or "XTR" for payments in Telegram Stars
  final String currency;

  /// Total price in the smallest units of the currency (integer, not float/double). For example, for a price of US$ 1.45 pass amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies).
  @JsonKey(name: 'total_amount')
  final int totalAmount;

  /// Constructs a [Invoice] instance.
  const Invoice({
    required this.title,
    required this.description,
    required this.startParameter,
    required this.currency,
    required this.totalAmount,
  });

  /// Creates a [Invoice] instance from a JSON map.
  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);

  /// Converts a [Invoice] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InvoiceToJson(this);
}
