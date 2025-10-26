part of '../telegram_api.dart';

/// Represents a general file to be sent.
@JsonSerializable()
class InputMediaDocument extends InputMedia {
  /// Type of the result, must be document
  final String type;

  /// File to send. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String media;

  /// Optional. Thumbnail of the file sent; can be ignored if thumbnail generation for the file is supported server-side. The thumbnail should be in JPEG format and less than 200 kB in size. A thumbnail's width and height should not exceed 320. Ignored if the file is not uploaded using multipart/form-data. Thumbnails can't be reused and can be only uploaded as a new file, so you can pass "attach://<file_attach_name>" if the thumbnail was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String? thumbnail;

  /// Optional. Caption of the document to be sent, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the document caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Disables automatic server-side content type detection for files uploaded using multipart/form-data. Always True, if the document is sent as part of an album.
  @JsonKey(name: 'disable_content_type_detection')
  final bool? disableContentTypeDetection;

  /// Constructs a [InputMediaDocument] instance.
  const InputMediaDocument({
    
    required this.media,
    this.thumbnail,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.disableContentTypeDetection,
  }) : type = 'T';

  /// Creates a [InputMediaDocument] instance from a JSON map.
  factory InputMediaDocument.fromJson(Map<String, dynamic> json) => _$InputMediaDocumentFromJson(json);

  /// Converts a [InputMediaDocument] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputMediaDocumentToJson(this);
}
