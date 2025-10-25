part of '../telegram_api.dart';

/// Use this method to close an open 'General' topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights. Returns True on success.
@JsonSerializable()
class CloseGeneralForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [CloseGeneralForumTopic] instance.
  const CloseGeneralForumTopic({required this.chatId});

  /// Creates a [CloseGeneralForumTopic] instance from a JSON map.
  factory CloseGeneralForumTopic.fromJson(Map<String, dynamic> json) => _$CloseGeneralForumTopicFromJson(json);

  /// Converts a [CloseGeneralForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CloseGeneralForumTopicToJson(this);
}
