part of '../telegram_api.dart';

/// This object describes the paid media to be sent. Currently, it can be one of - InputPaidMediaPhoto - InputPaidMediaVideo
abstract class InputPaidMedia {
  /// Constructs a [InputPaidMedia] instance.
  const InputPaidMedia();

  /// Creates a [InputPaidMedia] instance from a JSON map.
  factory InputPaidMedia.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'photo':
        return InputPaidMediaPhoto.fromJson(json);
      case 'video':
        return InputPaidMediaVideo.fromJson(json);
      default:
        throw ArgumentError('Unknown InputPaidMedia type: ${json["type"]}');
    }
  }

  /// Converts a [InputPaidMedia] instance to a JSON map.
  Map<String, dynamic> toJson();
}
