part of '../telegram_api.dart';

/// Use this method to reopen a closed 'General' topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights. The topic will be automatically unhidden if it was hidden. Returns True on success.
@JsonSerializable()
class ReopenGeneralForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [ReopenGeneralForumTopic] instance.
  const ReopenGeneralForumTopic({required this.chatId});

  /// Creates a [ReopenGeneralForumTopic] instance from a JSON map.
  factory ReopenGeneralForumTopic.fromJson(Map<String, dynamic> json) => _$ReopenGeneralForumTopicFromJson(json);

  /// Converts a [ReopenGeneralForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReopenGeneralForumTopicToJson(this);
}
