part of '../telegram_api.dart';

/// Describes a clickable area on a story media.
@JsonSerializable()
class StoryArea {
  /// Position of the area
  final StoryAreaPosition position;

  /// Type of the area
  final StoryAreaType type;

  /// Constructs a [StoryArea] instance.
  const StoryArea({required this.position, required this.type});

  /// Creates a [StoryArea] instance from a JSON map.
  factory StoryArea.fromJson(Map<String, dynamic> json) => _$StoryAreaFromJson(json);

  /// Converts a [StoryArea] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StoryAreaToJson(this);
}
