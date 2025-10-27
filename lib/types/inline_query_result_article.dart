part of '../telegram_api.dart';

/// Represents a link to an article or web page.
@JsonSerializable()
class InlineQueryResultArticle extends InlineQueryResult {
  /// Type of the result, must be article
  final String type;

  /// Unique identifier for this result, 1-64 Bytes
  final String id;

  /// Title of the result
  final String title;

  /// Content of the message to be sent
  @JsonKey(name: 'input_message_content')
  final InputMessageContent inputMessageContent;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. URL of the result
  final String? url;

  /// Optional. Short description of the result
  final String? description;

  /// Optional. Url of the thumbnail for the result
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;

  /// Optional. Thumbnail width
  @JsonKey(name: 'thumbnail_width')
  final int? thumbnailWidth;

  /// Optional. Thumbnail height
  @JsonKey(name: 'thumbnail_height')
  final int? thumbnailHeight;

  /// Constructs a [InlineQueryResultArticle] instance.
  const InlineQueryResultArticle({
    
    required this.id,
    required this.title,
    required this.inputMessageContent,
    this.replyMarkup,
    this.url,
    this.description,
    this.thumbnailUrl,
    this.thumbnailWidth,
    this.thumbnailHeight,
  }) : type = 'article';

  /// Creates a [InlineQueryResultArticle] instance from a JSON map.
  factory InlineQueryResultArticle.fromJson(Map<String, dynamic> json) => _$InlineQueryResultArticleFromJson(json);

  /// Converts a [InlineQueryResultArticle] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultArticleToJson(this);
}
