part of '../telegram_api.dart';

/// Use this method to delete a sticker set that was created by the bot. Returns True on success.
@JsonSerializable()
class DeleteStickerSet {
  /// Sticker set name
  final String name;

  /// Constructs a [DeleteStickerSet] instance.
  const DeleteStickerSet({required this.name});

  /// Creates a [DeleteStickerSet] instance from a JSON map.
  factory DeleteStickerSet.fromJson(Map<String, dynamic> json) => _$DeleteStickerSetFromJson(json);

  /// Converts a [DeleteStickerSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteStickerSetToJson(this);
}
