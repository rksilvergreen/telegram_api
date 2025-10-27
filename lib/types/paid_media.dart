part of '../telegram_api.dart';

/// This object describes paid media. Currently, it can be one of - PaidMediaPreview - PaidMediaPhoto - PaidMediaVideo
abstract class PaidMedia {
  /// Constructs a [PaidMedia] instance.
  const PaidMedia();

  /// Creates a [PaidMedia] instance from a JSON map.
  factory PaidMedia.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'preview':
        return PaidMediaPreview.fromJson(json);
      case 'photo':
        return PaidMediaPhoto.fromJson(json);
      case 'video':
        return PaidMediaVideo.fromJson(json);
      default:
        throw ArgumentError('Unknown PaidMedia type: ${json['type']}');
    }
  }

  /// Converts a [PaidMedia] instance to a JSON map.
  Map<String, dynamic> toJson();
}
