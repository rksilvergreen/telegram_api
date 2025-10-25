part of '../telegram_api.dart';

/// Use this method to replace an existing sticker in a sticker set with a new one. The method is equivalent to calling deleteStickerFromSet, then addStickerToSet, then setStickerPositionInSet. Returns True on success.
@JsonSerializable()
class ReplaceStickerInSet {
  /// User identifier of the sticker set owner
  @JsonKey(name: 'user_id')
  final int userId;

  /// Sticker set name
  final String name;

  /// File identifier of the replaced sticker
  @JsonKey(name: 'old_sticker')
  final String oldSticker;

  /// A JSON-serialized object with information about the added sticker. If exactly the same sticker had already been added to the set, then the set remains unchanged.
  final InputSticker sticker;

  /// Constructs a [ReplaceStickerInSet] instance.
  const ReplaceStickerInSet({
    required this.userId,
    required this.name,
    required this.oldSticker,
    required this.sticker,
  });

  /// Creates a [ReplaceStickerInSet] instance from a JSON map.
  factory ReplaceStickerInSet.fromJson(Map<String, dynamic> json) => _$ReplaceStickerInSetFromJson(json);

  /// Converts a [ReplaceStickerInSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReplaceStickerInSetToJson(this);
}
