part of '../telegram_api.dart';

/// Represents a link to a photo. By default, this photo will be sent by the user with optional caption. Alternatively, you can use input_message_content to send a message with the specified content instead of the photo.
@JsonSerializable()
class InlineQueryResultPhoto extends InlineQueryResult {
  /// Type of the result, must be photo
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid URL of the photo. Photo must be in JPEG format. Photo size must not exceed 5MB
  @JsonKey(name: 'photo_url')
  final String photoUrl;

  /// URL of the thumbnail for the photo
  @JsonKey(name: 'thumbnail_url')
  final String thumbnailUrl;

  /// Optional. Width of the photo
  @JsonKey(name: 'photo_width')
  final int? photoWidth;

  /// Optional. Height of the photo
  @JsonKey(name: 'photo_height')
  final int? photoHeight;

  /// Optional. Title for the result
  final String? title;

  /// Optional. Short description of the result
  final String? description;

  /// Optional. Caption of the photo to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the photo caption. See formatting options for more details.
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

  /// Optional. Content of the message to be sent instead of the photo
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultPhoto] instance.
  const InlineQueryResultPhoto({
    
    required this.id,
    required this.photoUrl,
    required this.thumbnailUrl,
    this.photoWidth,
    this.photoHeight,
    this.title,
    this.description,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'photo';

  /// Creates a [InlineQueryResultPhoto] instance from a JSON map.
  factory InlineQueryResultPhoto.fromJson(Map<String, dynamic> json) => _$InlineQueryResultPhotoFromJson(json);

  /// Converts a [InlineQueryResultPhoto] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultPhotoToJson(this);
}
