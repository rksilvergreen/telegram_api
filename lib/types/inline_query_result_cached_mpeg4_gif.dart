part of '../telegram_api.dart';

/// Represents a link to a video animation (H.264/MPEG-4 AVC video without sound) stored on the Telegram servers. By default, this animated MPEG-4 file will be sent by the user with an optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the animation.
@JsonSerializable()
class InlineQueryResultCachedMpeg4Gif extends InlineQueryResult {
  /// Type of the result, must be mpeg4_gif
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid file identifier for the MPEG4 file
  @JsonKey(name: 'mpeg4_file_id')
  final String mpeg4FileId;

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

  /// Constructs a [InlineQueryResultCachedMpeg4Gif] instance.
  const InlineQueryResultCachedMpeg4Gif({
    
    required this.id,
    required this.mpeg4FileId,
    this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'cached_mpeg4_gif';

  /// Creates a [InlineQueryResultCachedMpeg4Gif] instance from a JSON map.
  factory InlineQueryResultCachedMpeg4Gif.fromJson(Map<String, dynamic> json) =>
      _$InlineQueryResultCachedMpeg4GifFromJson(json);

  /// Converts a [InlineQueryResultCachedMpeg4Gif] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultCachedMpeg4GifToJson(this);
}
