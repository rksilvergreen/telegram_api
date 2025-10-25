part of '../telegram_api.dart';

/// Use this method to change the mask position of a mask sticker. The sticker must belong to a sticker set that was created by the bot. Returns True on success.
@JsonSerializable()
class SetStickerMaskPosition {
  /// File identifier of the sticker
  final String sticker;

  /// A JSON-serialized object with the position where the mask should be placed on faces. Omit the parameter to remove the mask position.
  @JsonKey(name: 'mask_position')
  final MaskPosition? maskPosition;

  /// Constructs a [SetStickerMaskPosition] instance.
  const SetStickerMaskPosition({required this.sticker, this.maskPosition});

  /// Creates a [SetStickerMaskPosition] instance from a JSON map.
  factory SetStickerMaskPosition.fromJson(Map<String, dynamic> json) => _$SetStickerMaskPositionFromJson(json);

  /// Converts a [SetStickerMaskPosition] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetStickerMaskPositionToJson(this);
}
