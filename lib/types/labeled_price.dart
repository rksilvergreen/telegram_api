part of '../telegram_api.dart';

/// This object represents a portion of the price for goods or services.
@JsonSerializable()
class LabeledPrice {
  /// Portion label
  final String label;

  /// Price of the product in the smallest units of the currency (integer, not float/double). For example, for a price of US$ 1.45 pass amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies).
  final int amount;

  /// Constructs a [LabeledPrice] instance.
  const LabeledPrice({required this.label, required this.amount});

  /// Creates a [LabeledPrice] instance from a JSON map.
  factory LabeledPrice.fromJson(Map<String, dynamic> json) => _$LabeledPriceFromJson(json);

  /// Converts a [LabeledPrice] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LabeledPriceToJson(this);
}
