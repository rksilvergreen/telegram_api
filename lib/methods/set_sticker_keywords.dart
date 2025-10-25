part of '../telegram_api.dart';

/// Use this method to change search keywords assigned to a regular or custom emoji sticker. The sticker must belong to a sticker set created by the bot. Returns True on success.
@JsonSerializable()
class SetStickerKeywords {
  /// File identifier of the sticker
  final String sticker;

  /// A JSON-serialized list of 0-20 search keywords for the sticker with total length of up to 64 characters
  final List<String>? keywords;

  /// Constructs a [SetStickerKeywords] instance.
  const SetStickerKeywords({required this.sticker, this.keywords});

  /// Creates a [SetStickerKeywords] instance from a JSON map.
  factory SetStickerKeywords.fromJson(Map<String, dynamic> json) => _$SetStickerKeywordsFromJson(json);

  /// Converts a [SetStickerKeywords] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetStickerKeywordsToJson(this);
}
