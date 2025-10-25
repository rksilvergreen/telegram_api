part of '../telegram_api.dart';

/// Describes a story area pointing to an HTTP or tg:// link. Currently, a story can have up to 3 link areas.
@JsonSerializable()
class StoryAreaTypeLink {
  /// Type of the area, always "link"
  final String type;

  /// HTTP or tg:// URL to be opened when the area is clicked
  final String url;

  /// Constructs a [StoryAreaTypeLink] instance.
  const StoryAreaTypeLink({required this.type, required this.url});

  /// Creates a [StoryAreaTypeLink] instance from a JSON map.
  factory StoryAreaTypeLink.fromJson(Map<String, dynamic> json) => _$StoryAreaTypeLinkFromJson(json);

  /// Converts a [StoryAreaTypeLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StoryAreaTypeLinkToJson(this);
}
