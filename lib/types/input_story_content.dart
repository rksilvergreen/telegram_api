part of '../telegram_api.dart';

/// This object describes the content of a story to post. Currently, it can be one of - InputStoryContentPhoto - InputStoryContentVideo
abstract class InputStoryContent {
  /// Constructs a [InputStoryContent] instance.
  const InputStoryContent();

  /// Creates a [InputStoryContent] instance from a JSON map.
  factory InputStoryContent.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'photo':
        return InputStoryContentPhoto.fromJson(json);
      case 'video':
        return InputStoryContentVideo.fromJson(json);
      default:
        throw ArgumentError('Unknown InputStoryContent type: ${json["type"]}');
    }
  }

  /// Converts a [InputStoryContent] instance to a JSON map.
  Map<String, dynamic> toJson();
}
