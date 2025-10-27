part of '../telegram_api.dart';

/// Represents a link to a page containing an embedded video player or a video file. By default, this video file will be sent by the user with an optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the video.
@JsonSerializable()
class InlineQueryResultVideo extends InlineQueryResult {
  /// Type of the result, must be video
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid URL for the embedded video player or video file
  @JsonKey(name: 'video_url')
  final String videoUrl;

  /// MIME type of the content of the video URL, "text/html" or "video/mp4"
  @JsonKey(name: 'mime_type')
  final String mimeType;

  /// URL of the thumbnail (JPEG only) for the video
  @JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;

  /// Title for the result
  final String title;

  /// Optional. Caption of the video to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the video caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Pass True, if the caption must be shown above the message media
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// Optional. Video width
  @JsonKey(name: 'video_width')
  final int? videoWidth;

  /// Optional. Video height
  @JsonKey(name: 'video_height')
  final int? videoHeight;

  /// Optional. Video duration in seconds
  @JsonKey(name: 'video_duration')
  final int? videoDuration;

  /// Optional. Short description of the result
  final String? description;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the video. This field is required if InlineQueryResultVideo is used to send an HTML-page as a result (e.g., a YouTube video).
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultVideo] instance.
  const InlineQueryResultVideo({
    
    required this.id,
    required this.videoUrl,
    required this.mimeType,
    required this.thumbnailUrl,
    required this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.videoWidth,
    this.videoHeight,
    this.videoDuration,
    this.description,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'video';

  /// Creates a [InlineQueryResultVideo] instance from a JSON map.
  factory InlineQueryResultVideo.fromJson(Map<String, dynamic> json) => _$InlineQueryResultVideoFromJson(json);

  /// Converts a [InlineQueryResultVideo] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultVideoToJson(this);
}
