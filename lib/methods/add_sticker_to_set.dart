part of '../telegram_api.dart';

/// Use this method to add a new sticker to a set created by the bot. Emoji sticker sets can have up to 200 stickers. Other sticker sets can have up to 120 stickers. Returns True on success.
@JsonSerializable()
class AddStickerToSet {
  /// User identifier of sticker set owner
  @JsonKey(name: 'user_id')
  final int userId;

  /// Sticker set name
  final String name;

  /// A JSON-serialized object with information about the added sticker. If exactly the same sticker had already been added to the set, then the set isn't changed.
  final InputSticker sticker;

  /// Constructs a [AddStickerToSet] instance.
  const AddStickerToSet({required this.userId, required this.name, required this.sticker});

  /// Creates a [AddStickerToSet] instance from a JSON map.
  factory AddStickerToSet.fromJson(Map<String, dynamic> json) => _$AddStickerToSetFromJson(json);

  /// Converts a [AddStickerToSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AddStickerToSetToJson(this);
}
