part of '../telegram_api.dart';

/// Use this method to delete a sticker from a set created by the bot. Returns True on success.
@JsonSerializable()
class DeleteStickerFromSet {
  /// File identifier of the sticker
  final String sticker;

  /// Constructs a [DeleteStickerFromSet] instance.
  const DeleteStickerFromSet({required this.sticker});

  /// Creates a [DeleteStickerFromSet] instance from a JSON map.
  factory DeleteStickerFromSet.fromJson(Map<String, dynamic> json) => _$DeleteStickerFromSetFromJson(json);

  /// Converts a [DeleteStickerFromSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteStickerFromSetToJson(this);
}
