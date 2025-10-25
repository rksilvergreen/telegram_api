part of '../telegram_api.dart';

/// This object represents the content of a media message to be sent. It should be one of - InputMediaAnimation - InputMediaDocument - InputMediaAudio - InputMediaPhoto - InputMediaVideo
@JsonSerializable()
class InputMedia {
  /// Constructs a [InputMedia] instance.
  const InputMedia();

  /// Creates a [InputMedia] instance from a JSON map.
  factory InputMedia.fromJson(Map<String, dynamic> json) => _$InputMediaFromJson(json);

  /// Converts a [InputMedia] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputMediaToJson(this);
}
