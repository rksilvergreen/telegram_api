part of '../telegram_api.dart';

/// Represents a link to a file. By default, this file will be sent by the user with an optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the file. Currently, only .PDF and .ZIP files can be sent using this method.
@JsonSerializable()
class InlineQueryResultDocument extends InlineQueryResult {
  /// Type of the result, must be document
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// Title for the result
  final String title;

  /// Optional. Caption of the document to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the document caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// A valid URL for the file
  @JsonKey(name: 'document_url')
  final String documentUrl;

  /// MIME type of the content of the file, either "application/pdf" or "application/zip"
  @JsonKey(name: 'mime_type')
  final String mimeType;

  /// Optional. Short description of the result
  final String? description;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the file
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Optional. URL of the thumbnail (JPEG only) for the file
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;

  /// Optional. Thumbnail width
  @JsonKey(name: 'thumbnail_width')
  final int? thumbnailWidth;

  /// Optional. Thumbnail height
  @JsonKey(name: 'thumbnail_height')
  final int? thumbnailHeight;

  /// Constructs a [InlineQueryResultDocument] instance.
  const InlineQueryResultDocument({
    
    required this.id,
    required this.title,
    required this.documentUrl,
    required this.mimeType,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.description,
    this.replyMarkup,
    this.inputMessageContent,
    this.thumbnailUrl,
    this.thumbnailWidth,
    this.thumbnailHeight,
  }) : type = 'document';

  /// Creates a [InlineQueryResultDocument] instance from a JSON map.
  factory InlineQueryResultDocument.fromJson(Map<String, dynamic> json) => _$InlineQueryResultDocumentFromJson(json);

  /// Converts a [InlineQueryResultDocument] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultDocumentToJson(this);
}
