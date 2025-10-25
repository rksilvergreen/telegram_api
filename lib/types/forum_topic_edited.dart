part of '../telegram_api.dart';

/// This object represents a service message about an edited forum topic.
@JsonSerializable()
class ForumTopicEdited {
  /// Optional. New name of the topic, if it was edited
  final String? name;

  /// Optional. New identifier of the custom emoji shown as the topic icon, if it was edited; an empty string if the icon was removed
  @JsonKey(name: 'icon_custom_emoji_id')
  final String? iconCustomEmojiId;

  /// Constructs a [ForumTopicEdited] instance.
  const ForumTopicEdited({this.name, this.iconCustomEmojiId});

  /// Creates a [ForumTopicEdited] instance from a JSON map.
  factory ForumTopicEdited.fromJson(Map<String, dynamic> json) => _$ForumTopicEditedFromJson(json);

  /// Converts a [ForumTopicEdited] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForumTopicEditedToJson(this);
}
