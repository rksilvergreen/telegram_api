part of '../telegram_api.dart';

/// Use this method to get a sticker set. On success, a StickerSet object is returned.
@JsonSerializable()
class GetStickerSet {
  /// Name of the sticker set
  final String name;

  /// Constructs a [GetStickerSet] instance.
  const GetStickerSet({required this.name});

  /// Creates a [GetStickerSet] instance from a JSON map.
  factory GetStickerSet.fromJson(Map<String, dynamic> json) => _$GetStickerSetFromJson(json);

  /// Converts a [GetStickerSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetStickerSetToJson(this);
}
