part of '../telegram_api.dart';

/// Use this method to change the list of emoji assigned to a regular or custom emoji sticker. The sticker must belong to a sticker set created by the bot. Returns True on success.
@JsonSerializable()
class SetStickerEmojiList {
  /// File identifier of the sticker
  final String sticker;

  /// A JSON-serialized list of 1-20 emoji associated with the sticker
  @JsonKey(name: 'emoji_list')
  final List<String> emojiList;

  /// Constructs a [SetStickerEmojiList] instance.
  const SetStickerEmojiList({required this.sticker, required this.emojiList});

  /// Creates a [SetStickerEmojiList] instance from a JSON map.
  factory SetStickerEmojiList.fromJson(Map<String, dynamic> json) => _$SetStickerEmojiListFromJson(json);

  /// Converts a [SetStickerEmojiList] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetStickerEmojiListToJson(this);
}
