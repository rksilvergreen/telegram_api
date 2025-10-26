part of '../telegram_api.dart';

/// This object describes the backdrop of a unique gift.
@JsonSerializable()
class UniqueGiftBackdrop {
  /// Name of the backdrop
  final String name;

  /// Colors of the backdrop
  final UniqueGiftBackdropColors colors;

  /// The number of unique gifts that receive this backdrop for every 1000 gifts upgraded
  @JsonKey(name: 'rarity_per_mille')
  final int rarityPerMille;

  /// Constructs a [UniqueGiftBackdrop] instance.
  const UniqueGiftBackdrop({required this.name, required this.colors, required this.rarityPerMille});

  /// Creates a [UniqueGiftBackdrop] instance from a JSON map.
  factory UniqueGiftBackdrop.fromJson(Map<String, dynamic> json) => _$UniqueGiftBackdropFromJson(json);

  /// Converts a [UniqueGiftBackdrop] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UniqueGiftBackdropToJson(this);
}
