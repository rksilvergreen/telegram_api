part of '../telegram_api.dart';

/// Use this method to clear the list of pinned messages in a forum topic. The bot must be an administrator in the chat for this to work and must have the can_pin_messages administrator right in the supergroup. Returns True on success.
@JsonSerializable()
class UnpinAllForumTopicMessages {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread of the forum topic
  @JsonKey(name: 'message_thread_id')
  final int messageThreadId;

  /// Constructs a [UnpinAllForumTopicMessages] instance.
  const UnpinAllForumTopicMessages({required this.chatId, required this.messageThreadId});

  /// Creates a [UnpinAllForumTopicMessages] instance from a JSON map.
  factory UnpinAllForumTopicMessages.fromJson(Map<String, dynamic> json) => _$UnpinAllForumTopicMessagesFromJson(json);

  /// Converts a [UnpinAllForumTopicMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnpinAllForumTopicMessagesToJson(this);
}
