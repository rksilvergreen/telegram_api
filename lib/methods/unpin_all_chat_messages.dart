part of '../telegram_api.dart';

/// Use this method to clear the list of pinned messages in a chat. In private chats and channel direct messages chats, no additional rights are required to unpin all pinned messages. Conversely, the bot must be an administrator with the 'can_pin_messages' right or the 'can_edit_messages' right to unpin all pinned messages in groups and channels respectively. Returns True on success.
@JsonSerializable()
class UnpinAllChatMessages {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [UnpinAllChatMessages] instance.
  const UnpinAllChatMessages({required this.chatId});

  /// Creates a [UnpinAllChatMessages] instance from a JSON map.
  factory UnpinAllChatMessages.fromJson(Map<String, dynamic> json) => _$UnpinAllChatMessagesFromJson(json);

  /// Converts a [UnpinAllChatMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnpinAllChatMessagesToJson(this);
}
