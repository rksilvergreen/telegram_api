part of '../telegram_api.dart';

/// This object describes the symbol shown on the pattern of a unique gift.
@JsonSerializable()
class UniqueGiftSymbol {
  /// Name of the symbol
  final String name;

  /// The sticker that represents the unique gift
  final Sticker sticker;

  /// The number of unique gifts that receive this model for every 1000 gifts upgraded
  @JsonKey(name: 'rarity_per_mille')
  final int rarityPerMille;

  /// Constructs a [UniqueGiftSymbol] instance.
  const UniqueGiftSymbol({required this.name, required this.sticker, required this.rarityPerMille});

  /// Creates a [UniqueGiftSymbol] instance from a JSON map.
  factory UniqueGiftSymbol.fromJson(Map<String, dynamic> json) => _$UniqueGiftSymbolFromJson(json);

  /// Converts a [UniqueGiftSymbol] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UniqueGiftSymbolToJson(this);
}
