part of '../telegram_api.dart';

/// Use this method to edit name and icon of a topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights, unless it is the creator of the topic. Returns True on success.
@JsonSerializable()
class EditForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread of the forum topic
  @JsonKey(name: 'message_thread_id')
  final int messageThreadId;

  /// New topic name, 0-128 characters. If not specified or empty, the current name of the topic will be kept
  final String? name;

  /// New unique identifier of the custom emoji shown as the topic icon. Use getForumTopicIconStickers to get all allowed custom emoji identifiers. Pass an empty string to remove the icon. If not specified, the current icon will be kept
  @JsonKey(name: 'icon_custom_emoji_id')
  final String? iconCustomEmojiId;

  /// Constructs a [EditForumTopic] instance.
  const EditForumTopic({required this.chatId, required this.messageThreadId, this.name, this.iconCustomEmojiId});

  /// Creates a [EditForumTopic] instance from a JSON map.
  factory EditForumTopic.fromJson(Map<String, dynamic> json) => _$EditForumTopicFromJson(json);

  /// Converts a [EditForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditForumTopicToJson(this);
}
