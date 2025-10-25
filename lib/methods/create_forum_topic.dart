part of '../telegram_api.dart';

/// Use this method to create a topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights. Returns information about the created topic as a ForumTopic object.
@JsonSerializable()
class CreateForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Topic name, 1-128 characters
  final String name;

  /// Color of the topic icon in RGB format. Currently, must be one of 7322096 (0x6FB9F0), 16766590 (0xFFD67E), 13338331 (0xCB86DB), 9367192 (0x8EEE98), 16749490 (0xFF93B2), or 16478047 (0xFB6F5F)
  @JsonKey(name: 'icon_color')
  final int? iconColor;

  /// Unique identifier of the custom emoji shown as the topic icon. Use getForumTopicIconStickers to get all allowed custom emoji identifiers.
  @JsonKey(name: 'icon_custom_emoji_id')
  final String? iconCustomEmojiId;

  /// Constructs a [CreateForumTopic] instance.
  const CreateForumTopic({required this.chatId, required this.name, this.iconColor, this.iconCustomEmojiId});

  /// Creates a [CreateForumTopic] instance from a JSON map.
  factory CreateForumTopic.fromJson(Map<String, dynamic> json) => _$CreateForumTopicFromJson(json);

  /// Converts a [CreateForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CreateForumTopicToJson(this);
}
