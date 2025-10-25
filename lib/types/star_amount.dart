part of '../telegram_api.dart';

/// Describes an amount of Telegram Stars.
@JsonSerializable()
class StarAmount {
  /// Integer amount of Telegram Stars, rounded to 0; can be negative
  final int amount;

  /// Optional. The number of 1/1000000000 shares of Telegram Stars; from -999999999 to 999999999; can be negative if and only if amount is non-positive
  @JsonKey(name: 'nanostar_amount')
  final int? nanostarAmount;

  /// Constructs a [StarAmount] instance.
  const StarAmount({required this.amount, this.nanostarAmount});

  /// Creates a [StarAmount] instance from a JSON map.
  factory StarAmount.fromJson(Map<String, dynamic> json) => _$StarAmountFromJson(json);

  /// Converts a [StarAmount] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StarAmountToJson(this);
}
