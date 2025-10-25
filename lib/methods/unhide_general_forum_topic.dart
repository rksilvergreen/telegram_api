part of '../telegram_api.dart';

/// Use this method to unhide the 'General' topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights. Returns True on success.
@JsonSerializable()
class UnhideGeneralForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [UnhideGeneralForumTopic] instance.
  const UnhideGeneralForumTopic({required this.chatId});

  /// Creates a [UnhideGeneralForumTopic] instance from a JSON map.
  factory UnhideGeneralForumTopic.fromJson(Map<String, dynamic> json) => _$UnhideGeneralForumTopicFromJson(json);

  /// Converts a [UnhideGeneralForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnhideGeneralForumTopicToJson(this);
}
