part of '../telegram_api.dart';

/// Use this method to hide the 'General' topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights. The topic will be automatically closed if it was open. Returns True on success.
@JsonSerializable()
class HideGeneralForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [HideGeneralForumTopic] instance.
  const HideGeneralForumTopic({required this.chatId});

  /// Creates a [HideGeneralForumTopic] instance from a JSON map.
  factory HideGeneralForumTopic.fromJson(Map<String, dynamic> json) => _$HideGeneralForumTopicFromJson(json);

  /// Converts a [HideGeneralForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$HideGeneralForumTopicToJson(this);
}
