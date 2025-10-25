part of '../telegram_api.dart';

/// Use this method to edit only the reply markup of messages. On success, if the edited message is not an inline message, the edited Message is returned, otherwise True is returned. Note that business messages that were not sent by the bot and do not contain an inline keyboard can only be edited within 48 hours from the time they were sent.
@JsonSerializable()
class EditMessageReplyMarkup {
  /// Unique identifier of the business connection on behalf of which the message to be edited was sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Required if inline_message_id is not specified. Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Required if inline_message_id is not specified. Identifier of the message to edit
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Required if chat_id and message_id are not specified. Identifier of the inline message
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// A JSON-serialized object for an inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [EditMessageReplyMarkup] instance.
  const EditMessageReplyMarkup({
    this.businessConnectionId,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
    this.replyMarkup,
  });

  /// Creates a [EditMessageReplyMarkup] instance from a JSON map.
  factory EditMessageReplyMarkup.fromJson(Map<String, dynamic> json) => _$EditMessageReplyMarkupFromJson(json);

  /// Converts a [EditMessageReplyMarkup] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditMessageReplyMarkupToJson(this);
}
