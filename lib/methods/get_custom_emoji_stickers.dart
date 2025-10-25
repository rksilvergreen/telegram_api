part of '../telegram_api.dart';

/// Use this method to get information about custom emoji stickers by their identifiers. Returns an Array of Sticker objects.
@JsonSerializable()
class GetCustomEmojiStickers {
  /// A JSON-serialized list of custom emoji identifiers. At most 200 custom emoji identifiers can be specified.
  @JsonKey(name: 'custom_emoji_ids')
  final List<String> customEmojiIds;

  /// Constructs a [GetCustomEmojiStickers] instance.
  const GetCustomEmojiStickers({required this.customEmojiIds});

  /// Creates a [GetCustomEmojiStickers] instance from a JSON map.
  factory GetCustomEmojiStickers.fromJson(Map<String, dynamic> json) => _$GetCustomEmojiStickersFromJson(json);

  /// Converts a [GetCustomEmojiStickers] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetCustomEmojiStickersToJson(this);
}
