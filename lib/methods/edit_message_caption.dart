part of '../telegram_api.dart';

/// Use this method to edit captions of messages. On success, if the edited message is not an inline message, the edited Message is returned, otherwise True is returned. Note that business messages that were not sent by the bot and do not contain an inline keyboard can only be edited within 48 hours from the time they were sent.
@JsonSerializable()
class EditMessageCaption {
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

  /// New caption of the message, 0-1024 characters after entities parsing
  final String? caption;

  /// Mode for parsing entities in the message caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// A JSON-serialized list of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Pass True, if the caption must be shown above the message media. Supported only for animation, photo and video messages.
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// A JSON-serialized object for an inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [EditMessageCaption] instance.
  const EditMessageCaption({
    this.businessConnectionId,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.replyMarkup,
  });

  /// Creates a [EditMessageCaption] instance from a JSON map.
  factory EditMessageCaption.fromJson(Map<String, dynamic> json) => _$EditMessageCaptionFromJson(json);

  /// Converts a [EditMessageCaption] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditMessageCaptionToJson(this);
}
