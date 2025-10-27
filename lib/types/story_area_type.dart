part of '../telegram_api.dart';

/// Describes the type of a clickable area on a story. Currently, it can be one of - StoryAreaTypeLocation - StoryAreaTypeSuggestedReaction - StoryAreaTypeLink - StoryAreaTypeWeather - StoryAreaTypeUniqueGift
abstract class StoryAreaType {
  /// Constructs a [StoryAreaType] instance.
  const StoryAreaType();

  /// Creates a [StoryAreaType] instance from a JSON map.
  factory StoryAreaType.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'location':
        return StoryAreaTypeLocation.fromJson(json);
      case 'suggested_reaction':
        return StoryAreaTypeSuggestedReaction.fromJson(json);
      case 'link':
        return StoryAreaTypeLink.fromJson(json);
      case 'weather':
        return StoryAreaTypeWeather.fromJson(json);
      case 'unique_gift':
        return StoryAreaTypeUniqueGift.fromJson(json);
      default:
        throw ArgumentError('Unknown StoryAreaType type: ${json["type"]}');
    }
  }

  /// Converts a [StoryAreaType] instance to a JSON map.
  Map<String, dynamic> toJson();
}
