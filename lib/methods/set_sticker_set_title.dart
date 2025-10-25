part of '../telegram_api.dart';

/// Use this method to set the title of a created sticker set. Returns True on success.
@JsonSerializable()
class SetStickerSetTitle {
  /// Sticker set name
  final String name;

  /// Sticker set title, 1-64 characters
  final String title;

  /// Constructs a [SetStickerSetTitle] instance.
  const SetStickerSetTitle({required this.name, required this.title});

  /// Creates a [SetStickerSetTitle] instance from a JSON map.
  factory SetStickerSetTitle.fromJson(Map<String, dynamic> json) => _$SetStickerSetTitleFromJson(json);

  /// Converts a [SetStickerSetTitle] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetStickerSetTitleToJson(this);
}
