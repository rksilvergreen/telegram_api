part of '../telegram_api.dart';

/// This object represents the content of a media message to be sent. It should be one of - InputMediaAnimation - InputMediaDocument - InputMediaAudio - InputMediaPhoto - InputMediaVideo
abstract class InputMedia {
  /// Constructs a [InputMedia] instance.
  const InputMedia();

  /// Creates a [InputMedia] instance from a JSON map.
  factory InputMedia.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'animation':
        return InputMediaAnimation.fromJson(json);
      case 'document':
        return InputMediaDocument.fromJson(json);
      case 'audio':
        return InputMediaAudio.fromJson(json);
      case 'photo':
        return InputMediaPhoto.fromJson(json);
      case 'video':
        return InputMediaVideo.fromJson(json);
      default:
        throw ArgumentError('Unknown InputMedia type: ${json["type"]}');
    }
  }

  /// Converts a [InputMedia] instance to a JSON map.
  Map<String, dynamic> toJson();
}
