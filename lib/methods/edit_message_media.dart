part of '../telegram_api.dart';

/// Use this method to edit animation, audio, document, photo, or video messages, or to add media to text messages. If a message is part of a message album, then it can be edited only to an audio for audio albums, only to a document for document albums and to a photo or a video otherwise. When an inline message is edited, a new file can't be uploaded; use a previously uploaded file via its file_id or specify a URL. On success, if the edited message is not an inline message, the edited Message is returned, otherwise True is returned. Note that business messages that were not sent by the bot and do not contain an inline keyboard can only be edited within 48 hours from the time they were sent.
@JsonSerializable()
class EditMessageMedia {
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

  /// A JSON-serialized object for a new media content of the message
  @InputMediaConverter()
  final InputMedia media;

  /// A JSON-serialized object for a new inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [EditMessageMedia] instance.
  const EditMessageMedia({
    required this.media,
    this.businessConnectionId,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
    this.replyMarkup,
  });

  /// Creates a [EditMessageMedia] instance from a JSON map.
  factory EditMessageMedia.fromJson(Map<String, dynamic> json) => _$EditMessageMediaFromJson(json);

  /// Converts a [EditMessageMedia] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditMessageMediaToJson(this);
}
