part of '../telegram_api.dart';

/// Use this method to stop a poll which was sent by the bot. On success, the stopped Poll is returned.
@JsonSerializable()
class StopPoll {
  /// Unique identifier of the business connection on behalf of which the message to be edited was sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Identifier of the original message with the poll
  @JsonKey(name: 'message_id')
  final int messageId;

  /// A JSON-serialized object for a new message inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [StopPoll] instance.
  const StopPoll({required this.chatId, required this.messageId, this.businessConnectionId, this.replyMarkup});

  /// Creates a [StopPoll] instance from a JSON map.
  factory StopPoll.fromJson(Map<String, dynamic> json) => _$StopPollFromJson(json);

  /// Converts a [StopPoll] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StopPollToJson(this);
}
