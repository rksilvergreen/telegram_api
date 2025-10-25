part of '../telegram_api.dart';

/// This object represents a service message about a new forum topic created in the chat.
@JsonSerializable()
class ForumTopicCreated {
  /// Name of the topic
  final String name;

  /// Color of the topic icon in RGB format
  @JsonKey(name: 'icon_color')
  final int iconColor;

  /// Optional. Unique identifier of the custom emoji shown as the topic icon
  @JsonKey(name: 'icon_custom_emoji_id')
  final String? iconCustomEmojiId;

  /// Constructs a [ForumTopicCreated] instance.
  const ForumTopicCreated({required this.name, required this.iconColor, this.iconCustomEmojiId});

  /// Creates a [ForumTopicCreated] instance from a JSON map.
  factory ForumTopicCreated.fromJson(Map<String, dynamic> json) => _$ForumTopicCreatedFromJson(json);

  /// Converts a [ForumTopicCreated] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForumTopicCreatedToJson(this);
}
