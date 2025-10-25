part of '../telegram_api.dart';

/// Use this method to move a sticker in a set created by the bot to a specific position. Returns True on success.
@JsonSerializable()
class SetStickerPositionInSet {
  /// File identifier of the sticker
  final String sticker;

  /// New sticker position in the set, zero-based
  final int position;

  /// Constructs a [SetStickerPositionInSet] instance.
  const SetStickerPositionInSet({required this.sticker, required this.position});

  /// Creates a [SetStickerPositionInSet] instance from a JSON map.
  factory SetStickerPositionInSet.fromJson(Map<String, dynamic> json) => _$SetStickerPositionInSetFromJson(json);

  /// Converts a [SetStickerPositionInSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetStickerPositionInSetToJson(this);
}
