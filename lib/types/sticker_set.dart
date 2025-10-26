part of '../telegram_api.dart';

/// This object represents a sticker set.
@JsonSerializable()
class StickerSet {
  /// Sticker set name
  final String name;

  /// Sticker set title
  final String title;

  /// Type of stickers in the set, currently one of "regular", "mask", "custom_emoji"
  @JsonKey(name: 'sticker_type')
  final String stickerType;

  /// List of all set stickers
  final List<Map<String, dynamic>> stickers;

  /// Optional. Sticker set thumbnail in the .WEBP, .TGS, or .WEBM format
  final PhotoSize? thumbnail;

  /// Constructs a [StickerSet] instance.
  const StickerSet({
    required this.name,
    required this.title,
    required this.stickerType,
    required this.stickers,
    this.thumbnail,
  });

  /// Creates a [StickerSet] instance from a JSON map.
  factory StickerSet.fromJson(Map<String, dynamic> json) => _$StickerSetFromJson(json);

  /// Converts a [StickerSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StickerSetToJson(this);
}
