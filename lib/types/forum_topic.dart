part of '../telegram_api.dart';

/// This object represents a forum topic.
@JsonSerializable()
class ForumTopic {
  /// Unique identifier of the forum topic
  @JsonKey(name: 'message_thread_id')
  final int messageThreadId;

  /// Name of the topic
  final String name;

  /// Color of the topic icon in RGB format
  @JsonKey(name: 'icon_color')
  final int iconColor;

  /// Optional. Unique identifier of the custom emoji shown as the topic icon
  @JsonKey(name: 'icon_custom_emoji_id')
  final String? iconCustomEmojiId;

  /// Constructs a [ForumTopic] instance.
  const ForumTopic({
    required this.messageThreadId,
    required this.name,
    required this.iconColor,
    this.iconCustomEmojiId,
  });

  /// Creates a [ForumTopic] instance from a JSON map.
  factory ForumTopic.fromJson(Map<String, dynamic> json) => _$ForumTopicFromJson(json);

  /// Converts a [ForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForumTopicToJson(this);
}
