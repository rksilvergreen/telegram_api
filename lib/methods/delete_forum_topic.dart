part of '../telegram_api.dart';

/// Use this method to delete a forum topic along with all its messages in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_delete_messages administrator rights. Returns True on success.
@JsonSerializable()
class DeleteForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread of the forum topic
  @JsonKey(name: 'message_thread_id')
  final int messageThreadId;

  /// Constructs a [DeleteForumTopic] instance.
  const DeleteForumTopic({required this.chatId, required this.messageThreadId});

  /// Creates a [DeleteForumTopic] instance from a JSON map.
  factory DeleteForumTopic.fromJson(Map<String, dynamic> json) => _$DeleteForumTopicFromJson(json);

  /// Converts a [DeleteForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteForumTopicToJson(this);
}
