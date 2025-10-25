part of '../telegram_api.dart';

/// Describes the type of a clickable area on a story. Currently, it can be one of - StoryAreaTypeLocation - StoryAreaTypeSuggestedReaction - StoryAreaTypeLink - StoryAreaTypeWeather - StoryAreaTypeUniqueGift
@JsonSerializable()
class StoryAreaType {
  /// Constructs a [StoryAreaType] instance.
  const StoryAreaType();

  /// Creates a [StoryAreaType] instance from a JSON map.
  factory StoryAreaType.fromJson(Map<String, dynamic> json) => _$StoryAreaTypeFromJson(json);

  /// Converts a [StoryAreaType] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StoryAreaTypeToJson(this);
}
