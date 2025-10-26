part of '../telegram_api.dart';

/// Represents a photo to be sent.
@JsonSerializable()
class InputMediaPhoto extends InputMedia {
  /// Type of the result, must be photo
  final String type;

  /// File to send. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String media;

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

  /// Optional. Pass True if the photo needs to be covered with a spoiler animation
  @JsonKey(name: 'has_spoiler')
  final bool? hasSpoiler;

  /// Constructs a [InputMediaPhoto] instance.
  const InputMediaPhoto({
    
    required this.media,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.hasSpoiler,
  }) : type = 'T';

  /// Creates a [InputMediaPhoto] instance from a JSON map.
  factory InputMediaPhoto.fromJson(Map<String, dynamic> json) => _$InputMediaPhotoFromJson(json);

  /// Converts a [InputMediaPhoto] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputMediaPhotoToJson(this);
}
