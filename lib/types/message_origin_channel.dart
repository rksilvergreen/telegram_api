part of '../telegram_api.dart';

/// The message was originally sent to a channel chat.
@JsonSerializable()
class MessageOriginChannel extends MessageOrigin {
  /// Type of the message origin, always "channel"
  final String type;

  /// Date the message was sent originally in Unix time
  final int date;

  /// Channel chat to which the message was originally sent
  final Chat chat;

  /// Unique message identifier inside the chat
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Optional. Signature of the original post author
  @JsonKey(name: 'author_signature')
  final String? authorSignature;

  /// Constructs a [MessageOriginChannel] instance.
  const MessageOriginChannel({required this.date, required this.chat, required this.messageId, this.authorSignature})
    : type = 'channel';

  /// Creates a [MessageOriginChannel] instance from a JSON map.
  factory MessageOriginChannel.fromJson(Map<String, dynamic> json) => _$MessageOriginChannelFromJson(json);

  /// Converts a [MessageOriginChannel] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$MessageOriginChannelToJson(this);
}
