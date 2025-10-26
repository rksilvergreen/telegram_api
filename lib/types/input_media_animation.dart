part of '../telegram_api.dart';

/// Represents an animation file (GIF or H.264/MPEG-4 AVC video without sound) to be sent.
@JsonSerializable()
class InputMediaAnimation extends InputMedia {
  /// Type of the result, must be animation
  final String type;

  /// File to send. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String media;

  /// Optional. Thumbnail of the file sent; can be ignored if thumbnail generation for the file is supported server-side. The thumbnail should be in JPEG format and less than 200 kB in size. A thumbnail's width and height should not exceed 320. Ignored if the file is not uploaded using multipart/form-data. Thumbnails can't be reused and can be only uploaded as a new file, so you can pass "attach://<file_attach_name>" if the thumbnail was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String? thumbnail;

  /// Optional. Caption of the animation to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the animation caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Pass True, if the caption must be shown above the message media
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// Optional. Animation width
  final int? width;

  /// Optional. Animation height
  final int? height;

  /// Optional. Animation duration in seconds
  final int? duration;

  /// Optional. Pass True if the animation needs to be covered with a spoiler animation
  @JsonKey(name: 'has_spoiler')
  final bool? hasSpoiler;

  /// Constructs a [InputMediaAnimation] instance.
  const InputMediaAnimation({
    
    required this.media,
    this.thumbnail,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.width,
    this.height,
    this.duration,
    this.hasSpoiler,
  }) : type = 'T';

  /// Creates a [InputMediaAnimation] instance from a JSON map.
  factory InputMediaAnimation.fromJson(Map<String, dynamic> json) => _$InputMediaAnimationFromJson(json);

  /// Converts a [InputMediaAnimation] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputMediaAnimationToJson(this);
}
