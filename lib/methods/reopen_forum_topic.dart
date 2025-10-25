part of '../telegram_api.dart';

/// Use this method to reopen a closed topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights, unless it is the creator of the topic. Returns True on success.
@JsonSerializable()
class ReopenForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread of the forum topic
  @JsonKey(name: 'message_thread_id')
  final int messageThreadId;

  /// Constructs a [ReopenForumTopic] instance.
  const ReopenForumTopic({required this.chatId, required this.messageThreadId});

  /// Creates a [ReopenForumTopic] instance from a JSON map.
  factory ReopenForumTopic.fromJson(Map<String, dynamic> json) => _$ReopenForumTopicFromJson(json);

  /// Converts a [ReopenForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReopenForumTopicToJson(this);
}
