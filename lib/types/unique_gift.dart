part of '../telegram_api.dart';

/// This object describes a unique gift that was upgraded from a regular gift.
@JsonSerializable()
class UniqueGift {
  /// Human-readable name of the regular gift from which this unique gift was upgraded
  @JsonKey(name: 'base_name')
  final String baseName;

  /// Unique name of the gift. This name can be used in https://t.me/nft/... links and story areas
  final String name;

  /// Unique number of the upgraded gift among gifts upgraded from the same regular gift
  final int number;

  /// Model of the gift
  final UniqueGiftModel model;

  /// Symbol of the gift
  final UniqueGiftSymbol symbol;

  /// Backdrop of the gift
  final UniqueGiftBackdrop backdrop;

  /// Optional. Information about the chat that published the gift
  @JsonKey(name: 'publisher_chat')
  final Chat? publisherChat;

  /// Constructs a [UniqueGift] instance.
  const UniqueGift({
    required this.baseName,
    required this.name,
    required this.number,
    required this.model,
    required this.symbol,
    required this.backdrop,
    this.publisherChat,
  });

  /// Creates a [UniqueGift] instance from a JSON map.
  factory UniqueGift.fromJson(Map<String, dynamic> json) => _$UniqueGiftFromJson(json);

  /// Converts a [UniqueGift] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UniqueGiftToJson(this);
}
