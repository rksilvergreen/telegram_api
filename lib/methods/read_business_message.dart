part of '../telegram_api.dart';

/// Marks incoming message as read on behalf of a business account. Requires the can_read_messages business bot right. Returns True on success.
@JsonSerializable()
class ReadBusinessMessage {
  /// Unique identifier of the business connection on behalf of which to read the message
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier of the chat in which the message was received. The chat must have been active in the last 24 hours.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the message to mark as read
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Constructs a [ReadBusinessMessage] instance.
  const ReadBusinessMessage({required this.businessConnectionId, required this.chatId, required this.messageId});

  /// Creates a [ReadBusinessMessage] instance from a JSON map.
  factory ReadBusinessMessage.fromJson(Map<String, dynamic> json) => _$ReadBusinessMessageFromJson(json);

  /// Converts a [ReadBusinessMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReadBusinessMessageToJson(this);
}
