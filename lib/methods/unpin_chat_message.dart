part of '../telegram_api.dart';

/// Use this method to remove a message from the list of pinned messages in a chat. In private chats and channel direct messages chats, all messages can be unpinned. Conversely, the bot must be an administrator with the 'can_pin_messages' right or the 'can_edit_messages' right to unpin messages in groups and channels respectively. Returns True on success.
@JsonSerializable()
class UnpinChatMessage {
  /// Unique identifier of the business connection on behalf of which the message will be unpinned
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Identifier of the message to unpin. Required if business_connection_id is specified. If not specified, the most recent pinned message (by sending date) will be unpinned.
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Constructs a [UnpinChatMessage] instance.
  const UnpinChatMessage({required this.chatId, this.businessConnectionId, this.messageId});

  /// Creates a [UnpinChatMessage] instance from a JSON map.
  factory UnpinChatMessage.fromJson(Map<String, dynamic> json) => _$UnpinChatMessageFromJson(json);

  /// Converts a [UnpinChatMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnpinChatMessageToJson(this);
}
