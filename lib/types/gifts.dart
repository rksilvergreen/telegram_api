part of '../telegram_api.dart';

/// This object represent a list of gifts.
@JsonSerializable()
class Gifts {
  /// The list of gifts
  final List<Gift> gifts;

  /// Constructs a [Gifts] instance.
  const Gifts({required this.gifts});

  /// Creates a [Gifts] instance from a JSON map.
  factory Gifts.fromJson(Map<String, dynamic> json) => _$GiftsFromJson(json);

  /// Converts a [Gifts] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiftsToJson(this);
}
