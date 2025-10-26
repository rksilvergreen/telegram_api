part of '../telegram_api.dart';

/// This object describes the model of a unique gift.
@JsonSerializable()
class UniqueGiftModel {
  /// Name of the model
  final String name;

  /// The sticker that represents the unique gift
  final Sticker sticker;

  /// The number of unique gifts that receive this model for every 1000 gifts upgraded
  @JsonKey(name: 'rarity_per_mille')
  final int rarityPerMille;

  /// Constructs a [UniqueGiftModel] instance.
  const UniqueGiftModel({required this.name, required this.sticker, required this.rarityPerMille});

  /// Creates a [UniqueGiftModel] instance from a JSON map.
  factory UniqueGiftModel.fromJson(Map<String, dynamic> json) => _$UniqueGiftModelFromJson(json);

  /// Converts a [UniqueGiftModel] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UniqueGiftModelToJson(this);
}
