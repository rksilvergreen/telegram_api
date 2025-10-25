part of '../telegram_api.dart';

/// Describes the price of a suggested post.
@JsonSerializable()
class SuggestedPostPrice {
  /// Currency in which the post will be paid. Currently, must be one of "XTR" for Telegram Stars or "TON" for toncoins
  final String currency;

  /// The amount of the currency that will be paid for the post in the smallest units of the currency, i.e. Telegram Stars or nanotoncoins. Currently, price in Telegram Stars must be between 5 and 100000, and price in nanotoncoins must be between 10000000 and 10000000000000.
  final int amount;

  /// Constructs a [SuggestedPostPrice] instance.
  const SuggestedPostPrice({required this.currency, required this.amount});

  /// Creates a [SuggestedPostPrice] instance from a JSON map.
  factory SuggestedPostPrice.fromJson(Map<String, dynamic> json) => _$SuggestedPostPriceFromJson(json);

  /// Converts a [SuggestedPostPrice] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostPriceToJson(this);
}
