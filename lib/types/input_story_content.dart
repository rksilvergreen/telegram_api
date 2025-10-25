part of '../telegram_api.dart';

/// This object describes the content of a story to post. Currently, it can be one of - InputStoryContentPhoto - InputStoryContentVideo
@JsonSerializable()
class InputStoryContent {
  /// Constructs a [InputStoryContent] instance.
  const InputStoryContent();

  /// Creates a [InputStoryContent] instance from a JSON map.
  factory InputStoryContent.fromJson(Map<String, dynamic> json) => _$InputStoryContentFromJson(json);

  /// Converts a [InputStoryContent] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputStoryContentToJson(this);
}
