part of '../telegram_api.dart';

/// Use this method to set the thumbnail of a custom emoji sticker set. Returns True on success.
@JsonSerializable()
class SetCustomEmojiStickerSetThumbnail {
  /// Sticker set name
  final String name;

  /// Custom emoji identifier of a sticker from the sticker set; pass an empty string to drop the thumbnail and use the first sticker as the thumbnail.
  @JsonKey(name: 'custom_emoji_id')
  final String? customEmojiId;

  /// Constructs a [SetCustomEmojiStickerSetThumbnail] instance.
  const SetCustomEmojiStickerSetThumbnail({required this.name, this.customEmojiId});

  /// Creates a [SetCustomEmojiStickerSetThumbnail] instance from a JSON map.
  factory SetCustomEmojiStickerSetThumbnail.fromJson(Map<String, dynamic> json) =>
      _$SetCustomEmojiStickerSetThumbnailFromJson(json);

  /// Converts a [SetCustomEmojiStickerSetThumbnail] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetCustomEmojiStickerSetThumbnailToJson(this);
}
