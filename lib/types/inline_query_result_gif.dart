part of '../telegram_api.dart';

/// Represents a link to an animated GIF file. By default, this animated GIF file will be sent by the user with optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the animation.
@JsonSerializable()
class InlineQueryResultGif extends InlineQueryResult {
  /// Type of the result, must be gif
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid URL for the GIF file
  @JsonKey(name: 'gif_url')
  final String gifUrl;

  /// Optional. Width of the GIF
  @JsonKey(name: 'gif_width')
  final int? gifWidth;

  /// Optional. Height of the GIF
  @JsonKey(name: 'gif_height')
  final int? gifHeight;

  /// Optional. Duration of the GIF in seconds
  @JsonKey(name: 'gif_duration')
  final int? gifDuration;

  /// URL of the static (JPEG or GIF) or animated (MPEG4) thumbnail for the result
  @JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;

  /// Optional. MIME type of the thumbnail, must be one of "image/jpeg", "image/gif", or "video/mp4". Defaults to "image/jpeg"
  @JsonKey(name: 'thumbnail_mime_type')
  final String? thumbnailMimeType;

  /// Optional. Title for the result
  final String? title;

  /// Optional. Caption of the GIF file to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Pass True, if the caption must be shown above the message media
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the GIF animation
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultGif] instance.
  const InlineQueryResultGif({
    
    required this.id,
    required this.gifUrl,
    required this.thumbnailUrl,
    this.gifWidth,
    this.gifHeight,
    this.gifDuration,
    this.thumbnailMimeType,
    this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'gif';

  /// Creates a [InlineQueryResultGif] instance from a JSON map.
  factory InlineQueryResultGif.fromJson(Map<String, dynamic> json) => _$InlineQueryResultGifFromJson(json);

  /// Converts a [InlineQueryResultGif] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultGifToJson(this);
}
