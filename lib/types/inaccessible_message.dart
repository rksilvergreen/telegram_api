part of '../telegram_api.dart';

/// This object describes a message that was deleted or is otherwise inaccessible to the bot.
@JsonSerializable()
class InaccessibleMessage extends MaybeInaccessibleMessage {
  /// Chat the message belonged to
  final Chat chat;

  /// Unique message identifier inside the chat
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Always 0. The field can be used to differentiate regular and inaccessible messages.
  final int date;

  /// Constructs a [InaccessibleMessage] instance.
  const InaccessibleMessage({required this.chat, required this.messageId, required this.date});

  /// Creates a [InaccessibleMessage] instance from a JSON map.
  factory InaccessibleMessage.fromJson(Map<String, dynamic> json) => _$InaccessibleMessageFromJson(json);

  /// Converts a [InaccessibleMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InaccessibleMessageToJson(this);
}
