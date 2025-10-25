part of '../telegram_api.dart';

/// The message was originally sent on behalf of a chat to a group chat.
@JsonSerializable()
class MessageOriginChat {
  /// Type of the message origin, always "chat"
  final String type;

  /// Date the message was sent originally in Unix time
  final int date;

  /// Chat that sent the message originally
  @JsonKey(name: 'sender_chat')
  final Chat senderChat;

  /// Optional. For messages originally sent by an anonymous chat administrator, original message author signature
  @JsonKey(name: 'author_signature')
  final String? authorSignature;

  /// Constructs a [MessageOriginChat] instance.
  const MessageOriginChat({required this.type, required this.date, required this.senderChat, this.authorSignature});

  /// Creates a [MessageOriginChat] instance from a JSON map.
  factory MessageOriginChat.fromJson(Map<String, dynamic> json) => _$MessageOriginChatFromJson(json);

  /// Converts a [MessageOriginChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageOriginChatToJson(this);
}
