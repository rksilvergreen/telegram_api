part of '../telegram_api.dart';

/// Use this method to edit text and game messages. On success, if the edited message is not an inline message, the edited Message is returned, otherwise True is returned. Note that business messages that were not sent by the bot and do not contain an inline keyboard can only be edited within 48 hours from the time they were sent.
@JsonSerializable()
class EditMessageText {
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

  /// New text of the message, 1-4096 characters after entities parsing
  final String text;

  /// Mode for parsing entities in the message text. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// A JSON-serialized list of special entities that appear in message text, which can be specified instead of parse_mode
  final List<MessageEntity>? entities;

  /// Link preview generation options for the message
  @JsonKey(name: 'link_preview_options')
  final LinkPreviewOptions? linkPreviewOptions;

  /// A JSON-serialized object for an inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [EditMessageText] instance.
  const EditMessageText({
    required this.text,
    this.businessConnectionId,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
    this.parseMode,
    this.entities,
    this.linkPreviewOptions,
    this.replyMarkup,
  });

  /// Creates a [EditMessageText] instance from a JSON map.
  factory EditMessageText.fromJson(Map<String, dynamic> json) => _$EditMessageTextFromJson(json);

  /// Converts a [EditMessageText] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditMessageTextToJson(this);
}
