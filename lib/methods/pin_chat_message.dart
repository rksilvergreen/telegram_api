part of '../telegram_api.dart';

/// Use this method to add a message to the list of pinned messages in a chat. In private chats and channel direct messages chats, all non-service messages can be pinned. Conversely, the bot must be an administrator with the 'can_pin_messages' right or the 'can_edit_messages' right to pin messages in groups and channels respectively. Returns True on success.
@JsonSerializable()
class PinChatMessage {
  /// Unique identifier of the business connection on behalf of which the message will be pinned
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Identifier of a message to pin
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Pass True if it is not necessary to send a notification to all chat members about the new pinned message. Notifications are always disabled in channels and private chats.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Constructs a [PinChatMessage] instance.
  const PinChatMessage({
    required this.chatId,
    required this.messageId,
    this.businessConnectionId,
    this.disableNotification,
  });

  /// Creates a [PinChatMessage] instance from a JSON map.
  factory PinChatMessage.fromJson(Map<String, dynamic> json) => _$PinChatMessageFromJson(json);

  /// Converts a [PinChatMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PinChatMessageToJson(this);
}
