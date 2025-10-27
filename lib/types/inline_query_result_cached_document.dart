part of '../telegram_api.dart';

/// Represents a link to a file stored on the Telegram servers. By default, this file will be sent by the user with an optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the file.
@JsonSerializable()
class InlineQueryResultCachedDocument extends InlineQueryResult {
  /// Type of the result, must be document
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// Title for the result
  final String title;

  /// A valid file identifier for the file
  @JsonKey(name: 'document_file_id')
  final String documentFileId;

  /// Optional. Short description of the result
  final String? description;

  /// Optional. Caption of the document to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the document caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the file
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultCachedDocument] instance.
  const InlineQueryResultCachedDocument({
    
    required this.id,
    required this.title,
    required this.documentFileId,
    this.description,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'cached_document';

  /// Creates a [InlineQueryResultCachedDocument] instance from a JSON map.
  factory InlineQueryResultCachedDocument.fromJson(Map<String, dynamic> json) =>
      _$InlineQueryResultCachedDocumentFromJson(json);

  /// Converts a [InlineQueryResultCachedDocument] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultCachedDocumentToJson(this);
}
