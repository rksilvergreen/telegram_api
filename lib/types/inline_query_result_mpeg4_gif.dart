part of '../telegram_api.dart';

/// Represents a link to a video animation (H.264/MPEG-4 AVC video without sound). By default, this animated MPEG-4 file will be sent by the user with optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the animation.
@JsonSerializable()
class InlineQueryResultMpeg4Gif extends InlineQueryResult {
  /// Type of the result, must be mpeg4_gif
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid URL for the MPEG4 file
  @JsonKey(name: 'mpeg4_url')
  final String mpeg4Url;

  /// Optional. Video width
  @JsonKey(name: 'mpeg4_width')
  final int? mpeg4Width;

  /// Optional. Video height
  @JsonKey(name: 'mpeg4_height')
  final int? mpeg4Height;

  /// Optional. Video duration in seconds
  @JsonKey(name: 'mpeg4_duration')
  final int? mpeg4Duration;

  /// URL of the static (JPEG or GIF) or animated (MPEG4) thumbnail for the result
  @JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;

  /// Optional. MIME type of the thumbnail, must be one of "image/jpeg", "image/gif", or "video/mp4". Defaults to "image/jpeg"
  @JsonKey(name: 'thumbnail_mime_type')
  final String? thumbnailMimeType;

  /// Optional. Title for the result
  final String? title;

  /// Optional. Caption of the MPEG-4 file to be sent, 0-1024 characters after entities parsing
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

  /// Optional. Content of the message to be sent instead of the video animation
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultMpeg4Gif] instance.
  const InlineQueryResultMpeg4Gif({
    
    required this.id,
    required this.mpeg4Url,
    required this.thumbnailUrl,
    this.mpeg4Width,
    this.mpeg4Height,
    this.mpeg4Duration,
    this.thumbnailMimeType,
    this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'mpeg4_gif';

  /// Creates a [InlineQueryResultMpeg4Gif] instance from a JSON map.
  factory InlineQueryResultMpeg4Gif.fromJson(Map<String, dynamic> json) => _$InlineQueryResultMpeg4GifFromJson(json);

  /// Converts a [InlineQueryResultMpeg4Gif] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultMpeg4GifToJson(this);
}
