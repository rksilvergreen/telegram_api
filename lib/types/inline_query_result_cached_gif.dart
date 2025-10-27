part of '../telegram_api.dart';

/// Represents a link to an animated GIF file stored on the Telegram servers. By default, this animated GIF file will be sent by the user with an optional caption. Alternatively, you can use input_message_content to send a message with specified content instead of the animation.
@JsonSerializable()
class InlineQueryResultCachedGif extends InlineQueryResult {
  /// Type of the result, must be gif
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid file identifier for the GIF file
  @JsonKey(name: 'gif_file_id')
  final String gifFileId;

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

  /// Constructs a [InlineQueryResultCachedGif] instance.
  const InlineQueryResultCachedGif({
    
    required this.id,
    required this.gifFileId,
    this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'cached_gif';

  /// Creates a [InlineQueryResultCachedGif] instance from a JSON map.
  factory InlineQueryResultCachedGif.fromJson(Map<String, dynamic> json) => _$InlineQueryResultCachedGifFromJson(json);

  /// Converts a [InlineQueryResultCachedGif] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultCachedGifToJson(this);
}
